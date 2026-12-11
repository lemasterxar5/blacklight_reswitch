/**
 * @file    gpu/d3d/hooks/state.cpp
 * @brief   N&B's D3D state calls, hooked with the native ports (d3d_native.h).
 *
 * The render and sampler state setters are the ones N&B's state tables name
 * (D3D::InitializeApiState puts them into every device's dispatch table,
 * which the game's inline SetRenderState / SetSamplerState call through).
 * The rest are D3DDevice_Set* and the CDevice internals that write the ring.
 */
#include "renut_engine/gpu/ssasr_host50.h"  // ssasr-nx (2026-11-26, batch 4)
#include <rex/latched_switch.h>  // port 459
#include <cstring>

#include <rex/hook.h>

#include "renut_engine/gpu/banjo_renut_select.h"
#include <rex/types.h>

#include "renut_engine/gpu/d3d/d3d_native.h"
#include "renut_engine/gpu/guest/guest_memory.h"
#include "renut_engine/gpu/banjo_renut_tuning.h"  // blur-nx (2026-11-10, port 76; its key 213): OcclusionQueriesOn
#include "renut_engine/gpu/log.h"
#include "renut_engine/gpu/render/surfaces.h"  // blur-nx (2026-11-10, port 76; its key 215): NoteSurfaceHeader
#include "renut_engine/gpu/backend/queued.h"  // dmc_devil-nx: FlushDeferredVertices (D3DDevice_EndIndexedVertices_hook)
// Port 395 (Gears-NX): real occlusion queries (renut_occlusion_real)
#include "renut_engine/gpu/backend/backend.h"
#include "renut_engine/gpu/banjo_renut_record.h"  // record::ReportCounter
#include "renut_engine/gpu/backend/render_thread.h"
#include "renut_engine/gpu/backend/video.h"
#include "renut_engine/gpu/guest/command_buffers.h"
#include <atomic>
#include <memory>
#include <mutex>
#include <unordered_map>
#include <plume_render_interface.h>
#if defined(PLUME_DEKO3D)
#include <plume_deko3d.h>
#endif
#include <algorithm>
#include <bit>
#include <chrono>
#include <atomic>

#include <rex/cvar.h>
#include "renut_engine/gpu/occlusion_count_rule.h"  // port 550 (tested)

// katamari-nx (2026-11-24, the collection screen's columns 2 and 4): the game's viewport and scissor calls as given,
// and what the device holds after each, for a short window.
REXCVAR_DEFINE_INT32(prototype_diag_viewport_log_s, 0, "Prototype/Debug",
                     "Diagnostic: this many seconds after the first SetViewport, log the next "
                     "prototype_diag_viewport_log_count SetViewport / SetScissorRect calls with their arguments and the "
                     "device's viewport and window scissor after each ([vplog]; 0 = off)");
REXCVAR_DEFINE_INT32(prototype_diag_viewport_log_count, 400, "Prototype/Debug",
                     "Diagnostic: how many calls prototype_diag_viewport_log_s logs");
// dmc_devil-nx (527367bb, its D3DDevice_EndVertices_hook; BUGLOG DMC-02): see D3DDevice_EndIndexedVertices_hook.
REXCVAR_DEFINE_BOOL(dmc_end_vertices_flush, true, "Banjo/Enhancements",
                    "dmc_devil-nx: the end of a Begin*Vertices draw (EndIndexedVertices, or XDK 21119's called "
                    "EndVertices, where a port binds the same body) queues the device's deferred draw at once, with "
                    "its vertices and indices as the game has written them, as an ordinary draw is queued at its call "
                    "(on the 360 the inline data is complete in the ring at End). Exact: the device's next hook "
                    "copied the same bytes. "
                    "Inert until a port binds the hook. false: the ring pointer restored only, as before")
    .lifecycle(rex::cvar::Lifecycle::kInitOnly);

using namespace renut::gpu;

namespace {

// Whether this call is in prototype_diag_viewport_log_s's window (game thread only): from that second for 15 s, calls
// that pass 'wanted' (the full-screen ones are thousands a frame), at most prototype_diag_viewport_log_count.
bool ViewportLogOn(bool wanted = true) {
  static const int32_t at = REXCVAR_GET(prototype_diag_viewport_log_s);
  if (at <= 0) [[likely]]
    return false;
  static const auto start = std::chrono::steady_clock::now();
  static int32_t left = REXCVAR_GET(prototype_diag_viewport_log_count);
  const auto since = std::chrono::steady_clock::now() - start;
  if (!wanted || left <= 0 || since < std::chrono::seconds(at) || since > std::chrono::seconds(at + 15))
    return false;
  --left;
  return true;
}

void ViewportLogAfter(const char *what, u32 device) {
  const native::Device d = native::DeviceAt(device);
  if (!d)
    return;
  const auto f = [&](u32 o) { return std::bit_cast<float>(d.W(o)); };
  const u32 tl = d.W(native::off::WindowScissorTL), br = d.W(native::off::WindowScissorBR);
  RGPU_INFO("[vplog]   after {}: viewport {} {} {} {} | scissor rect {} {} {} {} test {} | window {},{} - {},{} | "
            "vport x {} + {} y {} + {}",
            what, f(0x3160), f(0x3164), f(0x3168), f(0x316C), i32(d.W(0x317C)), i32(d.W(0x3180)), i32(d.W(0x3184)),
            i32(d.W(0x3188)), d.W(0x2E48), tl & 0x7FFF, (tl >> 16) & 0x7FFF, br & 0x7FFF, (br >> 16) & 0x7FFF,
            f(0x2908), f(0x290C), f(0x2910), f(0x2914));
}

template <u32 State>
void SetRenderStateHook(u32 device, u32 value) {
  // ssasr-nx (2026-11-26, batch 4 #11): the state's function at compile time; pgr4-nx (A/B 610): the item from the
  // setter line
  const native::SetterHot &h = native::g_setter_hot;
  if (h.on ? h.fixed_states : ::ssasr::host50::On(11)) {
    native::SetRenderStateFixed<State>(native::DeviceAt(device), value);
    return;
  }
  native::SetRenderState(native::DeviceAt(device), State, value);
}

template <u32 State>
void SetSamplerStateHook(u32 device, u32 sampler, u32 value) {
  const native::SetterHot &h = native::g_setter_hot;  // pgr4-nx (A/B 610)
  if (h.on ? h.fixed_samplers : ::ssasr::host50::On(10)) {  // ssasr-nx (2026-11-26, batch 4 #10)
    native::SetSamplerStateFixed<State>(native::DeviceAt(device), sampler, value);
    return;
  }
  native::SetSamplerState(native::DeviceAt(device), sampler, State, value);
}

template <u32 State>
u32 GetRenderStateHook(u32 device) {
  return native::GetRenderState(native::DeviceAt(device), State);
}

template <u32 State>
u32 GetSamplerStateHook(u32 device, u32 sampler) {
  return native::GetSamplerState(native::DeviceAt(device), sampler, State);
}

// The device's AddRef of a resource it hands out (D3DResource_AddRef,
// resource.cpp).
u32 AddRefResource(u32 resource) {
  return native::AddRefResource(resource);
}

// D3DSurface *GetRenderTarget(D3DDevice*, DWORD Index) [0x82636ED0]
u32 D3DDevice_GetRenderTarget_hook(u32 device, u32 index) {
  const native::Device d = native::DeviceAt(device);
  const u32 surface = d && index < 4 ? d.W(native::off::RenderTargets + index * 4) : 0;
  if (surface)
    AddRefResource(surface);
  return surface;
}

// D3DSurface *GetDepthStencilSurface(D3DDevice*) [0x82636F10]
u32 D3DDevice_GetDepthStencilSurface_hook(u32 device) {
  const native::Device d = native::DeviceAt(device);
  const u32 surface = d ? d.W(native::off::DepthStencil) : 0;
  if (surface)
    AddRefResource(surface);
  return surface;
}

// D3DVertexBuffer *GetStreamSource(D3DDevice*, UINT StreamNumber,
//     UINT *pOffsetInBytes, UINT *pStride) [0x82636E40]: the offset is the
// stream's fetch constant address less the buffer's.
u32 D3DDevice_GetStreamSource_hook(u32 device, u32 stream, mapped_u32 offset, mapped_u32 stride) {
  const native::Device d = native::DeviceAt(device);
  if (!d || stream >= 16)
    return 0;
  const u32 buffer = d.W(native::off::StreamSources + stream * 4);
  u32 bytes = 0;
  if (buffer) {
    const u32 fetch = d.W(native::off::TextureFetch + (95 - stream) * 8);
    bytes = fetch - native::GpuAddress(GuestPtr<const be_u32>(buffer)[6]);
    AddRefResource(buffer);
  }
  if (offset)
    *offset = bytes;
  if (stride)
    *stride = u32(d.B(native::off::StreamStrides + stream)) << 2;
  return buffer;
}

// void D3DDevice_GetViewport(D3DDevice*, D3DVIEWPORT9*) [0x82244B18]
void D3DDevice_GetViewport_hook(u32 device, mapped_u32 viewport) {
  const native::Device d = native::DeviceAt(device);
  if (!d || !viewport)
    return;
  for (u32 i = 0; i < 4; ++i)  // fctidz, the low word
    viewport[i] = u32(native::TruncateToI64(d.F(d3d::kDeviceOffsetViewport + i * 4)));  // dmc_devil-nx: d3d.h's (katamari-nx: 0x3170->0x3160)
  viewport[4] = d.W(d3d::kDeviceOffsetViewport + 16);  // min z, 0x3170 (katamari-nx: 0x3180->0x3170)
  viewport[5] = d.W(d3d::kDeviceOffsetViewport + 20);  // max z, 0x3174 (katamari-nx: 0x3184->0x3174)
}

// void D3DDevice_SetClipPlane(D3DDevice*, DWORD Index, const float *pPlane) [0x826370E8]
void D3DDevice_SetClipPlane_hook(u32 device, u32 index, mapped_u32 plane) {
  native::Device d = native::DeviceAt(device);
  if (!d || !plane || index >= 6)
    return;
  for (u32 i = 0; i < 4; ++i)
    d.SetW(0x2820 + index * 16 + i * 4, plane[i]);
  d.Dirty(4, u64(1) << (54 - index));
}

// void D3DDevice_SetVertexFetchConstant(D3DDevice*, UINT VertexFetchRegister,
//     D3DVertexBuffer*, UINT Offset) [0x82637138]: a vertex fetch slot of the
// 3 in a fetch constant, made a vertex fetch constant first.
void D3DDevice_SetVertexFetchConstant_hook(u32 device, u32 reg, u32 vertex_buffer, u32 offset) {
  native::Device d = native::DeviceAt(device);
  const auto *vb = vertex_buffer ? GuestPtr<const be_u32>(vertex_buffer) : nullptr;
  if (!d || !vb || reg > 0x5F)
    return;
  const u32 slot = (0x5F - reg) / 3;
  const u32 part = (0x5F - reg) - slot * 3;
  const u32 constant = native::off::TextureFetch + slot * 24;
  const u32 type = d.W(constant) & 3;
  if (type == 0 || type == 2)
    std::memset(d.bytes + constant, 0, 24);
  d.TouchRange(constant, 24);  // banjo-nx (2026-10-26, banjo_renut_tags)
  d.SetW(constant, native::Insert(d.W(constant), 1, 0, 2));
  d.Dirty(3, u64(1) << (31 - slot));
  d.SetW(constant + part * 8, native::GpuAddress(u32(vb[6]) + offset));
  d.SetW(constant + part * 8 + 4, native::Insert(u32(vb[7]) - offset, 1, 28, 2));
}

// The boolean and integer shader constants (D3DDevice_Set{Vertex,Pixel}
// ShaderConstant{B,I}): bits from 0x2780 (vertex) / 0x2790 (pixel), a word
// of x, y, z bytes each from 0x27A0 / 0x27E0.
void SetShaderConstantsB(u32 device, u32 base, u32 start, mapped_u32 data, u32 count) {
  native::Device d = native::DeviceAt(device);
  if (!d || !data)
    return;
  // pgr4-nx (2026-12-10, the main game thread's host code): each word's bits gathered and set once (SetW's
  // compare-on-set and mark once a word, not once a bool). The same words, the same marks.
  for (u32 i = 0; i < count;) {
    const u32 first = start & 31;
    const u32 n = std::min<u32>(32 - first, count - i);
    u32 mask = 0, bits = 0;
    for (u32 k = 0; k < n; ++k) {
      mask |= 1u << (first + k);
      bits |= (u32(data[i + k]) & 1) << (first + k);
    }
    const u32 word = base + (start >> 5) * 4;
    d.SetW(word, (d.W(word) & ~mask) | bits);
    i += n;
    start += n;
  }
  d.Dirty(4, u64(1) << 56);
}

void SetShaderConstantsI(u32 device, u32 base, u32 start, mapped_u32 data, u32 count) {
  native::Device d = native::DeviceAt(device);
  if (!d || !data)
    return;
  for (u32 i = 0; i < count; ++i) {
    const u32 x = u32(data[i * 4]) & 0xFF, y = u32(data[i * 4 + 1]) & 0xFF;
    const u32 z = u32(data[i * 4 + 2]) & 0xFF;
    d.SetW(base + (start + i) * 4, (z << 16) | (y << 8) | x);
  }
  d.Dirty(4, u64(1) << 56);
}

// void D3DDevice_SetVertexShaderConstantB(D3DDevice*, UINT StartRegister,
//     const BOOL*, UINT BoolCount) [0x821F0B40], and the others alike.
void D3DDevice_SetVertexShaderConstantB_hook(u32 device, u32 start, mapped_u32 data, u32 count) {
  SetShaderConstantsB(device, 0x2780, start, data, count);
}
void D3DDevice_SetPixelShaderConstantB_hook(u32 device, u32 start, mapped_u32 data, u32 count) {
  SetShaderConstantsB(device, 0x2790, start, data, count);
}
void D3DDevice_SetVertexShaderConstantI_hook(u32 device, u32 start, mapped_u32 data, u32 count) {
  SetShaderConstantsI(device, 0x27A0, start, data, count);
}
void D3DDevice_SetPixelShaderConstantI_hook(u32 device, u32 start, mapped_u32 data, u32 count) {
  SetShaderConstantsI(device, 0x27E0, start, data, count);
}

// void D3DDevice_EndIndexedVertices(D3DDevice*) [0x8263ED90]: the inline end
// of BeginIndexedVertices, back to the ring pointer it saved.
// dmc_devil-nx (527367bb): XDK 21119 ends both Begin*Vertices forms with a called D3DDevice_EndVertices (DmC's
// sub_8253A390, "D3DDevice_EndVertices / EndIndexedVertices"); a port at such an XDK binds this body there:
//   BANJO_RENUT_HOOK(sub_<its address>, D3DDevice_EndIndexedVertices_hook);
// The saved ring pointer is d3d.h's kDeviceOffsetVerticesRingEnd (0x3474 here, the literal before), the one
// BeginVertices / BeginIndexedVertices store, so a port's remap of d3d.h moves both.
void D3DDevice_EndIndexedVertices_hook(u32 device) {
  native::Device d = native::DeviceAt(device);
  if (d)
    d.SetW(native::off::Ring, d.W(d3d::kDeviceOffsetVerticesRingEnd));  // katamari-nx: 0x3484->0x3474
  // dmc_devil-nx (dmc_end_vertices_flush): the draw's data is complete here; queued now rather than at the device's
  // next hook (the same bytes: the game writes a Begin*Vertices draw's data only between Begin and End).
  static std::atomic<int8_t> flush_latch{0};  // port 459: latched without a guard
  const bool flush = ::rex::LatchedFlag(flush_latch, [&] { return bool(REXCVAR_GET(dmc_end_vertices_flush)); });
  if (flush && d)
    FlushDeferredVertices(device);
}

// void D3DDevice_SetTexture(D3DDevice*, DWORD Sampler, D3DBaseTexture*,
//     UINT64 PendingMask3) [0x821FE558]; the mask is the sampler's fetch
// constant bit, which the port derives from Sampler.
void D3DDevice_SetTexture_hook(u32 device, u32 sampler, u32 texture) {
  namespace h50 = ::ssasr::host50;
  if (h50::CensusOn()) [[unlikely]] {  // ssasr-nx (2026-11-26, batch 4 #50, #8): its time, and whether it changed anything
    const native::Device d = native::DeviceAt(device);
    const uint64_t before = d ? native::g_touch[d.slot].chunks : 0;
    if (d)
      native::g_touch[d.slot].chunks = 0;
    const uint64_t t0 = h50::Ticks();
    native::SetTexture(d, sampler, texture);
    h50::Add(h50::kTextureTicks, h50::Ticks() - t0);
    h50::Add(h50::kTextureCalls);
    if (d) {
      if (!native::g_touch[d.slot].chunks)
        h50::Add(h50::kTextureSame);
      native::g_touch[d.slot].chunks |= before;
    }
    return;
  }
  native::SetTexture(native::DeviceAt(device), sampler, texture);
}

// void D3DDevice_SetStreamSource(D3DDevice*, UINT StreamNumber, D3DVertexBuffer*,
//     UINT OffsetInBytes, UINT Stride, UINT64 PendingMask3) [0x821F9438]
void D3DDevice_SetStreamSource_hook(u32 device, u32 stream, u32 vertex_buffer, u32 offset,
                                    u32 stride) {
  namespace h50 = ::ssasr::host50;
  if (h50::CensusOn()) [[unlikely]] {  // ssasr-nx (2026-11-26, batch 4 #50, #12)
    const native::Device d = native::DeviceAt(device);
    const uint64_t before = d ? native::g_touch[d.slot].chunks : 0;
    if (d)
      native::g_touch[d.slot].chunks = 0;
    const uint64_t t0 = h50::Ticks();
    native::SetStreamSource(d, stream, vertex_buffer, offset, stride);
    h50::Add(h50::kStreamTicks, h50::Ticks() - t0);
    h50::Add(h50::kStreamCalls);
    if (d) {
      if (!native::g_touch[d.slot].chunks)
        h50::Add(h50::kStreamSame);
      native::g_touch[d.slot].chunks |= before;
    }
    return;
  }
  native::SetStreamSource(native::DeviceAt(device), stream, vertex_buffer, offset, stride);
}

// void D3DDevice_SetIndices(D3DDevice*, D3DIndexBuffer*) [0x821DE438]
void D3DDevice_SetIndices_hook(u32 device, u32 index_buffer) {
  native::SetIndices(native::DeviceAt(device), index_buffer);
}

// void D3DDevice_SetVertexDeclaration(D3DDevice*, D3DVertexDeclaration*) [0x821D5060]
void D3DDevice_SetVertexDeclaration_hook(u32 device, u32 declaration) {
  native::SetVertexDeclaration(native::DeviceAt(device), declaration);
}

// void D3DDevice_SetViewport(D3DDevice*, const D3DVIEWPORT9*) [0x821F2090]
void D3DDevice_SetViewport_hook(u32 device, u32 viewport) {
  static std::atomic<int8_t> vplog_latch{0};  // port 459: latched without a guard
  const bool vplog = ::rex::LatchedFlag(vplog_latch, [&] { return bool(REXCVAR_GET(prototype_diag_viewport_log_s) > 0); });
  const auto *v = vplog ? GuestPtr<const be_u32>(viewport) : nullptr;
  if (v && ViewportLogOn(u32(v[2]) <= 300 || u32(v[3]) <= 300)) [[unlikely]] {
      RGPU_INFO("[vplog] SetViewport(struct {:08X}): {} {} {} {} z {} {}", viewport, u32(v[0]), u32(v[1]), u32(v[2]),
                u32(v[3]), std::bit_cast<float>(u32(v[4])), std::bit_cast<float>(u32(v[5])));
    native::SetViewport(native::DeviceAt(device), viewport);
    ViewportLogAfter("SetViewport", device);
    return;
  }
  native::SetViewport(native::DeviceAt(device), viewport);
}

// void D3D::SetViewport(D3DDevice*, float X, float Y, float Width, float Height,
//     float MinZ, float MaxZ) [0x821F2110]
void D3D_SetViewport_hook(u32 device, float x, float y, float width, float height, float min_z,
                          float max_z) {
  static std::atomic<int8_t> vplog_latch{0};  // port 459: latched without a guard
  const bool vplog = ::rex::LatchedFlag(vplog_latch, [&] { return bool(REXCVAR_GET(prototype_diag_viewport_log_s) > 0); });
  if (vplog && ViewportLogOn(width <= 300.0f || height <= 300.0f)) [[unlikely]] {
    RGPU_INFO("[vplog] D3D::SetViewport(floats): {} {} {} {} z {} {}", x, y, width, height, min_z, max_z);
    native::SetViewport(native::DeviceAt(device), x, y, width, height, min_z, max_z);
    ViewportLogAfter("D3D::SetViewport", device);
    return;
  }
  native::SetViewport(native::DeviceAt(device), x, y, width, height, min_z, max_z);
}

// void D3DDevice_SetScissorRect(D3DDevice*, const RECT*) [0x821F2368]
void D3DDevice_SetScissorRect_hook(u32 device, mapped_u32 rect) {
  if (!rect)
    return;
  static std::atomic<int8_t> vplog_latch{0};  // port 459: latched without a guard
  const bool vplog = ::rex::LatchedFlag(vplog_latch, [&] { return bool(REXCVAR_GET(prototype_diag_viewport_log_s) > 0); });
  const bool log = vplog && ViewportLogOn(!(u32(rect[0]) == 0 && u32(rect[1]) == 0 &&
                                            ((u32(rect[2]) == 65535 && u32(rect[3]) == 65535) ||
                                             (u32(rect[2]) == 1280 && u32(rect[3]) == 720))));
  if (log) [[unlikely]]
    RGPU_INFO("[vplog] SetScissorRect: {} {} {} {}", i32(u32(rect[0])), i32(u32(rect[1])), i32(u32(rect[2])),
              i32(u32(rect[3])));
  native::SetScissorRect(native::DeviceAt(device), i32(u32(rect[0])), i32(u32(rect[1])),
                         i32(u32(rect[2])), i32(u32(rect[3])));
  if (log) [[unlikely]]
    ViewportLogAfter("SetScissorRect", device);
}

// void D3D::SetSurfaceClip(CDevice*, int, int, int, int) [0x821F2460]: the
// window scissor and per-tile clip packets, nothing else.
void D3D_SetSurfaceClip_hook(u32 /*device*/, u32, u32, u32, u32) {}

// prototype-nx (2026-12-07, the user's shadow fault: the character's shadow a black square, the buildings' shadows cut
// at an edge that follows the character): Prototype's sub_82A6D460 is not SetSurfaceClip but D3D::SetSurfaceInfo
// (CDevice*, D3DSurface*): from the surface's word 6 it writes the MSAA config (0x29BC) and RB_SURFACE_INFO (0x2880),
// marks bit 57 of the states and bit 36 of the misc words pending, copies its default scissor RECT (0x820EB270:
// 0, 0, 0xFFFF, 0xFFFF) to 0x318C-0x3198, then tail-calls SetViewport with its default viewport (0x820EB258: 0, 0,
// 0xFFFF, 0xFFFF, 0.0, 1.0); native::SetSurfaceInfo does exactly that. The empty hook above (another game's
// SetSurfaceClip) left all of it out for its only caller left in guest code, 82A6DB18 (the game's surfaces set at once;
// the native SetRenderTarget and SetDepthStencilSurface call native::SetSurfaceInfo themselves): the shadow pass's
// 1024x1024 depth target kept the screen's 1280x720 scissor RECT, so every shadow cascade lost its rows 720-1023
// (console draw log, run200: 3582 draws at viewport 0 0 1024 1024, scissor 0 0 1024 720).
REXCVAR_DEFINE_BOOL(prototype_surface_info_native, true, "Prototype",
                    "sub_82A6D460 (D3D::SetSurfaceInfo) runs native::SetSurfaceInfo (the game's code: surface info, "
                    "MSAA, the scissor RECT and viewport reset to the surface); off, nothing (the shadow maps cut at 720 "
                    "rows)")
    .lifecycle(rex::cvar::Lifecycle::kInitOnly);
void D3D_SetSurfaceInfoPrototype_hook(u32 device, u32 surface) {
  static const bool on = REXCVAR_GET(prototype_surface_info_native);
  if (on)
    native::SetSurfaceInfo(native::DeviceAt(device), surface);
}

// void D3DDevice_SetRenderTarget(D3DDevice*, DWORD Index, D3DSurface*) [0x82248BD0]
void D3DDevice_SetRenderTarget_hook(u32 device, u32 index, u32 surface) {
  NoteSurfaceHeader(surface);  // blur-nx (2026-11-10, port 76; its key 215: blur_renut_stack_surface_headers)
  native::SetRenderTarget(native::DeviceAt(device), index, surface);
}

// void D3DDevice_SetDepthStencilSurface(D3DDevice*, D3DSurface*) [0x82248FB0]
void D3DDevice_SetDepthStencilSurface_hook(u32 device, u32 surface) {
  NoteSurfaceHeader(surface);  // blur-nx (2026-11-10, port 76; its key 215: blur_renut_stack_surface_headers)
  native::SetDepthStencilSurface(native::DeviceAt(device), surface);
}

// void D3D::SetSurfaceInfo(CDevice*, D3DSurface*) [0x82248F20]
void D3D_SetSurfaceInfo_hook(u32 device, u32 surface) {
  native::SetSurfaceInfo(native::DeviceAt(device), surface);
}

// void D3DDevice_SetPredication(D3DDevice*, DWORD PredicationMask) [0x821F9A48]
void D3DDevice_SetPredication_hook(u32 device, u32 mask) {
  native::SetPredication(native::DeviceAt(device), mask);
}

// void D3DDevice_SetCommandBufferPredication(D3DDevice*, DWORD TilePredication,
//     DWORD RunPredication) [0x826411C0]
void D3DDevice_SetCommandBufferPredication_hook(u32 device, u32 tile_predication,
                                                u32 run_predication) {
  native::SetCommandBufferPredication(native::DeviceAt(device), tile_predication,
                                      run_predication);
}

// void D3DDevice_SetShaderGPRAllocation(D3DDevice*, DWORD Flags,
//     DWORD VertexShaderCount, DWORD PixelShaderCount) [0x821EFD38]
void D3DDevice_SetShaderGPRAllocation_hook(u32 device, u32 flags, u32 vertex_count,
                                           u32 pixel_count) {
  native::SetShaderGPRAllocation(native::DeviceAt(device), flags, vertex_count, pixel_count);
}

// void D3D::CleanupGprAllocationSetup(CDevice*) [0x82637208]
void D3D_CleanupGprAllocationSetup_hook(u32 device) {
  native::CleanupGprAllocationSetup(native::DeviceAt(device));
}

// void D3DDevice_SetScreenExtentQueryMode(D3DDevice*, D3DSCREENEXTENTQUERYMODE)
// [0x826414C0]
void D3DDevice_SetScreenExtentQueryMode_hook(u32 device, u32 mode) {
  native::SetScreenExtentQueryMode(native::DeviceAt(device), mode);
}

// void D3DDevice_UnsetAll(D3DDevice*) [0x82634C10]
void D3DDevice_UnsetAll_hook(u32 device) {
  native::UnsetAll(native::DeviceAt(device));
}

// void D3D::ResetAllState(CDevice*, BOOL) [0x82255C98]
void D3D_ResetAllState_hook(u32 device, u32 /*skip_packets*/) {
  native::ResetAllState(native::DeviceAt(device));
}

// void D3D::InvalidateConstants(D3DDevice*) [0x82634B90]
void D3D_InvalidateConstants_hook(u32 device) {
  native::InvalidateConstants(native::DeviceAt(device));
}

// void D3DDevice_BlockUntilIdle(D3DDevice*) [0x82640010] (IDA: the second
// D3D::InvalidateConstants): waits for the device's current fence (N&B calls
// it before releasing a device).
void D3DDevice_BlockUntilIdle_hook(u32 device) {
  native::InvalidateConstantsAndWait(native::DeviceAt(device));
}

} // namespace

// blur-nx (2026-11-10/11, port 76; its key 213: blur_renut_occlusion_queries): D3DQuery_GetData's answer. Renut runs no
// GPU packets, so the counts an occlusion query waits for never come: under Renut, Issue(END) leaves the sample blocks
// as they were (zeros, then whatever the memory held) and GetData said "not ready" to every query for ever, so whatever
// a game hides by a query was never drawn (Blur's light glows, the tail lights' red glow). AnswerOcclusionQuery, called
// before the game's own GetData runs, writes into every block of an issued occlusion query what the reference's GPU
// writes at the ZPASS event (the SDK's command_processor.cpp, ExecutePacketType3_EVENT_WRITE_ZPD): the block zeroed,
// Total_A and ZPass_A = 1000 samples passed (little-endian, as the GPU writes them), and clears the issue's fence word,
// which GetData compares with the GPU's read pointer: the counts are in.
// The query object as XDK 2.0.11164's GetData reads it (blur-nx, sub_8224CD70; D3DQuery_Issue is sub_8224CAE8, the two
// functions holding the 0xFFFFFEED sentinel): type 9 (occlusion) at +4, issued (bit 0x40) in the byte at +20, the fence
// at +24, up to 30 sample-block pointers from +28 and their number at +148, 64-byte blocks (END counts at +0, BEGIN at
// +32). A game at another XDK checks its own GetData against this before it registers it.
// Not hooked in the base: Beautiful Katamari's XDK 2.0.5632 image links no D3DQuery_Issue / GetData (no instruction or
// data word of it holds 0xFFFFFEED). A game whose image has GetData adds RENUT_D3DQUERY_GETDATA_HOOK(sub_<address>) to
// the hook list below (or calls AnswerOcclusionQuery from a GetData hook of its own), and runs post-codegen again
// (tools/post_codegen.py: direct_calls.py --redo) so GetData's callers go through the hooked entry.
namespace renut::gpu::native {
namespace {
constexpr u32 kQueryFakeSamples = 1000;  // the SDK's query_occlusion_fake_sample_count
u32 QueryBe(const u8 *p) { return u32(p[0]) << 24 | u32(p[1]) << 16 | u32(p[2]) << 8 | u32(p[3]); }
void QueryLe(u8 *p, u32 v) {
  p[0] = u8(v);
  p[1] = u8(v >> 8);
  p[2] = u8(v >> 16);
  p[3] = u8(v >> 24);
}
}  // namespace

// blur-nx (2026-11-11, port 76; its key 213): a query block's physical address as the game's GetData forms it from a
// pointer at query +28: (p & 0x1FFFFFFF) + (((p >> 20) + 0x200) & 0x1000), read through the 0xC0000000 mapping. A
// pointer in the 0xE0000000 range (Blur's blocks: E6D8DFC0) is a page further on (the console's 4 KB offset of that
// range). Answers written at the pointer's own page were never read: GetData read the sentinel there and said not ready.
u32 QueryBlockPhysical(u32 p) { return (p & 0x1FFFFFFFu) + ((((p >> 20) + 0x200u) & 0x1000u)); }

// Port 395 (Gears-NX, StevensND/Gears-NX 1.0.0, 2026-11-20; renut_occlusion_real, off): real occlusion queries. A game
// that culls by occlusion queries (Gears' UE3 culls nearly everything it draws by them) read "1000 samples passed" for
// every one, so nothing behind a wall was ever culled. With this on (deko3d), the game's D3DQuery_Issue (a port's
// RENUT_D3DQUERY_ISSUE_HOOK) puts a samples-passed report of the GPU (DkCounter_SamplesPassed) into the render
// thread's stream at BEGIN and END, in order with the draws, into a ring of report pairs; AnswerOcclusionQuery (the
// port's RENUT_D3DQUERY_GETDATA_HOOK, blur_renut_occlusion_queries on) answers END minus BEGIN once the GPU has written
// both (each report's timestamp word, zeroed when its pair is handed out, no longer 0), and 1000 until then, as before:
// never a wait (UE3 spins on GetData until it is ready, so a query the GPU has not run yet reads visible instead of
// stalling the game on the GPU). Gears' console: 442,000 -> 317,000-335,000 draws a 10 s, GPU 28.5 -> 24.1 ms, render
// thread 23.2 -> 16.4 ms, 23 -> 26-27 fps; a picture change only in that culled primitives are not drawn, as on the 360.
// The query object's layout (the type at +4, the issued state, the fence, the blocks and their count) is the XDK's:
// this file's is Blur's XDK; Gears' 2.0.3529 had to change AnswerOcclusionQuery's offsets (its docs/gears-notes.md).
REXCVAR_DEFINE_BOOL(renut_occlusion_real, false, "Banjo/Renut",
                    "deko3d, with blur_renut_occlusion_queries and a port's D3DQuery_Issue and GetData hooks: occlusion "
                    "queries answered with the GPU's real count of samples passed when it is in by the time the game "
                    "asks (visible until then): primitives behind walls culled as on the 360 (Gears-NX: 23 -> 26-27 "
                    "fps). false: every query reads 1000 samples passed, as before")
    .lifecycle(rex::cvar::Lifecycle::kInitOnly);

namespace {
constexpr u32 kOcclusionPairs = 4096;  // ~100 queries a frame: a pair is handed out again ~40 frames later
// Port 550 (fnxf_xiii-2, renut_edram_stencil): report pairs of the renderer's own draws inside an open query, after the
// query pairs in the same pool (OcclusionExcludeBeginLocked); a query pair keeps up to kExclusionsPerPair of them.
constexpr u32 kExcludePairs = 64, kExclusionsPerPair = 4;
std::unique_ptr<plume::RenderQueryPool> g_occlusion_pool;           // render thread
std::atomic<const volatile uint64_t *> g_occlusion_words{nullptr};  // its memory (CPU uncached), 2 words a report
std::atomic<bool> g_occlusion_pool_asked{false};
std::mutex g_occlusion_mutex;
struct OcclusionPair {
  u32 pair = 0;
  bool ended = false;
  // pgr3-nx (2026-12-01, OcclusionLatest): the ended pairs this query object had before, newest first. A game that
  // issues the same query every frame and reads it before issuing it again (PGR3's sun glare) would never find its
  // newest pair in: under Renut the render thread and the GPU run a frame or two behind the game.
  u32 older[3] = {};
  u32 older_count = 0;
  uint64_t begun_ns = 0;  // pgr3-nx: when the newest pair's BEGIN was issued (steady clock), for OcclusionLatest
};
std::unordered_map<u32, OcclusionPair> g_occlusion_queries;  // by query object; g_occlusion_mutex
u32 g_occlusion_next = 0;
std::atomic<uint64_t> g_occlusion_counts[4];  // answered with a count above 0, with 0, not in yet, without a pair
// pgr3-nx (2026-12-01): host samples per guest sample of each pair's draws (the render thread's
// g_occlusion_draw_ratio at its END; 0: no draw between, taken as 1).
std::atomic<float> g_occlusion_ratio[kOcclusionPairs];
// Port 550: each query pair's exclusions (the renderer's own draws while it was open: indices into the exclusion pairs);
// g_occlusion_mutex. Render thread: the open pair and the next exclusion pair.
struct OcclusionExclusions {
  u32 slot[kExclusionsPerPair] = {};
  u32 count = 0;
};
OcclusionExclusions g_occlusion_excl[kOcclusionPairs];
u32 g_occlusion_open_pair = UINT32_MAX;
u32 g_occlusion_excl_next = 0;
int32_t g_occlusion_excl_pending = -1;  // the exclusion pair begun and not ended (-1: none)
}  // namespace
bool g_occlusion_query_open = false;  // render thread: between a BEGIN and its END (draw.cpp keeps such draws)
float g_occlusion_draw_ratio = 0.0f;  // render thread: render/draw.cpp's BindTargets, inside a query (pgr3-nx)

bool RealOcclusionOn() {
#if defined(PLUME_DEKO3D)
  static const bool on = REXCVAR_GET(renut_occlusion_real) && IsDeko3D() && banjo::renut_gpu::OcclusionQueriesOn();
  return on;
#else
  return false;
#endif
}

namespace {
void OcclusionReportLocked(u32 index) {
#if defined(PLUME_DEKO3D)
  VideoState &s = State();
  // Through the record wrapper: with the deko3d command stage (port 251) the list is the stage's proxy (plume's own call
  // on it aborted deko3d at the first query in Gears-NX).
  if (s.command_list && g_occlusion_pool)
    banjo::renut_gpu::record::ReportCounter(s.command_list, g_occlusion_pool.get(), index, 2);  // DkCounter_SamplesPassed
#else
  (void)index;
#endif
}
}  // namespace

// D3DQuery_Issue(query, flags), on the game's thread, after the game's own: BEGIN (flags bit 2) hands the query a pair
// and queues its first report, END (bit 1) its second; the draws between went into the stream in between (the deferred
// Begin*Vertices ones are flushed first).
void NoteOcclusionIssue(u32 query, u32 flags) {
  if (!RealOcclusionOn())
    return;
  const u8 *q = GuestPtr<u8>(query);
  if (!q || QueryBe(q + 4) != 9 || !(flags & 3))
    return;
  const u32 device_va = QueryBe(q);
  if (IsRecordingCommandBuffer(device_va))
    return;
  const volatile uint64_t *words = g_occlusion_words.load(std::memory_order_acquire);
  if (!words) {
    if (!g_occlusion_pool_asked.exchange(true)) {
      render_thread::Queue([] {
        VideoState &s = State();
        g_occlusion_pool = s.device ? s.device->createQueryPool((kOcclusionPairs + kExcludePairs) * 2) : nullptr;
#if defined(PLUME_DEKO3D)
        if (g_occlusion_pool)
          g_occlusion_words.store(plume::Deko3DQueryPoolWords(g_occlusion_pool.get()), std::memory_order_release);
#endif
        RGPU_INFO("[renut] occlusion queries: a ring of {} report pairs {} (renut_occlusion_real)", kOcclusionPairs,
                  g_occlusion_pool ? "made" : "NOT made");
      });
    }
    return;
  }
  FlushDeferredVertices(device_va);
  u32 index;
  {
    std::lock_guard lock(g_occlusion_mutex);
    if (flags & 2) {  // BEGIN
      const u32 pair = g_occlusion_next++ % kOcclusionPairs;
      auto *w = const_cast<uint64_t *>(words) + size_t(pair) * 4;  // both reports' value and timestamp words
      w[0] = w[1] = w[2] = w[3] = 0;
      OcclusionPair next{pair, false};
      next.begun_ns = uint64_t(std::chrono::duration_cast<std::chrono::nanoseconds>(
                                   std::chrono::steady_clock::now().time_since_epoch()).count());
      // pgr3-nx (2026-12-01): the query's earlier pairs kept, newest first (OcclusionLatest); OcclusionSamples (Gears)
      // reads only the newest, as before.
      if (const auto it = g_occlusion_queries.find(query); it != g_occlusion_queries.end()) {
        const OcclusionPair &was = it->second;
        if (was.ended)
          next.older[next.older_count++] = was.pair;
        for (u32 i = 0; i < was.older_count && next.older_count < 3; ++i)
          next.older[next.older_count++] = was.older[i];
      }
      g_occlusion_queries[query] = next;
      g_occlusion_excl[pair].count = 0;  // port 550: the pair's exclusions start again
      index = pair * 2;
    } else {  // END
      const auto it = g_occlusion_queries.find(query);
      if (it == g_occlusion_queries.end() || it->second.ended)
        return;
      it->second.ended = true;
      index = it->second.pair * 2 + 1;
    }
  }
  const bool begin = (flags & 2) != 0;
  render_thread::Queue([index, begin] {
    OcclusionReportLocked(index);
    // pgr3-nx (2026-12-01): the units of the pair's count, from the targets its draws went to (BindTargets).
    if (begin)
      g_occlusion_draw_ratio = 0.0f;
    else
      g_occlusion_ratio[index / 2].store(g_occlusion_draw_ratio, std::memory_order_release);
    g_occlusion_query_open = begin;
    g_occlusion_open_pair = begin ? index / 2 : UINT32_MAX;  // port 550: the pair the renderer's own draws are taken off
  });
}

// Port 550 (fnxf_xiii-2, renut_edram_stencil; gpu/occlusion_count_rule.h): the renderer's own samples inside a query
// pair (its exclusions' report pairs); false while any of them is not written yet.
bool PairOwnSamples(u32 pair, const volatile uint64_t *words, uint64_t &own) {
  own = 0;
  OcclusionExclusions excl;
  {
    std::lock_guard lock(g_occlusion_mutex);
    excl = g_occlusion_excl[pair % kOcclusionPairs];
  }
  for (u32 i = 0; i < excl.count && i < kExclusionsPerPair; ++i) {
    const volatile uint64_t *w = words + size_t(kOcclusionPairs + excl.slot[i] % kExcludePairs) * 4;
    if (!w[1] || !w[3])
      return false;
    own += OcclusionOwnSamples(w[0], w[2]);
  }
  return true;
}

// Port 550 (renut_edram_stencil, render/draw.cpp EdramStencilFromColourLocked): render thread, State().mutex held. The
// renderer's own draws between these two, while a game query is open, are kept out of its count: a pair of reports of
// their own around them, taken off the query's when it is answered. Nothing while no query is open.
void OcclusionExcludeBeginLocked() {
  g_occlusion_excl_pending = -1;
  if (!RealOcclusionOn() || !g_occlusion_query_open || g_occlusion_open_pair >= kOcclusionPairs)
    return;
  const volatile uint64_t *words = g_occlusion_words.load(std::memory_order_acquire);
  if (!words)
    return;
  const u32 e = g_occlusion_excl_next++ % kExcludePairs;
  auto *w = const_cast<uint64_t *>(words) + size_t(kOcclusionPairs + e) * 4;
  w[0] = w[1] = w[2] = w[3] = 0;
  OcclusionReportLocked((kOcclusionPairs + e) * 2);
  g_occlusion_excl_pending = int32_t(e);
}

void OcclusionExcludeEndLocked() {
  if (g_occlusion_excl_pending < 0)
    return;
  const u32 e = u32(g_occlusion_excl_pending);
  g_occlusion_excl_pending = -1;
  OcclusionReportLocked((kOcclusionPairs + e) * 2 + 1);
  if (g_occlusion_open_pair >= kOcclusionPairs)
    return;
  std::lock_guard lock(g_occlusion_mutex);
  OcclusionExclusions &x = g_occlusion_excl[g_occlusion_open_pair];
  if (x.count < kExclusionsPerPair) {
    x.slot[x.count++] = e;
  } else {
    static std::atomic<bool> told{false};
    if (!told.exchange(true))
      RGPU_INFO("[renut] occlusion queries: more than {} renderer draws in one query: the rest counted as the game's "
                "(renut_edram_stencil)", kExclusionsPerPair);
  }
}

// pgr3-nx (2026-12-01, the user: "please fix the sun glare"; renut_occlusion_real): the newest of a query object's
// pairs (its last BEGIN / END, then up to three before it) that the GPU has written both reports of, its count in
// guest samples (divided by g_occlusion_ratio: the render scale squared and the host's samples per pixel over the
// guest's). Unlike OcclusionSamples (Gears: the newest pair or visible), a game reading a query each frame before it
// issues it again gets a count a frame or two old.
// The answer (d3d_native.h OcclusionAnswer): kOcclusionIn with the count; kOcclusionPending while the query was issued
// under a second ago and no pair is in (a GetData hook answers "not ready", S_FALSE, as the console's D3D does while its
// GPU has not written the counts); kOcclusionNever for a query never issued (the console's GetData then sums blocks
// holding no counts: S_OK, 0 samples; PGR3's glare issues a query only after a GetData that said S_OK, so answering
// S_FALSE there stopped every glare query for good: Ryujinx run ryuglare4); kOcclusionStale when it has been pending
// for a second (a GPU that writes no reports: the hook answers as without real queries); kOcclusionOff.
int OcclusionLatest(u32 query, u32 &samples) {
  if (!RealOcclusionOn())
    return kOcclusionOff;
  const volatile uint64_t *words = g_occlusion_words.load(std::memory_order_acquire);
  if (!words)
    return kOcclusionNever;  // the pool is being made: its first query is issued after this answer
  u32 pairs[4];
  u32 count = 0;
  bool known = false;
  uint64_t begun_ns = 0;
  {
    std::lock_guard lock(g_occlusion_mutex);
    const auto it = g_occlusion_queries.find(query);
    if (it != g_occlusion_queries.end()) {
      known = true;
      begun_ns = it->second.begun_ns;
      if (it->second.ended)
        pairs[count++] = it->second.pair;
      for (u32 i = 0; i < it->second.older_count; ++i)
        pairs[count++] = it->second.older[i];
    }
  }
  bool in = false;
  for (u32 i = 0; i < count && !in; ++i) {
    const volatile uint64_t *w = words + size_t(pairs[i]) * 4;
    if (!w[1] || !w[3])
      continue;
    const uint64_t a = w[0], b = w[2];
    if (b < a)
      continue;
    uint64_t own = 0;  // port 550: the renderer's own draws inside it
    if (!PairOwnSamples(pairs[i], words, own))
      continue;
    float ratio = g_occlusion_ratio[pairs[i]].load(std::memory_order_acquire);
    if (!(ratio > 0.0f))
      ratio = 1.0f;
    samples = u32(std::min(double(OcclusionGameSamples(a, b, own)) / double(ratio) + 0.5, double(0xFFFFFFFFu)));
    g_occlusion_counts[samples ? 0 : 1].fetch_add(1, std::memory_order_relaxed);
    in = true;
  }
  int answer = kOcclusionIn;
  if (!in) {
    const uint64_t now_ns = uint64_t(std::chrono::duration_cast<std::chrono::nanoseconds>(
                                         std::chrono::steady_clock::now().time_since_epoch()).count());
    answer = !known ? kOcclusionNever : now_ns - begun_ns < 1'000'000'000ull ? kOcclusionPending : kOcclusionStale;
    g_occlusion_counts[answer == kOcclusionPending ? 2 : 3].fetch_add(1, std::memory_order_relaxed);
  }
  static std::atomic<uint32_t> calls{0};
  const uint32_t n = calls.fetch_add(1, std::memory_order_relaxed) + 1;
  if (n <= 4 || n % 2000 == 0)
    RGPU_INFO("[renut] occlusion queries (renut_occlusion_real, OcclusionLatest), so far: {} with the GPU's count ({} "
              "of them 0 samples), {} not in yet, {} never issued or stale; this one {:08X}: {}",
              g_occlusion_counts[0].load() + g_occlusion_counts[1].load(), g_occlusion_counts[1].load(),
              g_occlusion_counts[2].load(), g_occlusion_counts[3].load(), query,
              in ? fmt::format("{} samples", samples)
                 : std::string(answer == kOcclusionPending ? "not in yet"
                               : answer == kOcclusionNever ? "never issued" : "stale"));
  return answer;
}

// The samples GetData reads for an issued query: the GPU's count once both reports are in, else the fallback.
u32 OcclusionSamples(u32 query, u32 fallback) {
  if (!RealOcclusionOn())
    return fallback;
  const volatile uint64_t *words = g_occlusion_words.load(std::memory_order_acquire);
  u32 pair = 0;
  bool have = false;
  {
    std::lock_guard lock(g_occlusion_mutex);
    const auto it = g_occlusion_queries.find(query);
    if (it != g_occlusion_queries.end() && it->second.ended) {
      pair = it->second.pair;
      have = true;
    }
  }
  u32 samples = fallback;
  if (!have || !words) {
    g_occlusion_counts[3].fetch_add(1, std::memory_order_relaxed);
  } else {
    const volatile uint64_t *w = words + size_t(pair) * 4;
    uint64_t own = 0;  // port 550: the renderer's own draws inside it
    if (w[1] && w[3] && PairOwnSamples(pair, words, own)) {
      const uint64_t a = w[0], b = w[2];
      samples = b >= a ? u32(std::min<uint64_t>(OcclusionGameSamples(a, b, own), 0xFFFFFFFFull)) : fallback;
      g_occlusion_counts[samples ? 0 : 1].fetch_add(1, std::memory_order_relaxed);
    } else {
      g_occlusion_counts[2].fetch_add(1, std::memory_order_relaxed);
    }
  }
  static std::atomic<uint32_t> calls{0};
  if ((calls.fetch_add(1, std::memory_order_relaxed) + 1) % 5000 == 0)
    RGPU_INFO("[renut] occlusion queries (renut_occlusion_real), so far: {} answered with the GPU's count ({} of them 0 "
              "samples: culled), {} not in yet (visible), {} without a pair (visible)",
              g_occlusion_counts[0].load() + g_occlusion_counts[1].load(), g_occlusion_counts[1].load(),
              g_occlusion_counts[2].load(), g_occlusion_counts[3].load());
  return samples;
}

bool AnswerOcclusionQuery(u32 query) {
  if (!banjo::renut_gpu::OcclusionQueriesOn())
    return false;
  u8 *q = GuestPtr<u8>(query);
  if (!q || QueryBe(q + 4) != 9 || !(q[20] & 0x40))
    return false;
  const u32 blocks = std::min<u32>(QueryBe(q + 148), 30);
  // Port 395 (Gears-NX): the GPU's count in the first block and 0 in the rest with renut_occlusion_real; off, 1000 in
  // every block, as before.
  const bool real = RealOcclusionOn();
  u32 samples = real ? OcclusionSamples(query, kQueryFakeSamples) : kQueryFakeSamples;
  bool answered = false;
  for (u32 i = 0; i < blocks; ++i) {
    const u32 pointer = QueryBe(q + 28 + 4 * i);
    if (!pointer)
      continue;
    // Every issued query, not only blocks holding the sentinel (under Renut they hold zeros or leftover memory): the
    // reference's answer for every query is 1000 passed.
    u8 *block = GuestPhysicalPtr<u8>(QueryBlockPhysical(pointer));
    std::memset(block, 0, 64);
    QueryLe(block + 0, samples);   // Total_A
    QueryLe(block + 16, samples);  // ZPass_A
    if (real)
      samples = 0;  // port 395: the later blocks add nothing (the count is the first block's)
    answered = true;
  }
  if (answered) {
    std::memset(q + 24, 0, 4);
    static uint32_t logged = 0;
    if (logged++ < 4)
      RGPU_INFO("[renut] occlusion query {:08X}: {} block(s) answered with {} samples passed, as the reference's GPU "
                "does (blur_renut_occlusion_queries)", query, blocks, kQueryFakeSamples);
  }
  return answered;
}
}  // namespace renut::gpu::native

// blur-nx (2026-11-10/11, port 76; its key 213): D3DQuery_GetData(query, data, size, flags) at the game's own address:
// the answer above, then the game's GetData (its __imp__), whose result the game gets. Under the emulated renderer the
// game's GetData alone (BANJO_RENUT_HOOK). One line in the hook list: RENUT_D3DQUERY_GETDATA_HOOK(sub_8224CD70);
// (blur-nx's address; the base registers none, see AnswerOcclusionQuery).
#define RENUT_D3DQUERY_GETDATA_HOOK(subroutine)                                                                   \
  REX_IMPORT(__imp__##subroutine, renut_query_get_data_original_##subroutine, u32(u32, u32, u32, u32));          \
  static u32 renut_query_get_data_##subroutine(u32 query, u32 data, u32 size, u32 flags) {                        \
    ::renut::gpu::native::AnswerOcclusionQuery(query);                                                            \
    return renut_query_get_data_original_##subroutine(query, data, size, flags);                                  \
  }                                                                                                               \
  BANJO_RENUT_HOOK(subroutine, renut_query_get_data_##subroutine)

// prototype-nx (2026-11-28): D3DQuery_GetData at XDK 2.0.7978 is sub_82A76480 (one of the two functions holding the
// 0xFFFFFEED sentinel; Issue is sub_82A757E0). Its reads match blur-nx's layout: type 9 at +4, the issued bit 0x40 in
// the byte at +20, the fence at +24, the block count at +148, the block address ((p >> 20) + 0x200) & 0x1000 over
// 0xC0000000. Unbound, every occlusion query stayed "not ready": the main pass drew ~140 of the ~835 objects its
// shadow passes drew (buildings, characters, the street missing; tile1 vs tile1ref).
RENUT_D3DQUERY_GETDATA_HOOK(sub_82A76480);

// prototype-nx (2026-11-28): sub_82A7E940(device, kind, start, count) reserves room in the ring for count float
// constants from register start (a SET_CONSTANT 0x2D header, 3 padding words) and returns where their data goes; the
// caller writes them there itself. Its one caller (sub_82A1B8B0, at 0x82A1BB24: kind 0, start 0, count 4) writes each
// object's 4x4 matrix into c0-c3 with VMX stores, ~21000 times a second in play. Renut reads no ring: those matrices
// never reached it, so the colour pass drew with whatever c0-c3 held (the scene's buildings, the street and the
// characters drawn elsewhere, only the clear colour left: tile1/query2 vs tile1ref, census3: 4.2 M calls). Here the
// room is the device's own vertex shader constants (where the game's other constants go and Renut reads them) and
// their groups are marked pending as D3D's SetVertexShaderConstantF marks them. kind != 0 is not seen: it keeps the
// game's ring write.
REX_IMPORT(__imp__sub_82A7E940, prototype_ring_constants_original, u32(u32, u32, u32, u32));
static u32 prototype_ring_constants(u32 device, u32 kind, u32 start, u32 count) {
  auto *dev = GuestPtr<d3d::Device>(device);
  if (!dev || kind != 0 || !count || start + count > 256) {
    static std::atomic<u32> logged{0};
    if (logged++ < 4)
      RGPU_WARN("prototype-nx: ring constants kind {} start {} count {}: left to the game's ring write", kind, start,
                count);
    return prototype_ring_constants_original(device, kind, start, count);
  }
  uint64_t mask = 0;
  for (u32 group = start / 4; group <= (start + count - 1) / 4; ++group)
    mask |= uint64_t(1) << (63 - group);
  dev->m_Pending[0] = uint64_t(dev->m_Pending[0]) | mask;
  return device + u32(offsetof(d3d::Device, m_Constants) + offsetof(d3d::Constants, VertexShaderF)) + start * 16;
}
BANJO_RENUT_HOOK(sub_82A7E940, prototype_ring_constants);

// Port 395 (Gears-NX; renut_occlusion_real): a port's D3DQuery_Issue (the device at query +0, flags bit 2 BEGIN, bit 1
// END), the game's own first, then the query's report into the render thread's stream. One line in the hook list:
// RENUT_D3DQUERY_ISSUE_HOOK(sub_82242AC0); (Gears' address; the base registers none).
#define RENUT_D3DQUERY_ISSUE_HOOK(subroutine)                                                                     \
  REX_IMPORT(__imp__##subroutine, renut_query_issue_original_##subroutine, void(u32, u32));                       \
  static void renut_query_issue_##subroutine(u32 query, u32 flags) {                                              \
    renut_query_issue_original_##subroutine(query, flags);                                                        \
    ::renut::gpu::native::NoteOcclusionIssue(query, flags);                                                       \
  }                                                                                                               \
  BANJO_RENUT_HOOK(subroutine, renut_query_issue_##subroutine)

// Port 629 (nier-nx dc28b744, 2026-12-08; LoLrD/nier-nx): the XDK's D3DDevice_GpuLoadShaderConstantF4Pointer(device,
// pixel, start, count, constant buffer, offset in vectors) loads a shader's float constants from a constant buffer by a
// LOAD_ALU_CONSTANT packet the game's own code writes into its ring, past every SetShaderConstantF: Renut never saw them
// (NieR's sky, many of its materials and every effect pass drew with the constants before). At the game's own address the
// constants are copied from the buffer (its data address at +24, as a vertex buffer's) into the device's m_Constants and
// their groups marked in m_Pending, as SetVertexShaderConstantF / SetPixelShaderConstantF do. Hardened: at most 256
// registers, the device, the buffer and its data checked. renut_gpu_load_shader_constants = false: the game's own
// function, as before. One line in the hook list: RENUT_GPU_LOAD_SHADER_CONSTANTS_HOOK(sub_8260C7D0); (NieR's address;
// the base registers none: Katamari does not call it).
REXCVAR_DEFINE_BOOL(renut_gpu_load_shader_constants, true, "Renut",
                    "A port's D3DDevice_GpuLoadShaderConstantF4Pointer (RENUT_GPU_LOAD_SHADER_CONSTANTS_HOOK) copies "
                    "the constants into the device as SetShaderConstantF does (nier-nx). false: the game's own "
                    "function, whose ring packet Renut does not read")
    .lifecycle(rex::cvar::Lifecycle::kInitOnly);
namespace renut::gpu::native {
bool GpuLoadShaderConstantsOn() {
  static const bool on = REXCVAR_GET(renut_gpu_load_shader_constants);
  return on;
}
void GpuLoadShaderConstantF4Pointer(u32 device_va, u32 pixel, u32 start, u32 count, u32 buffer_va, u32 offset) {
  auto *device = GuestPtr<d3d::Device>(device_va);
  const auto *buffer = GuestPtr<const be_u32>(buffer_va);
  if (!device || !buffer || !count || start >= 256)
    return;
  count = std::min(count, 256u - start);
  const u32 data_va = u32(buffer[6]) + offset * 16;
  const auto *data = GuestPtr<const u8>(data_va);
  if (!data)
    return;
  auto *registers = pixel ? device->m_Constants.PixelShaderF : device->m_Constants.VertexShaderF;
  std::memcpy(registers[start], data, size_t(count) * 16);
  uint64_t mask = 0;
  for (u32 group = start >> 2; group <= (start + count - 1) >> 2; ++group)
    mask |= uint64_t(1) << (63 - group);
  device->m_Pending[pixel ? 1 : 0] = uint64_t(device->m_Pending[pixel ? 1 : 0]) | mask;
  static uint32_t logged = 0;
  if (logged++ < 4)
    RGPU_INFO("[renut] GpuLoadShaderConstantF4Pointer: {} constants {}-{} from {:08X} (renut_gpu_load_shader_constants)",
              pixel ? "pixel" : "vertex", start, start + count - 1, data_va);
}
}  // namespace renut::gpu::native
#define RENUT_GPU_LOAD_SHADER_CONSTANTS_HOOK(subroutine)                                                           \
  REX_IMPORT(__imp__##subroutine, renut_gpu_load_constants_original_##subroutine,                                 \
             void(u32, u32, u32, u32, u32, u32));                                                                \
  static void renut_gpu_load_constants_##subroutine(u32 device, u32 pixel, u32 start, u32 count, u32 buffer,        \
                                                    u32 offset) {                                                   \
    if (::renut::gpu::native::GpuLoadShaderConstantsOn()) {                                                         \
      ::renut::gpu::native::GpuLoadShaderConstantF4Pointer(device, pixel, start, count, buffer, offset);            \
      return;                                                                                                       \
    }                                                                                                               \
    renut_gpu_load_constants_original_##subroutine(device, pixel, start, count, buffer, offset);                    \
  }                                                                                                                 \
  BANJO_RENUT_HOOK(subroutine, renut_gpu_load_constants_##subroutine)

// Render states, by their index in N&B's table (off_82E506F0).
BANJO_RENUT_HOOK(sub_82A6AFA0, SetRenderStateHook<10>);  // D3DDevice_SetRenderState_ZEnable  // prototype-nx: render state table 82D3F128 index 10 (setter, entry 82D3F1A0) (was sub_82A6AFA0)
BANJO_RENUT_HOOK(sub_82A6B010, SetRenderStateHook<11>);  // D3DDevice_SetRenderState_ZFunc  // prototype-nx: render state table 82D3F128 index 11 (setter, entry 82D3F1AC) (was sub_82A6B010)
BANJO_RENUT_HOOK(sub_82A6AFE0, SetRenderStateHook<12>);  // D3DDevice_SetRenderState_ZWriteEnable  // prototype-nx: render state table 82D3F128 index 12 (setter, entry 82D3F1B8) (was sub_82A6AFE0)
BANJO_RENUT_HOOK(sub_82A6A8A8, SetRenderStateHook<13>);  // D3DDevice_SetRenderState_FillMode  // prototype-nx: render state table 82D3F128 index 13 (setter, entry 82D3F1C4) (was sub_82A6A8A8)
BANJO_RENUT_HOOK(sub_82A6A878, SetRenderStateHook<14>);  // D3DDevice_SetRenderState_CullMode  // prototype-nx: render state table 82D3F128 index 14 (setter, entry 82D3F1D0) (was sub_82A6A878)
BANJO_RENUT_HOOK(sub_82A6A910, SetRenderStateHook<15>);  // D3DDevice_SetRenderState_AlphaBlendEnable  // prototype-nx: render state table 82D3F128 index 15 (setter, entry 82D3F1DC) (was sub_82A6A910)
BANJO_RENUT_HOOK(sub_82A6ACA0, SetRenderStateHook<16>);  // D3DDevice_SetRenderState_SeparateAlphaBlendEnable  // prototype-nx: render state table 82D3F128 index 16 (setter, entry 82D3F1E8) (was sub_82A6ACA0)
BANJO_RENUT_HOOK(sub_82A6ADC8, SetRenderStateHook<17>);  // D3DDevice_SetRenderState_BlendFactor  // prototype-nx: render state table 82D3F128 index 17 (setter, entry 82D3F1F4) (was sub_82A6ADC8)
BANJO_RENUT_HOOK(sub_82A6AA30, SetRenderStateHook<18>);  // D3DDevice_SetRenderState_SrcBlend  // prototype-nx: render state table 82D3F128 index 18 (setter, entry 82D3F200) (was sub_82A6AA30)
BANJO_RENUT_HOOK(sub_82A6AAC0, SetRenderStateHook<19>);  // D3DDevice_SetRenderState_DestBlend  // prototype-nx: render state table 82D3F128 index 19 (setter, entry 82D3F20C) (was sub_82A6AAC0)
BANJO_RENUT_HOOK(sub_82A6A9A0, SetRenderStateHook<20>);  // D3DDevice_SetRenderState_BlendOp  // prototype-nx: render state table 82D3F128 index 20 (setter, entry 82D3F218) (was sub_82A6A9A0)
BANJO_RENUT_HOOK(sub_82A6ABC0, SetRenderStateHook<21>);  // D3DDevice_SetRenderState_SrcBlendAlpha  // prototype-nx: render state table 82D3F128 index 21 (setter, entry 82D3F224) (was sub_82A6ABC0)
BANJO_RENUT_HOOK(sub_82A6AC30, SetRenderStateHook<22>);  // D3DDevice_SetRenderState_DestBlendAlpha  // prototype-nx: render state table 82D3F128 index 22 (setter, entry 82D3F230) (was sub_82A6AC30)
BANJO_RENUT_HOOK(sub_82A6AB50, SetRenderStateHook<23>);  // D3DDevice_SetRenderState_BlendOpAlpha  // prototype-nx: render state table 82D3F128 index 23 (setter, entry 82D3F23C) (was sub_82A6AB50)
BANJO_RENUT_HOOK(sub_82A6A8D8, SetRenderStateHook<24>);  // D3DDevice_SetRenderState_AlphaTestEnable  // prototype-nx: render state table 82D3F128 index 24 (setter, entry 82D3F248) (was sub_82A6A8D8)
BANJO_RENUT_HOOK(sub_82A6AD38, SetRenderStateHook<25>);  // D3DDevice_SetRenderState_AlphaRef  // prototype-nx: render state table 82D3F128 index 25 (setter, entry 82D3F254) (was sub_82A6AD38)
BANJO_RENUT_HOOK(sub_82A6AD98, SetRenderStateHook<26>);  // D3DDevice_SetRenderState_AlphaFunc  // prototype-nx: render state table 82D3F128 index 26 (setter, entry 82D3F260) (was sub_82A6AD98)
BANJO_RENUT_HOOK(sub_82A6B048, SetRenderStateHook<27>);  // D3DDevice_SetRenderState_StencilEnable  // prototype-nx: render state table 82D3F128 index 27 (setter, entry 82D3F26C) (was sub_82A6B048)
BANJO_RENUT_HOOK(sub_82A6B088, SetRenderStateHook<28>);  // D3DDevice_SetRenderState_TwoSidedStencilMode  // prototype-nx: render state table 82D3F128 index 28 (setter, entry 82D3F278) (was sub_82A6B088)
BANJO_RENUT_HOOK(sub_82A6B0F0, SetRenderStateHook<29>);  // D3DDevice_SetRenderState_StencilFail  // prototype-nx: render state table 82D3F128 index 29 (setter, entry 82D3F284) (was sub_82A6B0F0)
BANJO_RENUT_HOOK(sub_82A6B128, SetRenderStateHook<30>);  // D3DDevice_SetRenderState_StencilZFail  // prototype-nx: render state table 82D3F128 index 30 (setter, entry 82D3F290) (was sub_82A6B128)
BANJO_RENUT_HOOK(sub_82A6B160, SetRenderStateHook<31>);  // D3DDevice_SetRenderState_StencilPass  // prototype-nx: render state table 82D3F128 index 31 (setter, entry 82D3F29C) (was sub_82A6B160)
BANJO_RENUT_HOOK(sub_82A6B0C0, SetRenderStateHook<32>);  // D3DDevice_SetRenderState_StencilFunc  // prototype-nx: render state table 82D3F128 index 32 (setter, entry 82D3F2A8) (was sub_82A6B0C0)
BANJO_RENUT_HOOK(sub_82A6B260, SetRenderStateHook<33>);  // D3DDevice_SetRenderState_StencilRef  // prototype-nx: render state table 82D3F128 index 33 (setter, entry 82D3F2B4) (was sub_82A6B260)
BANJO_RENUT_HOOK(sub_82A6B280, SetRenderStateHook<34>);  // D3DDevice_SetRenderState_StencilMask  // prototype-nx: render state table 82D3F128 index 34 (setter, entry 82D3F2C0) (was sub_82A6B280)
BANJO_RENUT_HOOK(sub_82A6B2A0, SetRenderStateHook<35>);  // D3DDevice_SetRenderState_StencilWriteMask  // prototype-nx: render state table 82D3F128 index 35 (setter, entry 82D3F2CC) (was sub_82A6B2A0)
BANJO_RENUT_HOOK(sub_82A6B1C0, SetRenderStateHook<36>);  // D3DDevice_SetRenderState_CCWStencilFail  // prototype-nx: render state table 82D3F128 index 36 (setter, entry 82D3F2D8) (was sub_82A6B1C0)
BANJO_RENUT_HOOK(sub_82A6B1F8, SetRenderStateHook<37>);  // D3DDevice_SetRenderState_CCWStencilZFail  // prototype-nx: render state table 82D3F128 index 37 (setter, entry 82D3F2E4) (was sub_82A6B1F8)
BANJO_RENUT_HOOK(sub_82A6B230, SetRenderStateHook<38>);  // D3DDevice_SetRenderState_CCWStencilPass  // prototype-nx: render state table 82D3F128 index 38 (setter, entry 82D3F2F0) (was sub_82A6B230)
BANJO_RENUT_HOOK(sub_82A6B190, SetRenderStateHook<39>);  // D3DDevice_SetRenderState_CCWStencilFunc  // prototype-nx: render state table 82D3F128 index 39 (setter, entry 82D3F2FC) (was sub_82A6B190)
BANJO_RENUT_HOOK(sub_82A6B2C0, SetRenderStateHook<40>);  // D3DDevice_SetRenderState_CCWStencilRef  // prototype-nx: render state table 82D3F128 index 40 (setter, entry 82D3F308) (was sub_82A6B2C0)
BANJO_RENUT_HOOK(sub_82A6B2E0, SetRenderStateHook<41>);  // D3DDevice_SetRenderState_CCWStencilMask  // prototype-nx: render state table 82D3F128 index 41 (setter, entry 82D3F314) (was sub_82A6B2E0)
BANJO_RENUT_HOOK(sub_82A6B300, SetRenderStateHook<42>);  // D3DDevice_SetRenderState_CCWStencilWriteMask  // prototype-nx: render state table 82D3F128 index 42 (setter, entry 82D3F320) (was sub_82A6B300)
BANJO_RENUT_HOOK(sub_82A6B320, SetRenderStateHook<43>);  // D3DDevice_SetRenderState_ClipPlaneEnable  // prototype-nx: render state table 82D3F128 index 43 (setter, entry 82D3F32C) (was sub_82A6B320)
BANJO_RENUT_HOOK(sub_82A6B650, SetRenderStateHook<44>);  // D3DDevice_SetRenderState_PointSize  // prototype-nx: render state table 82D3F128 index 44 (setter, entry 82D3F338) (was sub_82A6B650)
BANJO_RENUT_HOOK(sub_82A6B6A8, SetRenderStateHook<45>);  // D3DDevice_SetRenderState_PointSizeMin  // prototype-nx: render state table 82D3F128 index 45 (setter, entry 82D3F344) (was sub_82A6B6A8)
BANJO_RENUT_HOOK(sub_82A6B640, SetRenderStateHook<46>);  // D3DDevice_SetRenderState_PointSpriteEnable  // prototype-nx: render state table 82D3F128 index 46 (setter, entry 82D3F350) (was sub_82A6B640)
BANJO_RENUT_HOOK(sub_82A6B6F8, SetRenderStateHook<47>);  // D3DDevice_SetRenderState_PointSizeMax  // prototype-nx: render state table 82D3F128 index 47 (setter, entry 82D3F35C) (was sub_82A6B6F8)
BANJO_RENUT_HOOK(sub_82A6B4F0, SetRenderStateHook<48>);  // D3DDevice_SetRenderState_MultiSampleAntiAlias  // prototype-nx: render state table 82D3F128 index 48 (setter, entry 82D3F368) (was sub_82A6B4F0)
BANJO_RENUT_HOOK(sub_82A6B520, SetRenderStateHook<49>);  // D3DDevice_SetRenderState_MultiSampleMask  // prototype-nx: render state table 82D3F128 index 49 (setter, entry 82D3F374) (was sub_82A6B520)
BANJO_RENUT_HOOK(sub_82A6D3B0, SetRenderStateHook<50>);  // D3DDevice_SetRenderState_ScissorTestEnable  // prototype-nx: render state table 82D3F128 index 50 (setter, entry 82D3F380) (was sub_82A6D3B0)
BANJO_RENUT_HOOK(sub_82A6B380, SetRenderStateHook<51>);  // D3DDevice_SetRenderState_SlopeScaleDepthBias  // prototype-nx: render state table 82D3F128 index 51 (setter, entry 82D3F38C) (was sub_82A6B380)
BANJO_RENUT_HOOK(sub_82A6B448, SetRenderStateHook<52>);  // D3DDevice_SetRenderState_DepthBias  // prototype-nx: render state table 82D3F128 index 52 (setter, entry 82D3F398) (was sub_82A6B448)
BANJO_RENUT_HOOK(sub_82A6B540, SetRenderStateHook<53>);  // D3DDevice_SetRenderState_ColorWriteEnable  // prototype-nx: render state table 82D3F128 index 53 (setter, entry 82D3F3A4) (was sub_82A6B540)
BANJO_RENUT_HOOK(sub_82A6B580, SetRenderStateHook<54>);  // D3DDevice_SetRenderState_ColorWriteEnable1  // prototype-nx: render state table 82D3F128 index 54 (setter, entry 82D3F3B0) (was sub_82A6B580)
BANJO_RENUT_HOOK(sub_82A6B5C0, SetRenderStateHook<55>);  // D3DDevice_SetRenderState_ColorWriteEnable2  // prototype-nx: render state table 82D3F128 index 55 (setter, entry 82D3F3BC) (was sub_82A6B5C0)
BANJO_RENUT_HOOK(sub_82A6B600, SetRenderStateHook<56>);  // D3DDevice_SetRenderState_ColorWriteEnable3  // prototype-nx: render state table 82D3F128 index 56 (setter, entry 82D3F3C8) (was sub_82A6B600)
BANJO_RENUT_HOOK(sub_82A6BDC8, SetRenderStateHook<57>);  // D3DDevice_SetRenderState_TessellationMode  // prototype-nx: render state table 82D3F128 index 57 (setter, entry 82D3F3D4) (was sub_82A6BDC8)
BANJO_RENUT_HOOK(sub_82A6BD58, SetRenderStateHook<58>);  // D3DDevice_SetRenderState_MinTessellationLevel  // prototype-nx: render state table 82D3F128 index 58 (setter, entry 82D3F3E0) (was sub_82A6BD58)
BANJO_RENUT_HOOK(sub_82A6BD90, SetRenderStateHook<59>);  // D3DDevice_SetRenderState_MaxTessellationLevel  // prototype-nx: render state table 82D3F128 index 59 (setter, entry 82D3F3EC) (was sub_82A6BD90)
BANJO_RENUT_HOOK(sub_82A6B748, SetRenderStateHook<60>);  // D3DDevice_SetRenderState_Wrap0  // prototype-nx: render state table 82D3F128 index 60 (setter, entry 82D3F3F8) (was sub_82A6B748)
BANJO_RENUT_HOOK(sub_82A6B768, SetRenderStateHook<61>);  // D3DDevice_SetRenderState_Wrap1  // prototype-nx: render state table 82D3F128 index 61 (setter, entry 82D3F404) (was sub_82A6B768)
BANJO_RENUT_HOOK(sub_82A6B790, SetRenderStateHook<62>);  // D3DDevice_SetRenderState_Wrap2  // prototype-nx: render state table 82D3F128 index 62 (setter, entry 82D3F410) (was sub_82A6B790)
BANJO_RENUT_HOOK(sub_82A6B7B8, SetRenderStateHook<63>);  // D3DDevice_SetRenderState_Wrap3  // prototype-nx: render state table 82D3F128 index 63 (setter, entry 82D3F41C) (was sub_82A6B7B8)
BANJO_RENUT_HOOK(sub_82A6B7E0, SetRenderStateHook<64>);  // D3DDevice_SetRenderState_Wrap4  // prototype-nx: render state table 82D3F128 index 64 (setter, entry 82D3F428) (was sub_82A6B7E0)
BANJO_RENUT_HOOK(sub_82A6B808, SetRenderStateHook<65>);  // D3DDevice_SetRenderState_Wrap5  // prototype-nx: render state table 82D3F128 index 65 (setter, entry 82D3F434) (was sub_82A6B808)
BANJO_RENUT_HOOK(sub_82A6B830, SetRenderStateHook<66>);  // D3DDevice_SetRenderState_Wrap6  // prototype-nx: render state table 82D3F128 index 66 (setter, entry 82D3F440) (was sub_82A6B830)
BANJO_RENUT_HOOK(sub_82A6B858, SetRenderStateHook<67>);  // D3DDevice_SetRenderState_Wrap7  // prototype-nx: render state table 82D3F128 index 67 (setter, entry 82D3F44C) (was sub_82A6B858)
BANJO_RENUT_HOOK(sub_82A6B878, SetRenderStateHook<68>);  // D3DDevice_SetRenderState_Wrap8  // prototype-nx: render state table 82D3F128 index 68 (setter, entry 82D3F458) (was sub_82A6B878)
BANJO_RENUT_HOOK(sub_82A6B898, SetRenderStateHook<69>);  // D3DDevice_SetRenderState_Wrap9  // prototype-nx: render state table 82D3F128 index 69 (setter, entry 82D3F464) (was sub_82A6B898)
BANJO_RENUT_HOOK(sub_82A6B8C0, SetRenderStateHook<70>);  // D3DDevice_SetRenderState_Wrap10  // prototype-nx: render state table 82D3F128 index 70 (setter, entry 82D3F470) (was sub_82A6B8C0)
BANJO_RENUT_HOOK(sub_82A6B8E8, SetRenderStateHook<71>);  // D3DDevice_SetRenderState_Wrap11  // prototype-nx: render state table 82D3F128 index 71 (setter, entry 82D3F47C) (was sub_82A6B8E8)
BANJO_RENUT_HOOK(sub_82A6B910, SetRenderStateHook<72>);  // D3DDevice_SetRenderState_Wrap12  // prototype-nx: render state table 82D3F128 index 72 (setter, entry 82D3F488) (was sub_82A6B910)
BANJO_RENUT_HOOK(sub_82A6B938, SetRenderStateHook<73>);  // D3DDevice_SetRenderState_Wrap13  // prototype-nx: render state table 82D3F128 index 73 (setter, entry 82D3F494) (was sub_82A6B938)
BANJO_RENUT_HOOK(sub_82A6B960, SetRenderStateHook<74>);  // D3DDevice_SetRenderState_Wrap14  // prototype-nx: render state table 82D3F128 index 74 (setter, entry 82D3F4A0) (was sub_82A6B960)
BANJO_RENUT_HOOK(sub_82A6B988, SetRenderStateHook<75>);  // D3DDevice_SetRenderState_Wrap15  // prototype-nx: render state table 82D3F128 index 75 (setter, entry 82D3F4AC) (was sub_82A6B988)
BANJO_RENUT_HOOK(sub_82A6BAA8, SetRenderStateHook<76>);  // D3DDevice_SetRenderState_ViewportEnable  // prototype-nx: render state table 82D3F128 index 76 (setter, entry 82D3F4B8) (was sub_82A6BAA8)
BANJO_RENUT_HOOK(sub_82A6BAF8, SetRenderStateHook<77>);  // D3DDevice_SetRenderState_HighPrecisionBlendEnable  // prototype-nx: render state table 82D3F128 index 77 (setter, entry 82D3F4C4) (was sub_82A6BAF8)
BANJO_RENUT_HOOK(sub_82A6BB90, SetRenderStateHook<78>);  // D3DDevice_SetRenderState_HighPrecisionBlendEnable1  // prototype-nx: render state table 82D3F128 index 78 (setter, entry 82D3F4D0) (was sub_82A6BB90)
BANJO_RENUT_HOOK(sub_82A6BC28, SetRenderStateHook<79>);  // D3DDevice_SetRenderState_HighPrecisionBlendEnable2  // prototype-nx: render state table 82D3F128 index 79 (setter, entry 82D3F4DC) (was sub_82A6BC28)
BANJO_RENUT_HOOK(sub_82A6BCC0, SetRenderStateHook<80>);  // D3DDevice_SetRenderState_HighPrecisionBlendEnable3  // prototype-nx: render state table 82D3F128 index 80 (setter, entry 82D3F4E8) (was sub_82A6BCC0)
BANJO_RENUT_HOOK(sub_82A6BE00, SetRenderStateHook<81>);  // D3DDevice_SetRenderState_HalfPixelOffset  // prototype-nx: render state table 82D3F128 index 81 (setter, entry 82D3F4F4) (was sub_82A6BE00)
BANJO_RENUT_HOOK(sub_82A6BE38, SetRenderStateHook<82>);  // D3DDevice_SetRenderState_PrimitiveResetEnable  // prototype-nx: render state table 82D3F128 index 82 (setter, entry 82D3F500) (was sub_82A6BE38)
BANJO_RENUT_HOOK(sub_82A6BE68, SetRenderStateHook<83>);  // D3DDevice_SetRenderState_PrimitiveResetIndex  // prototype-nx: render state table 82D3F128 index 83 (setter, entry 82D3F50C) (was sub_82A6BE68)
BANJO_RENUT_HOOK(sub_82A6BE90, SetRenderStateHook<84>);  // D3DDevice_SetRenderState_AlphaToMaskEnable  // prototype-nx: render state table 82D3F128 index 84 (setter, entry 82D3F518) (was sub_82A6BE90)
BANJO_RENUT_HOOK(sub_82A6BEC0, SetRenderStateHook<85>);  // D3DDevice_SetRenderState_AlphaToMaskOffsets  // prototype-nx: render state table 82D3F128 index 85 (setter, entry 82D3F524) (was sub_82A6BEC0)
BANJO_RENUT_HOOK(sub_82A6BEE8, SetRenderStateHook<86>);  // D3DDevice_SetRenderState_GuardBand_X  // prototype-nx: render state table 82D3F128 index 86 (setter, entry 82D3F530) (was sub_82A6BEE8)
BANJO_RENUT_HOOK(sub_82A6BF18, SetRenderStateHook<87>);  // D3DDevice_SetRenderState_GuardBand_Y  // prototype-nx: render state table 82D3F128 index 87 (setter, entry 82D3F53C) (was sub_82A6BF18)
BANJO_RENUT_HOOK(sub_82A6BF48, SetRenderStateHook<88>);  // D3DDevice_SetRenderState_DiscardBand_X  // prototype-nx: render state table 82D3F128 index 88 (setter, entry 82D3F548) (was sub_82A6BF48)
BANJO_RENUT_HOOK(sub_82A6BF70, SetRenderStateHook<89>);  // D3DDevice_SetRenderState_DiscardBand_Y  // prototype-nx: render state table 82D3F128 index 89 (setter, entry 82D3F554) (was sub_82A6BF70)
BANJO_RENUT_HOOK(sub_82A6C038, SetRenderStateHook<90>);  // D3DDevice_SetRenderState_HiStencilEnable  // prototype-nx: render state table 82D3F128 index 90 (setter, entry 82D3F560) (was sub_82A6C038)
BANJO_RENUT_HOOK(sub_82A6C068, SetRenderStateHook<91>);  // D3DDevice_SetRenderState_HiStencilWriteEnable  // prototype-nx: render state table 82D3F128 index 91 (setter, entry 82D3F56C) (was sub_82A6C068)
BANJO_RENUT_HOOK(sub_82A6C098, SetRenderStateHook<92>);  // D3DDevice_SetRenderState_HiStencilFunc  // prototype-nx: render state table 82D3F128 index 92 (setter, entry 82D3F578) (was sub_82A6C098)
BANJO_RENUT_HOOK(sub_82A6C0C8, SetRenderStateHook<93>);  // D3DDevice_SetRenderState_HiStencilRef  // prototype-nx: render state table 82D3F128 index 93 (setter, entry 82D3F584) (was sub_82A6C0C8)
BANJO_RENUT_HOOK(sub_82A6C0E8, SetRenderStateHook<94>);  // D3DDevice_SetRenderState_PresentInterval  // prototype-nx: render state table 82D3F128 index 94 (setter, entry 82D3F590) (was sub_82A6C0E8)
BANJO_RENUT_HOOK(sub_82A6C0F8, SetRenderStateHook<95>);  // D3DDevice_SetRenderState_PresentImmediateThreshold  // prototype-nx: render state table 82D3F128 index 95 (setter, entry 82D3F59C) (was sub_82A6C0F8)
BANJO_RENUT_HOOK(sub_82A6BFA0, SetRenderStateHook<96>);  // D3DDevice_SetRenderState_HiZEnable  // prototype-nx: render state table 82D3F128 index 96 (setter, entry 82D3F5A8) (was sub_82A6BFA0)
BANJO_RENUT_HOOK(sub_82A6BFD0, SetRenderStateHook<97>);  // D3DDevice_SetRenderState_HiZWriteEnable  // prototype-nx: render state table 82D3F128 index 97 (setter, entry 82D3F5B4) (was sub_82A6BFD0)
BANJO_RENUT_HOOK(sub_82A6AEC8, SetRenderStateHook<98>);  // D3DDevice_SetRenderState_LastPixel  // prototype-nx: render state table 82D3F128 index 98 (setter, entry 82D3F5C0) (was sub_82A6AEC8)
BANJO_RENUT_HOOK(sub_82A6AF00, SetRenderStateHook<99>);  // D3DDevice_SetRenderState_LineWidth  // prototype-nx: render state table 82D3F128 index 99 (setter, entry 82D3F5CC) (was sub_82A6AF00)
BANJO_RENUT_HOOK(sub_82A6AF70, SetRenderStateHook<100>);  // D3DDevice_SetRenderState_Buffer2Frames  // prototype-nx: render state table 82D3F128 index 100 (setter, entry 82D3F5D8) (was sub_82A6AF70)

// Sampler states, by their index in N&B's table (off_82E50BD0).
BANJO_RENUT_HOOK(sub_82A6C890, SetSamplerStateHook<0>);  // D3DDevice_SetSamplerState_AddressU  // prototype-nx: sampler state table 82D3F5E8 index 0 (setter, entry 82D3F5E8) (was sub_82A6C890)
BANJO_RENUT_HOOK(sub_82A6C8E0, SetSamplerStateHook<1>);  // D3DDevice_SetSamplerState_AddressV  // prototype-nx: sampler state table 82D3F5E8 index 1 (setter, entry 82D3F5F4) (was sub_82A6C8E0)
BANJO_RENUT_HOOK(sub_82A6C930, SetSamplerStateHook<2>);  // D3DDevice_SetSamplerState_AddressW  // prototype-nx: sampler state table 82D3F5E8 index 2 (setter, entry 82D3F600) (was sub_82A6C930)
BANJO_RENUT_HOOK(sub_82A6C820, SetSamplerStateHook<3>);  // D3DDevice_SetSamplerState_BorderColor  // prototype-nx: sampler state table 82D3F5E8 index 3 (setter, entry 82D3F60C) (was sub_82A6C820)
BANJO_RENUT_HOOK(sub_82A6C2C0, SetSamplerStateHook<4>);  // D3DDevice_SetSamplerState_MagFilter  // prototype-nx: sampler state table 82D3F5E8 index 4 (setter, entry 82D3F618) (was sub_82A6C2C0)
BANJO_RENUT_HOOK(sub_82A6C118, SetSamplerStateHook<5>);  // D3DDevice_SetSamplerState_MinFilter  // prototype-nx: sampler state table 82D3F5E8 index 5 (setter, entry 82D3F624) (was sub_82A6C118)
BANJO_RENUT_HOOK(sub_82A6C460, SetSamplerStateHook<6>);  // D3DDevice_SetSamplerState_MipFilter  // prototype-nx: sampler state table 82D3F5E8 index 6 (setter, entry 82D3F630) (was sub_82A6C460)
BANJO_RENUT_HOOK(sub_82A6C680, SetSamplerStateHook<7>);  // D3DDevice_SetSamplerState_MipMapLodBias  // prototype-nx: sampler state table 82D3F5E8 index 7 (setter, entry 82D3F63C) (was sub_82A6C680)
BANJO_RENUT_HOOK(sub_82A6C720, SetSamplerStateHook<8>);  // D3DDevice_SetSamplerState_MaxMipLevel  // prototype-nx: sampler state table 82D3F5E8 index 8 (setter, entry 82D3F648) (was sub_82A6C720)
BANJO_RENUT_HOOK(sub_82A6C560, SetSamplerStateHook<9>);  // D3DDevice_SetSamplerState_MaxAnisotropy  // prototype-nx: sampler state table 82D3F5E8 index 9 (setter, entry 82D3F654) (was sub_82A6C560)
BANJO_RENUT_HOOK(sub_82A6C3C0, SetSamplerStateHook<10>);  // D3DDevice_SetSamplerState_MagFilterZ  // prototype-nx: sampler state table 82D3F5E8 index 10 (setter, entry 82D3F660) (was sub_82A6C3C0)
BANJO_RENUT_HOOK(sub_82A6C218, SetSamplerStateHook<11>);  // D3DDevice_SetSamplerState_MinFilterZ  // prototype-nx: sampler state table 82D3F5E8 index 11 (setter, entry 82D3F66C) (was sub_82A6C218)
BANJO_RENUT_HOOK(sub_82A6C4B8, SetSamplerStateHook<12>);  // D3DDevice_SetSamplerState_SeparateZFilterEnable  // prototype-nx: sampler state table 82D3F5E8 index 12 (setter, entry 82D3F678) (was sub_82A6C4B8)
BANJO_RENUT_HOOK(sub_82A6C7A0, SetSamplerStateHook<13>);  // D3DDevice_SetSamplerState_MinMipLevel  // prototype-nx: sampler state table 82D3F5E8 index 13 (setter, entry 82D3F684) (was sub_82A6C7A0)
BANJO_RENUT_HOOK(sub_82A6C980, SetSamplerStateHook<14>);  // D3DDevice_SetSamplerState_TrilinearThreshold  // prototype-nx: sampler state table 82D3F5E8 index 14 (setter, entry 82D3F690) (was sub_82A6C980)
BANJO_RENUT_HOOK(sub_82A6C5D8, SetSamplerStateHook<15>);  // D3DDevice_SetSamplerState_AnisotropyBias  // prototype-nx: sampler state table 82D3F5E8 index 15 (setter, entry 82D3F69C) (was sub_82A6C5D8)
BANJO_RENUT_HOOK(sub_82A6C9D8, SetSamplerStateHook<16>);  // D3DDevice_SetSamplerState_HGradientExpBias  // prototype-nx: sampler state table 82D3F5E8 index 16 (setter, entry 82D3F6A8) (was sub_82A6C9D8)
BANJO_RENUT_HOOK(sub_82A6CA30, SetSamplerStateHook<17>);  // D3DDevice_SetSamplerState_VGradientExpBias  // prototype-nx: sampler state table 82D3F5E8 index 17 (setter, entry 82D3F6B4) (was sub_82A6CA30)
BANJO_RENUT_HOOK(sub_82A6CA88, SetSamplerStateHook<18>);  // D3DDevice_SetSamplerState_WhiteBorderColorW  // prototype-nx: sampler state table 82D3F5E8 index 18 (setter, entry 82D3F6C0) (was sub_82A6CA88)
BANJO_RENUT_HOOK(sub_82A6CAE0, SetSamplerStateHook<19>);  // D3DDevice_SetSamplerState_PointBorderEnable  // prototype-nx: sampler state table 82D3F5E8 index 19 (setter, entry 82D3F6CC) (was sub_82A6CAE0)

BANJO_RENUT_HOOK(sub_82A728A0, D3DDevice_SetTexture_hook);  // D3DDevice_SetTexture  // prototype-nx: writes the texture array (addi r11,r4,3138 = 0x3108/4 + sampler); 95 insns (refs 95/94); uses r3 r4 r5 (the tool's "r6" is a false read: no r6 in its text) (was sub_82A728A0)
BANJO_RENUT_UNHOOKED_HOOK(sub_824A3D40, D3DDevice_SetTexture_hook);  // D3DDevice_SetTexture_Inline  // prototype-nx: not placed at XDK 2.0.7978 yet (Katamari's sub_824A3D40)
BANJO_RENUT_HOOK(sub_82A6CC88, D3DDevice_SetStreamSource_hook);  // D3DDevice_SetStreamSource  // prototype-nx: stores the stride byte (0x30F8 + stream); 72 insns (refs 71); uses r3 r4 r5 r6 r7 (the tool's "r8" is a false read: no r8 in its text) (was sub_82A6CC88)
BANJO_RENUT_HOOK(sub_82A6CDA8, D3DDevice_SetIndices_hook);  // D3DDevice_SetIndices  // prototype-nx: the only writer of the index buffer 0x309C; 36 insns (refs 36); reads r3 r4 (was sub_82A6CDA8)
BANJO_RENUT_HOOK(sub_82A73868, D3DDevice_SetVertexDeclaration_hook);  // D3DDevice_SetVertexDeclaration  // prototype-nx: writes 0x2E30; 5 insns (refs 5); reads r3 r4 (was sub_82A73868)
BANJO_RENUT_HOOK(sub_82A6D3C0, D3DDevice_SetViewport_hook);  // D3DDevice_SetViewport  // prototype-nx: reads the D3DVIEWPORT9 at r4 (X Y W H words, MinZ MaxZ at +16/+20) and calls D3D_SetViewport; 32 insns (refs 31) (was sub_82A6D3C0)
BANJO_RENUT_HOOK(sub_82A6D158, D3D_SetViewport_hook);  // D3D_SetViewport  // prototype-nx: the only writer of the viewport block 0x3170-0x3188 (7 words); 150 insns (refs 153); called by SetViewport (was sub_82A6D158)
BANJO_RENUT_HOOK(sub_82A6CB40, D3DDevice_SetScissorRect_hook);  // D3DDevice_SetScissorRect  // prototype-nx: probable: writes the same 0x318C-0x3198 block; 62 insns (refs 63); reads r3 r4; called by Present and D3D_SetViewport (was sub_82A6CB40)
BANJO_RENUT_HOOK(sub_82A6D460, D3D_SetSurfaceInfoPrototype_hook);  // D3D::SetSurfaceInfo (2026-12-07: was hooked as SetSurfaceClip, empty)  // prototype-nx: writes 0x318C-0x3198; called exactly by SetRenderTarget, SetDepthStencilSurface and 82A6DB18; 36 insns (was sub_82A6D460)
BANJO_RENUT_HOOK(sub_82A6D4F0, D3DDevice_SetRenderTarget_hook);  // D3DDevice_SetRenderTarget  // prototype-nx: called by UnsetAll in a loop (r4 index, r5 = 0) and by Present; 211 insns (refs 217); reads r3 r4 r5 (was sub_82A6D4F0)
BANJO_RENUT_HOOK(sub_82A6D840, D3DDevice_SetDepthStencilSurface_hook);  // D3DDevice_SetDepthStencilSurface  // prototype-nx: writes 0x30B0; 182 insns (refs 182); reads r3 r4 (was sub_82A6D840)
BANJO_RENUT_UNHOOKED_HOOK(sub_824DE7D0, D3D_SetSurfaceInfo_hook);  // D3D_SetSurfaceInfo  // prototype-nx: not placed at XDK 2.0.7978 yet (Katamari's sub_824DE7D0)
BANJO_RENUT_UNHOOKED_HOOK(sub_824EFA58, D3DDevice_SetPredication_hook);  // D3DDevice_SetPredication  // prototype-nx: not placed at XDK 2.0.7978 yet (Katamari's sub_824EFA58)
BANJO_RENUT_UNHOOKED_HOOK_SHARED(sub_826411C0, D3DDevice_SetCommandBufferPredication_hook);  // D3DDevice_SetCommandBufferPredication  // katamari-nx: not hooked (D3DDevice_SetCommandBufferPredication: see SetPredication)
BANJO_RENUT_HOOK(sub_82A73A70, D3DDevice_SetShaderGPRAllocation_hook);  // D3DDevice_SetShaderGPRAllocation  // prototype-nx: 58 instr (58): writes 10920 (64 / 64 when both are 0) and emits 0xC0013F00 (was sub_824D4CD8)
BANJO_RENUT_UNHOOKED_HOOK(sub_824D3FE0, D3D_CleanupGprAllocationSetup_hook);  // D3D_CleanupGprAllocationSetup  // prototype-nx: not placed at XDK 2.0.7978 yet (Katamari's sub_824D3FE0)
BANJO_RENUT_UNHOOKED_HOOK(sub_824E67C8, D3DDevice_SetScreenExtentQueryMode_hook);  // D3DDevice_SetScreenExtentQueryMode  // prototype-nx: not placed at XDK 2.0.7978 yet (Katamari's sub_824E67C8)
BANJO_RENUT_HOOK(sub_82A693D8, D3DDevice_UnsetAll_hook);  // D3DDevice_UnsetAll  // prototype-nx: 68 insns (refs 68/68); calls SetStreamSource, SetIndices, SetDepthStencilSurface, SetTexture, SetPixelShader, SetVertexShader and 82A6D4F0 with null: cross-checks those six (was sub_82A693D8)
BANJO_RENUT_UNHOOKED_HOOK(sub_824DE3C0, D3D_ResetAllState_hook);  // D3D_ResetAllState  // prototype-nx: not placed at XDK 2.0.7978 yet (Katamari's sub_824DE3C0)
BANJO_RENUT_UNHOOKED_HOOK_SHARED(sub_82634B90, D3D_InvalidateConstants_hook);  // D3D_InvalidateConstants  // katamari-nx: not hooked (D3D_InvalidateConstants: ambiguous (0.65 / 0.61))
BANJO_RENUT_HOOK(sub_82A7AE58, D3DDevice_BlockUntilIdle_hook);  // D3DDevice_BlockUntilIdle  // prototype-nx: probable: 30 instr (29): KickOff then BlockOnFence(device, the current fence 10908); called by the game (82A19C78) and the device release (was sub_82A7AE58)
// Through a thunk (j_D3DDevice_SetRenderTarget 0x82636EC8).
BANJO_RENUT_UNHOOKED_HOOK(sub_82636EC8, D3DDevice_SetRenderTarget_hook);  // D3DDevice_SetRenderTarget_Thunk  // katamari-nx: not hooked (signature too weak or ambiguous (sub_8257F318 1.00, next 1.00))
BANJO_RENUT_HOOK(sub_82A6CE38, D3DDevice_GetRenderTarget_hook);  // D3DDevice_GetRenderTarget  // prototype-nx: loads device[(3112 + index) * 4] (RenderTargets 0x30A0) and AddRefs it (was sub_82636ED0)
BANJO_RENUT_HOOK(sub_82A6CE80, D3DDevice_GetDepthStencilSurface_hook);  // D3DDevice_GetDepthStencilSurface  // prototype-nx: loads 12464 (DepthStencil 0x30B0) and AddRefs it (was sub_82636F10)
BANJO_RENUT_UNHOOKED_HOOK(sub_82636E40, D3DDevice_GetStreamSource_hook);  // D3DDevice_GetStreamSource  // katamari-nx: not hooked (signature too weak or ambiguous (sub_824DE100 0.56, next 0.42))
BANJO_RENUT_HOOK(sub_82A6CC38, D3DDevice_GetViewport_hook);  // D3DDevice_GetViewport  // prototype-nx: reads the viewport 12656-12676 (0x3170), the first four to integers, stores 6 words to r4 (was sub_82244B18)
BANJO_RENUT_UNHOOKED_HOOK(sub_826370E8, D3DDevice_SetClipPlane_hook);  // D3DDevice_SetClipPlane  // katamari-nx: not hooked (signature too weak or ambiguous (sub_824D5048 0.34, next 0.33))
BANJO_RENUT_UNHOOKED_HOOK(sub_82637138, D3DDevice_SetVertexFetchConstant_hook);  // D3DDevice_SetVertexFetchConstant  // katamari-nx: not hooked (signature too weak or ambiguous (sub_824DE100 0.38, next 0.29))
BANJO_RENUT_UNHOOKED_HOOK(sub_824D4470, D3DDevice_SetVertexShaderConstantB_hook);  // D3DDevice_SetVertexShaderConstantB  // prototype-nx: not placed at XDK 2.0.7978 yet (Katamari's sub_824D4470)
BANJO_RENUT_UNHOOKED_HOOK(sub_824D44D0, D3DDevice_SetPixelShaderConstantB_hook);  // D3DDevice_SetPixelShaderConstantB  // prototype-nx: not placed at XDK 2.0.7978 yet (Katamari's sub_824D44D0)
BANJO_RENUT_UNHOOKED_HOOK(sub_826374B0, D3DDevice_SetVertexShaderConstantI_hook);  // D3DDevice_SetVertexShaderConstantI  // katamari-nx: not hooked (signature too weak or ambiguous (sub_824D4588 0.33, next 0.33))
BANJO_RENUT_UNHOOKED_HOOK(sub_82637500, D3DDevice_SetPixelShaderConstantI_hook);  // D3DDevice_SetPixelShaderConstantI  // katamari-nx: not hooked (signature too weak or ambiguous (sub_824D4588 0.33, next 0.33))
BANJO_RENUT_UNHOOKED_HOOK(sub_8263ED90, D3DDevice_EndIndexedVertices_hook);  // D3DDevice_EndIndexedVertices  // katamari-nx: not hooked (signature too weak or ambiguous (sub_8255A1E8 0.63, next 0.31))

// Render state getters, by their index in N&B's table (off_82E506F0, field 0).
BANJO_RENUT_HOOK(sub_82A6AFD8, GetRenderStateHook<10>);  // D3DDevice_GetRenderState_ZEnable  // prototype-nx: render state table 82D3F128 index 10 (getter, entry 82D3F1A0) (was sub_82A6AFD8)
BANJO_RENUT_HOOK(sub_82A6B038, GetRenderStateHook<11>);  // D3DDevice_GetRenderState_ZFunc  // prototype-nx: render state table 82D3F128 index 11 (getter, entry 82D3F1AC) (was sub_82A6B038)
BANJO_RENUT_HOOK(sub_82A6B000, GetRenderStateHook<12>);  // D3DDevice_GetRenderState_ZWriteEnable  // prototype-nx: render state table 82D3F128 index 12 (getter, entry 82D3F1B8) (was sub_82A6B000)
BANJO_RENUT_HOOK(sub_82A6A8C8, GetRenderStateHook<13>);  // D3DDevice_GetRenderState_FillMode  // prototype-nx: render state table 82D3F128 index 13 (getter, entry 82D3F1C4) (was sub_82A6A8C8)
BANJO_RENUT_HOOK(sub_82A6A898, GetRenderStateHook<14>);  // D3DDevice_GetRenderState_CullMode  // prototype-nx: render state table 82D3F128 index 14 (getter, entry 82D3F1D0) (was sub_82A6A898)
BANJO_RENUT_HOOK(sub_82A6A990, GetRenderStateHook<15>);  // D3DDevice_GetRenderState_AlphaBlendEnable  // prototype-nx: render state table 82D3F128 index 15 (getter, entry 82D3F1DC) (was sub_82A6A990)
BANJO_RENUT_HOOK(sub_82A6AD28, GetRenderStateHook<16>);  // D3DDevice_GetRenderState_SeparateAlphaBlendEnable  // prototype-nx: render state table 82D3F128 index 16 (getter, entry 82D3F1E8) (was sub_82A6AD28)
BANJO_RENUT_HOOK(sub_82A6AE58, GetRenderStateHook<17>);  // D3DDevice_GetRenderState_BlendFactor  // prototype-nx: render state table 82D3F128 index 17 (getter, entry 82D3F1F4) (was sub_82A6AE58)
BANJO_RENUT_HOOK(sub_82A6AAB0, GetRenderStateHook<18>);  // D3DDevice_GetRenderState_SrcBlend  // prototype-nx: render state table 82D3F128 index 18 (getter, entry 82D3F200) (was sub_82A6AAB0)
BANJO_RENUT_HOOK(sub_82A6AB40, GetRenderStateHook<19>);  // D3DDevice_GetRenderState_DestBlend  // prototype-nx: render state table 82D3F128 index 19 (getter, entry 82D3F20C) (was sub_82A6AB40)
BANJO_RENUT_HOOK(sub_82A6AA20, GetRenderStateHook<20>);  // D3DDevice_GetRenderState_BlendOp  // prototype-nx: render state table 82D3F128 index 20 (getter, entry 82D3F218) (was sub_82A6AA20)
BANJO_RENUT_HOOK(sub_82A6AC20, GetRenderStateHook<21>);  // D3DDevice_GetRenderState_SrcBlendAlpha  // prototype-nx: render state table 82D3F128 index 21 (getter, entry 82D3F224) (was sub_82A6AC20)
BANJO_RENUT_HOOK(sub_82A6AC90, GetRenderStateHook<22>);  // D3DDevice_GetRenderState_DestBlendAlpha  // prototype-nx: render state table 82D3F128 index 22 (getter, entry 82D3F230) (was sub_82A6AC90)
BANJO_RENUT_HOOK(sub_82A6ABB0, GetRenderStateHook<23>);  // D3DDevice_GetRenderState_BlendOpAlpha  // prototype-nx: render state table 82D3F128 index 23 (getter, entry 82D3F23C) (was sub_82A6ABB0)
BANJO_RENUT_HOOK(sub_82A6A900, GetRenderStateHook<24>);  // D3DDevice_GetRenderState_AlphaTestEnable  // prototype-nx: render state table 82D3F128 index 24 (getter, entry 82D3F248) (was sub_82A6A900)
BANJO_RENUT_HOOK(sub_82A6AD70, GetRenderStateHook<25>);  // D3DDevice_GetRenderState_AlphaRef  // prototype-nx: render state table 82D3F128 index 25 (getter, entry 82D3F254) (was sub_82A6AD70)
BANJO_RENUT_HOOK(sub_82A6ADB8, GetRenderStateHook<26>);  // D3DDevice_GetRenderState_AlphaFunc  // prototype-nx: render state table 82D3F128 index 26 (getter, entry 82D3F260) (was sub_82A6ADB8)
BANJO_RENUT_HOOK(sub_82A6B080, GetRenderStateHook<27>);  // D3DDevice_GetRenderState_StencilEnable  // prototype-nx: render state table 82D3F128 index 27 (getter, entry 82D3F26C) (was sub_82A6B080)
BANJO_RENUT_HOOK(sub_82A6B0B0, GetRenderStateHook<28>);  // D3DDevice_GetRenderState_TwoSidedStencilMode  // prototype-nx: render state table 82D3F128 index 28 (getter, entry 82D3F278) (was sub_82A6B0B0)
BANJO_RENUT_HOOK(sub_82A6B118, GetRenderStateHook<29>);  // D3DDevice_GetRenderState_StencilFail  // prototype-nx: render state table 82D3F128 index 29 (getter, entry 82D3F284) (was sub_82A6B118)
BANJO_RENUT_HOOK(sub_82A6B150, GetRenderStateHook<30>);  // D3DDevice_GetRenderState_StencilZFail  // prototype-nx: render state table 82D3F128 index 30 (getter, entry 82D3F290) (was sub_82A6B150)
BANJO_RENUT_HOOK(sub_82A6B180, GetRenderStateHook<31>);  // D3DDevice_GetRenderState_StencilPass  // prototype-nx: render state table 82D3F128 index 31 (getter, entry 82D3F29C) (was sub_82A6B180)
BANJO_RENUT_HOOK(sub_82A6B0E0, GetRenderStateHook<32>);  // D3DDevice_GetRenderState_StencilFunc  // prototype-nx: render state table 82D3F128 index 32 (getter, entry 82D3F2A8) (was sub_82A6B0E0)
BANJO_RENUT_HOOK(sub_82A6B278, GetRenderStateHook<33>);  // D3DDevice_GetRenderState_StencilRef  // prototype-nx: render state table 82D3F128 index 33 (getter, entry 82D3F2B4) (was sub_82A6B278)
BANJO_RENUT_HOOK(sub_82A6B298, GetRenderStateHook<34>);  // D3DDevice_GetRenderState_StencilMask  // prototype-nx: render state table 82D3F128 index 34 (getter, entry 82D3F2C0) (was sub_82A6B298)
BANJO_RENUT_HOOK(sub_82A6B2B8, GetRenderStateHook<35>);  // D3DDevice_GetRenderState_StencilWriteMask  // prototype-nx: render state table 82D3F128 index 35 (getter, entry 82D3F2CC) (was sub_82A6B2B8)
BANJO_RENUT_HOOK(sub_82A6B1E8, GetRenderStateHook<36>);  // D3DDevice_GetRenderState_CCWStencilFail  // prototype-nx: render state table 82D3F128 index 36 (getter, entry 82D3F2D8) (was sub_82A6B1E8)
BANJO_RENUT_HOOK(sub_82A6B220, GetRenderStateHook<37>);  // D3DDevice_GetRenderState_CCWStencilZFail  // prototype-nx: render state table 82D3F128 index 37 (getter, entry 82D3F2E4) (was sub_82A6B220)
BANJO_RENUT_HOOK(sub_82A6B250, GetRenderStateHook<38>);  // D3DDevice_GetRenderState_CCWStencilPass  // prototype-nx: render state table 82D3F128 index 38 (getter, entry 82D3F2F0) (was sub_82A6B250)
BANJO_RENUT_HOOK(sub_82A6B1B0, GetRenderStateHook<39>);  // D3DDevice_GetRenderState_CCWStencilFunc  // prototype-nx: render state table 82D3F128 index 39 (getter, entry 82D3F2FC) (was sub_82A6B1B0)
BANJO_RENUT_HOOK(sub_82A6B2D8, GetRenderStateHook<40>);  // D3DDevice_GetRenderState_CCWStencilRef  // prototype-nx: render state table 82D3F128 index 40 (getter, entry 82D3F308) (was sub_82A6B2D8)
BANJO_RENUT_HOOK(sub_82A6B2F8, GetRenderStateHook<41>);  // D3DDevice_GetRenderState_CCWStencilMask  // prototype-nx: render state table 82D3F128 index 41 (getter, entry 82D3F314) (was sub_82A6B2F8)
BANJO_RENUT_HOOK(sub_82A6B318, GetRenderStateHook<42>);  // D3DDevice_GetRenderState_CCWStencilWriteMask  // prototype-nx: render state table 82D3F128 index 42 (getter, entry 82D3F320) (was sub_82A6B318)
BANJO_RENUT_HOOK(sub_82A6B368, GetRenderStateHook<43>);  // D3DDevice_GetRenderState_ClipPlaneEnable  // prototype-nx: render state table 82D3F128 index 43 (getter, entry 82D3F32C) (was sub_82A6B368)
BANJO_RENUT_HOOK(sub_82A6B698, GetRenderStateHook<44>);  // D3DDevice_GetRenderState_PointSize  // prototype-nx: render state table 82D3F128 index 44 (getter, entry 82D3F338) (was sub_82A6B698)
BANJO_RENUT_HOOK(sub_82A6B6E8, GetRenderStateHook<45>);  // D3DDevice_GetRenderState_PointSizeMin  // prototype-nx: render state table 82D3F128 index 45 (getter, entry 82D3F344) (was sub_82A6B6E8)
BANJO_RENUT_HOOK(sub_82A6B648, GetRenderStateHook<46>);  // D3DDevice_GetRenderState_PointSpriteEnable  // prototype-nx: render state table 82D3F128 index 46 (getter, entry 82D3F350) (was sub_82A6B648)
BANJO_RENUT_HOOK(sub_82A6B738, GetRenderStateHook<47>);  // D3DDevice_GetRenderState_PointSizeMax  // prototype-nx: render state table 82D3F128 index 47 (getter, entry 82D3F35C) (was sub_82A6B738)
BANJO_RENUT_HOOK(sub_82A6B510, GetRenderStateHook<48>);  // D3DDevice_GetRenderState_MultiSampleAntiAlias  // prototype-nx: render state table 82D3F128 index 48 (getter, entry 82D3F368) (was sub_82A6B510)
BANJO_RENUT_HOOK(sub_82A6B538, GetRenderStateHook<49>);  // D3DDevice_GetRenderState_MultiSampleMask  // prototype-nx: render state table 82D3F128 index 49 (getter, entry 82D3F374) (was sub_82A6B538)
BANJO_RENUT_HOOK(sub_82A6B378, GetRenderStateHook<50>);  // D3DDevice_GetRenderState_ScissorTestEnable  // prototype-nx: render state table 82D3F128 index 50 (getter, entry 82D3F380) (was sub_82A6B378)
BANJO_RENUT_HOOK(sub_82A6B428, GetRenderStateHook<51>);  // D3DDevice_GetRenderState_SlopeScaleDepthBias  // prototype-nx: render state table 82D3F128 index 51 (getter, entry 82D3F38C) (was sub_82A6B428)
BANJO_RENUT_HOOK(sub_82A6B4E0, GetRenderStateHook<52>);  // D3DDevice_GetRenderState_DepthBias  // prototype-nx: render state table 82D3F128 index 52 (getter, entry 82D3F398) (was sub_82A6B4E0)
BANJO_RENUT_HOOK(sub_82A6B578, GetRenderStateHook<53>);  // D3DDevice_GetRenderState_ColorWriteEnable  // prototype-nx: render state table 82D3F128 index 53 (getter, entry 82D3F3A4) (was sub_82A6B578)
BANJO_RENUT_HOOK(sub_82A6B5B8, GetRenderStateHook<54>);  // D3DDevice_GetRenderState_ColorWriteEnable1  // prototype-nx: render state table 82D3F128 index 54 (getter, entry 82D3F3B0) (was sub_82A6B5B8)
BANJO_RENUT_HOOK(sub_82A6B5F8, GetRenderStateHook<55>);  // D3DDevice_GetRenderState_ColorWriteEnable2  // prototype-nx: render state table 82D3F128 index 55 (getter, entry 82D3F3BC) (was sub_82A6B5F8)
BANJO_RENUT_HOOK(sub_82A6B638, GetRenderStateHook<56>);  // D3DDevice_GetRenderState_ColorWriteEnable3  // prototype-nx: render state table 82D3F128 index 56 (getter, entry 82D3F3C8) (was sub_82A6B638)
BANJO_RENUT_HOOK(sub_82A6BDF0, GetRenderStateHook<57>);  // D3DDevice_GetRenderState_TessellationMode  // prototype-nx: render state table 82D3F128 index 57 (getter, entry 82D3F3D4) (was sub_82A6BDF0)
BANJO_RENUT_HOOK(sub_82A6BD80, GetRenderStateHook<58>);  // D3DDevice_GetRenderState_MinTessellationLevel  // prototype-nx: render state table 82D3F128 index 58 (getter, entry 82D3F3E0) (was sub_82A6BD80)
BANJO_RENUT_HOOK(sub_82A6BDB8, GetRenderStateHook<59>);  // D3DDevice_GetRenderState_MaxTessellationLevel  // prototype-nx: render state table 82D3F128 index 59 (getter, entry 82D3F3EC) (was sub_82A6BDB8)
BANJO_RENUT_HOOK(sub_82A6B9A8, GetRenderStateHook<60>);  // D3DDevice_GetRenderState_Wrap0  // prototype-nx: render state table 82D3F128 index 60 (getter, entry 82D3F3F8) (was sub_82A6B9A8)
BANJO_RENUT_HOOK(sub_82A6B9B8, GetRenderStateHook<61>);  // D3DDevice_GetRenderState_Wrap1  // prototype-nx: render state table 82D3F128 index 61 (getter, entry 82D3F404) (was sub_82A6B9B8)
BANJO_RENUT_HOOK(sub_82A6B9C8, GetRenderStateHook<62>);  // D3DDevice_GetRenderState_Wrap2  // prototype-nx: render state table 82D3F128 index 62 (getter, entry 82D3F410) (was sub_82A6B9C8)
BANJO_RENUT_HOOK(sub_82A6B9D8, GetRenderStateHook<63>);  // D3DDevice_GetRenderState_Wrap3  // prototype-nx: render state table 82D3F128 index 63 (getter, entry 82D3F41C) (was sub_82A6B9D8)
BANJO_RENUT_HOOK(sub_82A6B9E8, GetRenderStateHook<64>);  // D3DDevice_GetRenderState_Wrap4  // prototype-nx: render state table 82D3F128 index 64 (getter, entry 82D3F428) (was sub_82A6B9E8)
BANJO_RENUT_HOOK(sub_82A6B9F8, GetRenderStateHook<65>);  // D3DDevice_GetRenderState_Wrap5  // prototype-nx: render state table 82D3F128 index 65 (getter, entry 82D3F434) (was sub_82A6B9F8)
BANJO_RENUT_HOOK(sub_82A6BA08, GetRenderStateHook<66>);  // D3DDevice_GetRenderState_Wrap6  // prototype-nx: render state table 82D3F128 index 66 (getter, entry 82D3F440) (was sub_82A6BA08)
BANJO_RENUT_HOOK(sub_82A6BA18, GetRenderStateHook<67>);  // D3DDevice_GetRenderState_Wrap7  // prototype-nx: render state table 82D3F128 index 67 (getter, entry 82D3F44C) (was sub_82A6BA18)
BANJO_RENUT_HOOK(sub_82A6BA28, GetRenderStateHook<68>);  // D3DDevice_GetRenderState_Wrap8  // prototype-nx: render state table 82D3F128 index 68 (getter, entry 82D3F458) (was sub_82A6BA28)
BANJO_RENUT_HOOK(sub_82A6BA38, GetRenderStateHook<69>);  // D3DDevice_GetRenderState_Wrap9  // prototype-nx: render state table 82D3F128 index 69 (getter, entry 82D3F464) (was sub_82A6BA38)
BANJO_RENUT_HOOK(sub_82A6BA48, GetRenderStateHook<70>);  // D3DDevice_GetRenderState_Wrap10  // prototype-nx: render state table 82D3F128 index 70 (getter, entry 82D3F470) (was sub_82A6BA48)
BANJO_RENUT_HOOK(sub_82A6BA58, GetRenderStateHook<71>);  // D3DDevice_GetRenderState_Wrap11  // prototype-nx: render state table 82D3F128 index 71 (getter, entry 82D3F47C) (was sub_82A6BA58)
BANJO_RENUT_HOOK(sub_82A6BA68, GetRenderStateHook<72>);  // D3DDevice_GetRenderState_Wrap12  // prototype-nx: render state table 82D3F128 index 72 (getter, entry 82D3F488) (was sub_82A6BA68)
BANJO_RENUT_HOOK(sub_82A6BA78, GetRenderStateHook<73>);  // D3DDevice_GetRenderState_Wrap13  // prototype-nx: render state table 82D3F128 index 73 (getter, entry 82D3F494) (was sub_82A6BA78)
BANJO_RENUT_HOOK(sub_82A6BA88, GetRenderStateHook<74>);  // D3DDevice_GetRenderState_Wrap14  // prototype-nx: render state table 82D3F128 index 74 (getter, entry 82D3F4A0) (was sub_82A6BA88)
BANJO_RENUT_HOOK(sub_82A6BA98, GetRenderStateHook<75>);  // D3DDevice_GetRenderState_Wrap15  // prototype-nx: render state table 82D3F128 index 75 (getter, entry 82D3F4AC) (was sub_82A6BA98)
BANJO_RENUT_HOOK(sub_82A6BAE8, GetRenderStateHook<76>);  // D3DDevice_GetRenderState_ViewportEnable  // prototype-nx: render state table 82D3F128 index 76 (getter, entry 82D3F4B8) (was sub_82A6BAE8)
BANJO_RENUT_HOOK(sub_82A6BB88, GetRenderStateHook<77>);  // D3DDevice_GetRenderState_HighPrecisionBlendEnable  // prototype-nx: render state table 82D3F128 index 77 (getter, entry 82D3F4C4) (was sub_82A6BB88)
BANJO_RENUT_HOOK(sub_82A6BC20, GetRenderStateHook<78>);  // D3DDevice_GetRenderState_HighPrecisionBlendEnable1  // prototype-nx: render state table 82D3F128 index 78 (getter, entry 82D3F4D0) (was sub_82A6BC20)
BANJO_RENUT_HOOK(sub_82A6BCB8, GetRenderStateHook<79>);  // D3DDevice_GetRenderState_HighPrecisionBlendEnable2  // prototype-nx: render state table 82D3F128 index 79 (getter, entry 82D3F4DC) (was sub_82A6BCB8)
BANJO_RENUT_HOOK(sub_82A6BD50, GetRenderStateHook<80>);  // D3DDevice_GetRenderState_HighPrecisionBlendEnable3  // prototype-nx: render state table 82D3F128 index 80 (getter, entry 82D3F4E8) (was sub_82A6BD50)
BANJO_RENUT_HOOK(sub_82A6BE28, GetRenderStateHook<81>);  // D3DDevice_GetRenderState_HalfPixelOffset  // prototype-nx: render state table 82D3F128 index 81 (getter, entry 82D3F4F4) (was sub_82A6BE28)
BANJO_RENUT_HOOK(sub_82A6BE58, GetRenderStateHook<82>);  // D3DDevice_GetRenderState_PrimitiveResetEnable  // prototype-nx: render state table 82D3F128 index 82 (getter, entry 82D3F500) (was sub_82A6BE58)
BANJO_RENUT_HOOK(sub_82A6BE88, GetRenderStateHook<83>);  // D3DDevice_GetRenderState_PrimitiveResetIndex  // prototype-nx: render state table 82D3F128 index 83 (getter, entry 82D3F50C) (was sub_82A6BE88)
BANJO_RENUT_HOOK(sub_82A6BEB0, GetRenderStateHook<84>);  // D3DDevice_GetRenderState_AlphaToMaskEnable  // prototype-nx: render state table 82D3F128 index 84 (getter, entry 82D3F518) (was sub_82A6BEB0)
BANJO_RENUT_HOOK(sub_82A6BEE0, GetRenderStateHook<85>);  // D3DDevice_GetRenderState_AlphaToMaskOffsets  // prototype-nx: render state table 82D3F128 index 85 (getter, entry 82D3F524) (was sub_82A6BEE0)
BANJO_RENUT_HOOK(sub_82A6BF10, GetRenderStateHook<86>);  // D3DDevice_GetRenderState_GuardBand_X  // prototype-nx: render state table 82D3F128 index 86 (getter, entry 82D3F530) (was sub_82A6BF10)
BANJO_RENUT_HOOK(sub_82A6BF40, GetRenderStateHook<87>);  // D3DDevice_GetRenderState_GuardBand_Y  // prototype-nx: render state table 82D3F128 index 87 (getter, entry 82D3F53C) (was sub_82A6BF40)
BANJO_RENUT_HOOK(sub_82A6BF68, GetRenderStateHook<88>);  // D3DDevice_GetRenderState_DiscardBand_X  // prototype-nx: render state table 82D3F128 index 88 (getter, entry 82D3F548) (was sub_82A6BF68)
BANJO_RENUT_HOOK(sub_82A6BF98, GetRenderStateHook<89>);  // D3DDevice_GetRenderState_DiscardBand_Y  // prototype-nx: render state table 82D3F128 index 89 (getter, entry 82D3F554) (was sub_82A6BF98)
BANJO_RENUT_HOOK(sub_82A6C058, GetRenderStateHook<90>);  // D3DDevice_GetRenderState_HiStencilEnable  // prototype-nx: render state table 82D3F128 index 90 (getter, entry 82D3F560) (was sub_82A6C058)
BANJO_RENUT_HOOK(sub_82A6C088, GetRenderStateHook<91>);  // D3DDevice_GetRenderState_HiStencilWriteEnable  // prototype-nx: render state table 82D3F128 index 91 (getter, entry 82D3F56C) (was sub_82A6C088)
BANJO_RENUT_HOOK(sub_82A6C0B8, GetRenderStateHook<92>);  // D3DDevice_GetRenderState_HiStencilFunc  // prototype-nx: render state table 82D3F128 index 92 (getter, entry 82D3F578) (was sub_82A6C0B8)
BANJO_RENUT_HOOK(sub_82A6C0E0, GetRenderStateHook<93>);  // D3DDevice_GetRenderState_HiStencilRef  // prototype-nx: render state table 82D3F128 index 93 (getter, entry 82D3F584) (was sub_82A6C0E0)
BANJO_RENUT_HOOK(sub_82A6C0F0, GetRenderStateHook<94>);  // D3DDevice_GetRenderState_PresentInterval  // prototype-nx: render state table 82D3F128 index 94 (getter, entry 82D3F590) (was sub_82A6C0F0)
BANJO_RENUT_HOOK(sub_82A6C108, GetRenderStateHook<95>);  // D3DDevice_GetRenderState_PresentImmediateThreshold  // prototype-nx: render state table 82D3F128 index 95 (getter, entry 82D3F59C) (was sub_82A6C108)
BANJO_RENUT_HOOK(sub_82A6BFC0, GetRenderStateHook<96>);  // D3DDevice_GetRenderState_HiZEnable  // prototype-nx: render state table 82D3F128 index 96 (getter, entry 82D3F5A8) (was sub_82A6BFC0)
BANJO_RENUT_HOOK(sub_82A6C028, GetRenderStateHook<97>);  // D3DDevice_GetRenderState_HiZWriteEnable  // prototype-nx: render state table 82D3F128 index 97 (getter, entry 82D3F5B4) (was sub_82A6C028)
BANJO_RENUT_HOOK(sub_82A6AEF0, GetRenderStateHook<98>);  // D3DDevice_GetRenderState_LastPixel  // prototype-nx: render state table 82D3F128 index 98 (getter, entry 82D3F5C0) (was sub_82A6AEF0)
BANJO_RENUT_HOOK(sub_82A6AF40, GetRenderStateHook<99>);  // D3DDevice_GetRenderState_LineWidth  // prototype-nx: render state table 82D3F128 index 99 (getter, entry 82D3F5CC) (was sub_82A6AF40)
BANJO_RENUT_HOOK(sub_82A6AF90, GetRenderStateHook<100>);  // D3DDevice_GetRenderState_Buffer2Frames  // prototype-nx: render state table 82D3F128 index 100 (getter, entry 82D3F5D8) (was sub_82A6AF90)

// Sampler state getters (off_82E50BD0, field 0).
BANJO_RENUT_HOOK(sub_82A6C8C8, GetSamplerStateHook<0>);  // D3DDevice_GetSamplerState_AddressU  // prototype-nx: sampler state table 82D3F5E8 index 0 (getter, entry 82D3F5E8) (was sub_82A6C8C8)
BANJO_RENUT_HOOK(sub_82A6C918, GetSamplerStateHook<1>);  // D3DDevice_GetSamplerState_AddressV  // prototype-nx: sampler state table 82D3F5E8 index 1 (getter, entry 82D3F5F4) (was sub_82A6C918)
BANJO_RENUT_HOOK(sub_82A6C968, GetSamplerStateHook<2>);  // D3DDevice_GetSamplerState_AddressW  // prototype-nx: sampler state table 82D3F5E8 index 2 (getter, entry 82D3F600) (was sub_82A6C968)
BANJO_RENUT_HOOK(sub_82A6C868, GetSamplerStateHook<3>);  // D3DDevice_GetSamplerState_BorderColor  // prototype-nx: sampler state table 82D3F5E8 index 3 (getter, entry 82D3F60C) (was sub_82A6C868)
BANJO_RENUT_HOOK(sub_82A6C388, GetSamplerStateHook<4>);  // D3DDevice_GetSamplerState_MagFilter  // prototype-nx: sampler state table 82D3F5E8 index 4 (getter, entry 82D3F618) (was sub_82A6C388)
BANJO_RENUT_HOOK(sub_82A6C1E0, GetSamplerStateHook<5>);  // D3DDevice_GetSamplerState_MinFilter  // prototype-nx: sampler state table 82D3F5E8 index 5 (getter, entry 82D3F624) (was sub_82A6C1E0)
BANJO_RENUT_HOOK(sub_82A6C4A0, GetSamplerStateHook<6>);  // D3DDevice_GetSamplerState_MipFilter  // prototype-nx: sampler state table 82D3F5E8 index 6 (getter, entry 82D3F630) (was sub_82A6C4A0)
BANJO_RENUT_HOOK(sub_82A6C6E0, GetSamplerStateHook<7>);  // D3DDevice_GetSamplerState_MipMapLodBias  // prototype-nx: sampler state table 82D3F5E8 index 7 (getter, entry 82D3F63C) (was sub_82A6C6E0)
BANJO_RENUT_HOOK(sub_82A6C790, GetSamplerStateHook<8>);  // D3DDevice_GetSamplerState_MaxMipLevel  // prototype-nx: sampler state table 82D3F5E8 index 8 (getter, entry 82D3F648) (was sub_82A6C790)
BANJO_RENUT_HOOK(sub_82A6C5C8, GetSamplerStateHook<9>);  // D3DDevice_GetSamplerState_MaxAnisotropy  // prototype-nx: sampler state table 82D3F5E8 index 9 (getter, entry 82D3F654) (was sub_82A6C5C8)
BANJO_RENUT_HOOK(sub_82A6C450, GetSamplerStateHook<10>);  // D3DDevice_GetSamplerState_MagFilterZ  // prototype-nx: sampler state table 82D3F5E8 index 10 (getter, entry 82D3F660) (was sub_82A6C450)
BANJO_RENUT_HOOK(sub_82A6C2B0, GetSamplerStateHook<11>);  // D3DDevice_GetSamplerState_MinFilterZ  // prototype-nx: sampler state table 82D3F5E8 index 11 (getter, entry 82D3F66C) (was sub_82A6C2B0)
BANJO_RENUT_HOOK(sub_82A6C550, GetSamplerStateHook<12>);  // D3DDevice_GetSamplerState_SeparateZFilterEnable  // prototype-nx: sampler state table 82D3F5E8 index 12 (getter, entry 82D3F678) (was sub_82A6C550)
BANJO_RENUT_HOOK(sub_82A6C810, GetSamplerStateHook<13>);  // D3DDevice_GetSamplerState_MinMipLevel  // prototype-nx: sampler state table 82D3F5E8 index 13 (getter, entry 82D3F684) (was sub_82A6C810)
BANJO_RENUT_HOOK(sub_82A6C9C0, GetSamplerStateHook<14>);  // D3DDevice_GetSamplerState_TrilinearThreshold  // prototype-nx: sampler state table 82D3F5E8 index 14 (getter, entry 82D3F690) (was sub_82A6C9C0)
BANJO_RENUT_HOOK(sub_82A6C638, GetSamplerStateHook<15>);  // D3DDevice_GetSamplerState_AnisotropyBias  // prototype-nx: sampler state table 82D3F5E8 index 15 (getter, entry 82D3F69C) (was sub_82A6C638)
BANJO_RENUT_HOOK(sub_82A6CA18, GetSamplerStateHook<16>);  // D3DDevice_GetSamplerState_HGradientExpBias  // prototype-nx: sampler state table 82D3F5E8 index 16 (getter, entry 82D3F6A8) (was sub_82A6CA18)
BANJO_RENUT_HOOK(sub_82A6CA70, GetSamplerStateHook<17>);  // D3DDevice_GetSamplerState_VGradientExpBias  // prototype-nx: sampler state table 82D3F5E8 index 17 (getter, entry 82D3F6B4) (was sub_82A6CA70)
BANJO_RENUT_HOOK(sub_82A6CAC8, GetSamplerStateHook<18>);  // D3DDevice_GetSamplerState_WhiteBorderColorW  // prototype-nx: sampler state table 82D3F5E8 index 18 (getter, entry 82D3F6C0) (was sub_82A6CAC8)
BANJO_RENUT_HOOK(sub_82A6CB28, GetSamplerStateHook<19>);  // D3DDevice_GetSamplerState_PointBorderEnable  // prototype-nx: sampler state table 82D3F5E8 index 19 (getter, entry 82D3F6CC) (was sub_82A6CB28)
