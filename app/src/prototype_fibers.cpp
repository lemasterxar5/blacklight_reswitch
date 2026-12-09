// prototype-nx (2026-11-28): Prototype's XAPI fibers bound to the SDK's (sdk/src/kernel/crt/threading.cpp, host fibers
// with a guest stack each). The game's job system switches fibers (sub_82236778 -> SwitchToFiber), and the guest's own
// SwitchToFiber, recompiled, only swaps the guest registers: r1 went to the other fiber's stack while the host stayed on
// the same one, so the caller came back with r1 = 0x706B0100 and r30 / r31 = BEBEBEBE, and called 0x00000000 at
// 82240F90 (boot1-13, docs/prototype-notes.md). The SDK's ConvertThreadToFiber / CreateFiber / SwitchToFiber /
// DeleteFiber own every fiber together, so all of them are bound (no [rexcrt] table in this game's codegen config).
//
// XDK 2.0.7978 XAPI, by shape (tools/ppc_dis.py):
//   82A53470 ConvertThreadToFiber: ERROR_ALREADY_FIBER (1280) when KTHREAD+0x164 is set; 2640-byte context; stores +0x164
//   82A53500 ConvertFiberToThread: ERROR_ALREADY_THREAD (1281); frees the context and clears +0x164
//   82A53550 CreateFiber: 2640-byte context, a kernel stack of at least 16 KiB (MmCreateKernelStack)
//   82A53630 DeleteFiber: the current fiber -> ConvertFiberToThread and ExitThread; otherwise frees its stack
//   82A5ECF0 SwitchToFiber: saves r1, r14-r31, f14-f31 and lr into the context at KTHREAD+0x164
//   82A53690 a branch to SwitchToFiber (the import thunk the game calls)
#include <rex/hook.h>
#include <rex/ppc.h>

extern "C" {
void rexcrt_ConvertThreadToFiber(PPCContext& __restrict ctx, uint8_t* base);
void rexcrt_ConvertFiberToThread(PPCContext& __restrict ctx, uint8_t* base);
void rexcrt_CreateFiber(PPCContext& __restrict ctx, uint8_t* base);
void rexcrt_DeleteFiber(PPCContext& __restrict ctx, uint8_t* base);
void rexcrt_SwitchToFiber(PPCContext& __restrict ctx, uint8_t* base);
}

REX_HOOK_RAW(sub_82A53470) { rexcrt_ConvertThreadToFiber(ctx, base); }
REX_HOOK_RAW(sub_82A53500) { rexcrt_ConvertFiberToThread(ctx, base); }
REX_HOOK_RAW(sub_82A53550) { rexcrt_CreateFiber(ctx, base); }
REX_HOOK_RAW(sub_82A53630) { rexcrt_DeleteFiber(ctx, base); }
REX_HOOK_RAW(sub_82A5ECF0) { rexcrt_SwitchToFiber(ctx, base); }
REX_HOOK_RAW(sub_82A53690) { rexcrt_SwitchToFiber(ctx, base); }
