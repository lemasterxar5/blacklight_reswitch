// katamari-nx (2026-10-30): the keys of banjo-nx files this port does not build, because their code is written for
// N&B's addresses (cpu/banjo_reverb_native.cpp, cpu/banjo_xaudio_native.cpp, cpu/banjo_hot_guest.cpp,
// renut_engine/hooks.cpp, renut_engine/frameHooks.cpp). banjo-nx's enhancement table (cpu/banjo_enhancements.cpp) and
// Renut's renderer still read them by name, so they are defined here, off: nothing in this build uses their code.
// Each comes back with its own file once it has been moved to Beautiful Katamari's functions (docs/katamari-notes.md).

#include <rex/cvar.h>
#include <rex/logging.h>
#include <fmt/format.h>

#include <atomic>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <filesystem>
#include <fstream>
#include <iterator>
#include <string>
#include <thread>

#include "profiler/profiler.h"
#include "renut_engine/display_sync.h"
#include "renut_engine/limiter_spin.h"  // port 698

// N&B's XAudio natives (its reverb and sample-rate converter at N&B's addresses).
// Port 698 (Street12-NX v0.91.0): see renut_engine/limiter_spin.h.
REXCVAR_DEFINE_BOOL(renut_limiter_spin_hint, false, "Prototype/Performance",
                    "The frame limiter's last 50 us before a release spin on the CPU's yield hint, not 400 us of kernel yields "
                    "(65,000 syscalls a second at a 30 fps cap). false: as before. Read at start")
    .lifecycle(rex::cvar::Lifecycle::kInitOnly);
REXCVAR_DEFINE_BOOL(banjo_native_reverb, false, "Prototype/Not built", "N&B's native XAudio reverb (not in this port)")
    .lifecycle(rex::cvar::Lifecycle::kInitOnly);
REXCVAR_DEFINE_BOOL(banjo_native_reverb_verify, false, "Prototype/Not built", "Verify mode of the above (not in this port)")
    .lifecycle(rex::cvar::Lifecycle::kInitOnly);
REXCVAR_DEFINE_BOOL(banjo_native_xaudio_src, false, "Prototype/Not built", "N&B's native XAudio SRC (not in this port)")
    .lifecycle(rex::cvar::Lifecycle::kInitOnly);
REXCVAR_DEFINE_BOOL(banjo_native_xaudio_src_verify, false, "Prototype/Not built", "Verify mode of the above (not in this port)")
    .lifecycle(rex::cvar::Lifecycle::kInitOnly);

// The hand-written natives' keys and banjo_hot_count are cpu/banjo_hot_guest.cpp's (Katamari's natives: memset and the
// matrix routines, cpu/hot/banjo_hand_natives.h).

// renut_engine/hooks.cpp's MSAA switch: N&B's own key, read only by its mid-asm hooks at N&B's render-target setup
// (hooks.cpp, which this port does not build). Renut's renderer reads msaa_level (1/2/4) instead (vivapinata-nx's note,
// 2026-11-12; docs/katamari-notes.md, run emu3_nomsaa). Kept so the tomls that name it still load.
REXCVAR_DEFINE_BOOL(disable_msaa, false, "Prototype/Graphics",
                    "Not read in this port (N&B's key): msaa_level sets the samples (4, 2 or 1)");

// The frame cap (renut_engine/frameHooks.cpp's limiter, not built here because of its N&B hooks).
REXCVAR_DEFINE_STRING(frame_cap, "Off", "Prototype/Performance",
                      "Frame rate cap: Off (the game's own, uncapped as on the Xbox 360) or a number of frames a second")
    .lifecycle(rex::cvar::Lifecycle::kInitOnly);

// katamari-nx (2026-11-02, the user's request: a 30 fps cap in prototype.toml, off by default): renutFrameLimit of
// renut_engine/frameHooks.cpp, called at the end of the game's Swap (d3d/hooks/device.cpp). With the display's refresh
// known (the Switch) a frame is released at a refresh plus the measured phase (renut_engine/display_sync.h), else on its
// own timer; a late frame goes at once. Off, it returns at the first test and starts no thread.
// blur-nx (2026-11-18, the game menu): the cap chosen in the menu, from the next frame (-1: frame_cap's, read at start).
// The key itself stays as read (a string another thread would be writing); the menu writes the player's file.
static std::atomic<int> g_frame_cap_live{-1};
void BlurSetFrameCapLive(int fps) { g_frame_cap_live.store(fps < 0 ? 0 : fps, std::memory_order_relaxed); }
int BlurFrameCapNow() {
  const int live = g_frame_cap_live.load(std::memory_order_relaxed);
  if (live >= 0)
    return live;
  const std::string &v = REXCVAR_GET(frame_cap);
  return v.empty() || v == "Off" ? 0 : std::atoi(v.c_str());
}

// prototype-nx (2026-11-28): the presentation interval the game asks for each frame (the device's 0x351C, written by its
// Present sub_82A0DE78): 1 or 2 vertical blanks, 0x80000000 immediate. The console's swap waits for them, so the game
// ran at 60 or 30 frames a second; uncapped here it ran at 44-60 in play and 400+ in loading screens. With no player
// cap the limiter paces to it (60 / interval); immediate stays uncapped, as on the console.
REXCVAR_DEFINE_BOOL(prototype_game_interval, true, "Prototype/Performance",
                    "Pace the frames to the presentation interval the game asks for (1: 60 fps, 2: 30 fps), as the "
                    "console's vertical blank does, when frame_cap is Off");
static std::atomic<int> g_game_interval_fps{0};
// Base port 496's call from CreateDevice / Reset (renut_engine/gpu/d3d/hooks/device.cpp): its frame_cap "Game" is not
// in this port (PrototypeNoteGameInterval below takes the game's interval at each Swap).
void renutSetPresentationInterval(uint32_t) {}
void PrototypeNoteGameInterval(uint32_t interval) {
  g_game_interval_fps.store(interval == 1 ? 60 : interval == 2 ? 30 : interval == 3 ? 20 : interval == 4 ? 15 : 0,
                            std::memory_order_relaxed);
}

// prototype-nx (2026-12-05, run75: the game's draw thread, the one that calls Swap, had 56 % of a core while it could have
// run far more; it shared cores 1-3 with the render thread, the submit worker and the XMA decoder, all above its
// priority): at the first Swap that thread takes this core alone, and every other thread's mask loses it
// (threading_switch.cpp RexSwitchReserveCoreForCurrentThread). Timing only. -1: off.
REXCVAR_DEFINE_INT32(prototype_draw_thread_core, -1, "Prototype/Performance",
                     "The core (0-3) the game's draw thread (the one that calls Swap) gets for itself from its first "
                     "Swap; the other threads leave it. -1: off (the usual masks)")
    .range(-1, 3)
    .lifecycle(rex::cvar::Lifecycle::kInitOnly);
REXCVAR_DEFINE_INT32(prototype_draw_thread_priority, -1, "Prototype/Performance",
                     "With prototype_draw_thread_core: the draw thread's priority (0x1C-0x3B); -1 keeps it")
    .range(-1, 0x3B)
    .lifecycle(rex::cvar::Lifecycle::kInitOnly);
#if REX_PLATFORM_SWITCH
extern "C" int RexSwitchReserveCoreForCurrentThread(int core, int priority);
extern "C" bool RexSwitchSetCurrentThreadPriorityOk(int priority);
#endif
void PrototypeReserveDrawCore() {
  const int core = REXCVAR_GET(prototype_draw_thread_core);
#if REX_PLATFORM_SWITCH
  const int priority = REXCVAR_GET(prototype_draw_thread_priority);
  if (core < 0) {  // (2026-12-05, run76: a reserved core lost 2 fps; the priority alone, on the usual cores)
    if (priority >= 0)
      REXLOG_INFO("[prototype] draw thread: priority 0x{:X} on its usual cores: {}", priority,
                  RexSwitchSetCurrentThreadPriorityOk(priority) ? "set" : "refused");
    return;
  }
  const int moved = RexSwitchReserveCoreForCurrentThread(core, priority);
  REXLOG_INFO("[prototype] draw thread: core {} for itself (priority {}): {}", core,
              priority < 0 ? std::string("kept") : fmt::format("0x{:X}", priority),
              moved < 0 ? std::string("refused") : fmt::format("{} other threads moved off it", moved));
#else
  if (core < 0)
    return;
#endif
}

// prototype-nx (2026-12-26, the sync with the base at 5c5e409a): frame generation's keys are the base's now
// (renut_lsfg_*). A player's file from 1.2.1 or before still names the old two: they are taken when the file has no line of
// the new ones (the menu writes the new ones, and those rule from then on).
REXCVAR_DEFINE_INT32(prototype_lsfg_mode, 0, "Prototype/Graphics", "The old name of renut_lsfg_mode (1.2.1 and before)")
    .range(0, 3);
REXCVAR_DEFINE_BOOL(prototype_lsfg_performance, true, "Prototype/Graphics",
                    "The old name of renut_lsfg_performance (1.2.1 and before)");
void PrototypeTakeOldKeys(const std::filesystem::path& config) {
  std::ifstream in(config, std::ios::binary);
  const std::string text((std::istreambuf_iterator<char>(in)), std::istreambuf_iterator<char>());
  if (text.find("renut_lsfg_mode") == std::string::npos && REXCVAR_GET(prototype_lsfg_mode) != 0)
    rex::cvar::SetFlagByName("renut_lsfg_mode", std::to_string(REXCVAR_GET(prototype_lsfg_mode)));
  if (text.find("renut_lsfg_performance") == std::string::npos && !REXCVAR_GET(prototype_lsfg_performance))
    rex::cvar::SetFlagByName("renut_lsfg_performance", "false");
}

// prototype-nx (2026-12-11): LSFG's 25 x2 / 20 x2 with renut_lsfg_low_latency: the rate the game is held to (the
// renderer's lsfg_present.cpp Planned writes it each frame; 0 with LSFG off, at 30 x2 or with the menu open).
std::atomic<int> g_renut_lsfg_hold_fps{0};

void renutFrameLimit() {
  using clock = std::chrono::steady_clock;
  static const int configured = [] {
    const std::string &v = REXCVAR_GET(frame_cap);
    return v.empty() || v == "Off" ? 0 : std::atoi(v.c_str());
  }();
  static const bool game_interval = REXCVAR_GET(prototype_game_interval);
  const int live = g_frame_cap_live.load(std::memory_order_relaxed);
  int fps = live >= 0 ? live : configured;
  // LSFG's 25 x2 / 20 x2: the game at that rate at most (a lower player cap stays).
  if (const int hold = g_renut_lsfg_hold_fps.load(std::memory_order_relaxed); hold > 0 && (fps <= 0 || fps > hold))
    fps = hold;
  if (fps <= 0 && game_interval)
    fps = g_game_interval_fps.load(std::memory_order_relaxed);
  // pacman-nx (2026-11-03, pacman_vblank_display_sync, futari-nx's): with no frame cap the display's refresh starts the
  // game's next frame (display_sync.h). The game's speed follows its frames.
  if (fps <= 0) {
    static const bool pacing = banjo::display_sync::FramePacingOn();
    if (pacing)
      banjo::display_sync::WaitForFrameStart();
    return;
  }
  // sa2-nx (2026-10-28, sa2_renut_queue_drain): this release a refresh later, once, when the display thread asks.
  static const bool drain = banjo::display_sync::QueueDrainOn();
  const bool hold = drain && banjo::display_sync::TakeHold();
  constexpr uint64_t kRefreshNs = 16'666'667ull;
  banjo::display_sync::Start();
  static clock::time_point next = clock::now();
  static uint64_t previous_release = 0;
  const clock::time_point wait_start = clock::now();
  clock::time_point now = wait_start;
  const auto frame = std::chrono::duration_cast<clock::duration>(std::chrono::duration<double>(1.0 / fps));
  const bool spin_hint = renut::limiter::SpinHintOn();  // port 698
  const auto kTail = renut::limiter::Tail(spin_hint);
  const auto wait_until = [&](clock::time_point target) {
    for (;;) {
      now = clock::now();
      if (now >= target)
        break;
      if (target - now > kTail)
        std::this_thread::sleep_for(target - now - kTail);
      else
        renut::limiter::SpinPause(spin_hint);
    }
  };
  bool anchored = false;
  // prototype-nx (2026-12-08, the 50 fps cap): the refresh grid holds only caps of a whole number of refreshes (60, 30,
  // 20, 15 at 60 Hz); it rounds any other to the nearest (50 to 60). Those go on the timer: one frame each 1 / fps
  // seconds, each shown at the refresh after it (at 60 Hz, 50 fps is four frames of one refresh and one of two).
  const bool on_grid = 60 % fps == 0;
  uint64_t release = !on_grid ? 0 : banjo::display_sync::NextRelease(
      uint64_t(std::chrono::duration_cast<std::chrono::nanoseconds>(now.time_since_epoch()).count()), previous_release,
      uint64_t(std::chrono::duration_cast<std::chrono::nanoseconds>(frame).count()), &anchored);
  if (release && hold)
    release += kRefreshNs;
  if (release) {
    previous_release = release;
    next = clock::time_point(std::chrono::duration_cast<clock::duration>(std::chrono::nanoseconds(release)));
    wait_until(next);
    banjo::display_sync::NoteRelease(release, anchored);
  } else {
    previous_release = 0;
    next += frame;
    if (next <= now)
      next = now;  // a slow frame: from the present, no burst to catch up
    else
      wait_until(next);
  }
  banjo::profiler::RecordLimiterWait(std::chrono::duration<double, std::milli>(clock::now() - wait_start).count());
}

// banjo-nx's PM4 renderer's D3D-level fast paths (me/banjo_d3d_clear.h, me/banjo_d3d_native.h, defined there because
// banjo_me_hooks.cpp includes them): its hooks are N&B's, so off here (masseffect_renderer_native stays false anyway).
REXCVAR_DEFINE_BOOL(banjo_d3d_api_clear, false, "Prototype/Not built", "banjo-nx's PM4 renderer: Clear markers (not in this port)")
    .lifecycle(rex::cvar::Lifecycle::kInitOnly);
REXCVAR_DEFINE_BOOL(banjo_d3d_api_resolve, false, "Prototype/Not built", "banjo-nx's PM4 renderer: Resolve markers (not in this port)")
    .lifecycle(rex::cvar::Lifecycle::kInitOnly);
REXCVAR_DEFINE_BOOL(banjo_d3d_native_draw_indexed, false, "Prototype/Not built", "banjo-nx's PM4 renderer: native DrawIndexed (not in this port)")
    .lifecycle(rex::cvar::Lifecycle::kInitOnly);
REXCVAR_DEFINE_BOOL(banjo_d3d_native_draw_vertices, false, "Prototype/Not built", "banjo-nx's PM4 renderer: native DrawVertices (not in this port)")
    .lifecycle(rex::cvar::Lifecycle::kInitOnly);

// Game frames presented (banjo-nx counted them in banjo_me_hooks.cpp's Swap hook): Renut's Present hook counts them
// here (d3d/hooks/draw.cpp); the captures' video waits on it.
std::atomic<uint64_t> g_banjo_game_frames{0};


// g_banjo_store_cards (whether the generated code marks the store cards) is cpu/banjo_hot_guest.cpp's again.

// renut_engine/cvar_menu.cpp's toml writer (N&B's in-game settings menu, not built): the keyboard controls dialog
// calls it after a rebind. Not written here: the toml a test or the user wrote stays as it is.
void RenutSaveConfig() {}
