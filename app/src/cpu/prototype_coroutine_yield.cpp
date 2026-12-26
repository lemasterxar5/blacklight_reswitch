// prototype-nx (2026-11-29) - the intermittent freeze (load screen, after the intro cinematic, first combat).
//
// THE GAME
//   "Main XThread" and the thread "main" run as coroutines or as parallel threads, chosen by sub_8226BF98(x):
//   [0x82D844C9] = x and the byte [0x82BDA310] = (x == 0). sub_823D0198 and others switch it back and forth.
//     coroutine mode: sub_8226D038 posts to the other thread's queue, wakes it and sleeps on its own semaphore
//                     (only one of them runs at a time); Main XThread keeps CS 0x82D84264 (obj+176) held while it
//                     waits for main's reply.
//     parallel mode:  main's yield sub_822EB9A8(obj) does: leave obj[180]; enter obj[176]; enter obj[180];
//                     sub_822EADE0(0); leave obj[176]. Main XThread lets obj[176] go between frames (sub_8226D140).
//   main reads the mode byte once at the top of sub_822EB9A8. If Main XThread switches to coroutine mode between
//   that read and main's enter of obj[176], Main XThread holds obj[176] and waits on main's reply (semaphore,
//   sub_8226D038), and main waits on obj[176]: neither runs again (stall dumps of runs 23-27: "critical section
//   0x82d84264 ... owner KTHREAD 0x30020018", "Main XThread waits on 0xf8000138", "main ... guest LR 0x822eb9e8").
//
// THE FIX
//   run28 showed the mode stays parallel: Main XThread, holding obj[176], finds a resource not ready in sub_822E9890,
//   posts message 4 to main's queue (sub_8226D648) and parks until main answers, while main is in this yield.
//   Same guest code and order, but main takes obj[176] with try-enter in a loop. If the owner is parked on main's
//   reply (or the mode switched to coroutine), main takes obj[180] back and does what sub_822EB9A8 does in
//   coroutine mode (sub_822EADE0(0) with no section), which answers Main XThread's handoff.
//   Off with prototype_yield_fix = false (A/B).

#include <rex/cvar.h>
#include <rex/hook.h>
#include <rex/logging.h>
#include <rex/ppc.h>
#include <rex/system/kernel_state.h>
#include <rex/system/xmemory.h>
#include <rex/system/xthread.h>

#include <atomic>
#include <chrono>
#include <cstring>
#include <thread>

REXCVAR_DEFINE_BOOL(prototype_yield_fix, true, "Prototype/Fixes",
                    "main's yield (sub_822EB9A8) takes CS obj[176] with try-enter and falls back to the coroutine "
                    "path when the mode switches while it waits: fixes the intermittent deadlock on CS 0x82D84264")
    .lifecycle(rex::cvar::Lifecycle::kInitOnly);
// prototype-nx (2026-12-08, r103-r104; r102 crashed 50 s after main went on without the section with the owner itself
// parked): main's yield sub_822EB9A8 sits inside its scene walk (sub_82833820), so going on without obj[176] let main
// draw the scene while Main XThread was parked half-way through changing it; the crashes of 12-06 to 12-08 came later in
// that same walk (sub_82958020 / sub_829D45E8: a freed or null object). Now main serves the queue's head message 4
// there instead, as its loop would (the work of the self-post fix below, then sub_8226C298's answer), and goes back to
// waiting for the section: the owner finishes its change and lets the section go between frames as on the 360.
// prototype-nx (2026-12-08, r105; r104 still crashed, all four crashes of 12-08 in main's scene walk sub_829D45E8 /
// sub_82968694 on a null or freed element): sub_822EB9A8 draws nothing in coroutine mode (byte 0x82BDA310 = 0: it
// returns at once, loc_822EBA1C); only obj[176] == 0 in parallel mode draws without the section (loc_822EBA14). This
// hook drew the scene (sub_822EADE0(0)) in coroutine mode and in each fallback, from inside main's walk with Main
// XThread parked half-way through changing the scene. Faithful: in coroutine mode, and when main gives up the
// section, it returns without drawing, as the 360's code does (main's loop then answers the parked thread).
REXCVAR_DEFINE_BOOL(prototype_yield_fix_faithful, true, "Prototype/Fixes",
                    "With prototype_yield_fix: main's yield draws only when the 360's code would (never in coroutine "
                    "mode, never without CS obj[176] held unless obj[176] is 0); false: as before r105")
    .lifecycle(rex::cvar::Lifecycle::kInitOnly);
// prototype-nx (2026-12-08, r106; r105 fixed the crash but the blob shadow's black square came back and the floor's
// damage marks went away on the move): the draw at coroutine mode's yield (~30 a second at a level's start, ~3 later)
// does work the picture needs. It stays, but only with CS obj[176] free (try-enter): Main XThread between its frames,
// the scene whole. With the section held (Main XThread parked half-way through a change: the crashes) main returns
// without drawing.
REXCVAR_DEFINE_BOOL(prototype_yield_fix_coroutine_draw, true, "Prototype/Fixes",
                    "With prototype_yield_fix_faithful: in coroutine mode main's yield still draws when CS obj[176] is "
                    "free (try-enter), and returns without drawing while it is held. false: never draws there (r105)")
    .lifecycle(rex::cvar::Lifecycle::kInitOnly);
// prototype-nx (2026-12-10, r111; the endless loading screen: run276/277 and the user's 10:44 session, Main XThread parked
// in sub_829AA448 -> sub_8226D038 on main's reply while main drew the loading screen here ~30 times a second and never
// got back to its loop to answer): with a thread parked on main's reply, the coroutine-mode yield returns without
// drawing, as the 360's code does, so main's loop answers it. With nobody parked it still draws (r106's picture).
// prototype-nx (2026-12-11, r112's scripted run280 at stock clocks, the same endless loading as 12-10's run276/277: the
// loader stopped after the audio banks, the loading screen kept coming at 30 fps): in parallel mode the section was free
// almost every frame, so main drew the loading screen at each yield and answered the queue only when the section was
// held (9 "served message 4" in 6 minutes) while Main XThread waited on its reply. Now, with a thread parked on main's
// reply, main answers first: message 4 served here and then the usual draw; another message (not a frame hand-off,
// 1 or 2) and main returns to its walk without drawing, so its loop answers it.
REXCVAR_DEFINE_BOOL(prototype_yield_fix_answer_parallel, false, "Prototype/Fixes",
                    "Parallel mode: with a thread waiting on main's reply, main's yield serves message 4 before drawing, "
                    "and returns without drawing for any other message but 1 / 2 (its loop answers it). false: as r111")
    .lifecycle(rex::cvar::Lifecycle::kInitOnly);
REXCVAR_DEFINE_BOOL(prototype_yield_fix_answer_first, true, "Prototype/Fixes",
                    "With prototype_yield_fix_coroutine_draw: when a thread waits on main's reply, main's coroutine-mode "
                    "yield returns without drawing so its loop answers first (the endless loading screen of 12-10). "
                    "false: it draws whenever CS obj[176] is free (r106-r110)")
    .lifecycle(rex::cvar::Lifecycle::kInitOnly);
REXCVAR_DEFINE_BOOL(prototype_yield_fix_serve, true, "Prototype/Fixes",
                    "With prototype_yield_fix: while main waits for CS obj[176] and a thread waits on main's reply, main "
                    "serves the queue's message 4 itself and keeps waiting for the section (false: it goes on without "
                    "the section, as before 2026-12-08's r103)")
    .lifecycle(rex::cvar::Lifecycle::kInitOnly);
REXCVAR_DEFINE_BOOL(prototype_yield_fix_owner_only, true, "Prototype/Fixes",
                    "With prototype_yield_fix: main goes on without CS obj[176] only when the section's owner itself "
                    "waits on main's reply (false: when any thread does, as before 2026-12-08)")
    .lifecycle(rex::cvar::Lifecycle::kInitOnly);

REX_EXTERN(__imp__sub_822EB9A8);
REX_EXTERN(__imp__sub_822EADE0);
REX_EXTERN(__imp__RtlEnterCriticalSection);
REX_EXTERN(__imp__RtlLeaveCriticalSection);
REX_EXTERN(__imp__RtlTryEnterCriticalSection);
REX_EXTERN(__imp__sub_822E88A0);
REX_EXTERN(__imp__sub_822E88B0);
REX_EXTERN(__imp__sub_822E9A40);
REX_EXTERN(__imp__sub_822E9AD8);
REX_EXTERN(__imp__sub_8226C298);

namespace {
constexpr uint32_t kParallelModeByte = 0x82BDA310;  // 0x82BE0000 - 23792: sub_822EB998's byte, 1 = parallel
std::atomic<uint32_t> g_fallbacks{0};

uint32_t LoadBe32(const uint8_t* base, uint32_t va) {
  uint32_t v;
  std::memcpy(&v, base + va, 4);
  return __builtin_bswap32(v);
}
constexpr uint32_t kMainQueuePtr = 0x82D844C4;  // sub_8226D648: the queue Main XThread posts to (main's)
// A thread parked in sub_8226D038 waiting for a reply through main's queue: its record (queue [12] + 12 * i, count
// queue [16]; +0 thread id, +4 semaphore, +8 byte "waiting") has the byte set until main answers.
bool SomeoneParkedOnMain(const uint8_t* base) {
  const uint32_t q = LoadBe32(base, kMainQueuePtr);
  if (!q) return false;
  const uint32_t table = LoadBe32(base, q + 12), count = LoadBe32(base, q + 16);
  if (!table || count > 64) return false;
  for (uint32_t i = 0; i < count; i++)
    if (reinterpret_cast<const std::atomic<uint8_t>*>(base + table + 12 * i + 8)->load(std::memory_order_acquire))
      return true;
  return false;
}
// prototype-nx (2026-12-08, the user's crashes in the game's menus: "espontaneo y cambia la forma en que sucede"):
// SomeoneParkedOnMain looked at every record, so main went on without obj[176] when any thread waited on its reply
// (loaders post message 4 too, sub_822E9890, while a menu streams its pages in), even with the section's owner running:
// main and Main XThread then ran the guarded code at once, and a list's object was found freed or null (the four user
// crashes, 12-06 to 12-08: "Call to invalid or unregistered function" on main, sub_82833820's loop among them).
// The record is the owner's only when its thread id (+0) is the owner's: the game's id is its TLS value at slot
// [0x82D82CB4] (sub_82236678: KeTlsGetValue), and the owner is the section's KTHREAD (+0x18).
constexpr uint32_t kThreadIdSlotPtr = 0x82D82CB4;
enum class Parked { kNone, kOwner, kOther };
Parked WhoIsParkedOnMain(uint8_t* base, uint32_t cs) {
  const uint32_t q = LoadBe32(base, kMainQueuePtr);
  if (!q) return Parked::kNone;
  const uint32_t table = LoadBe32(base, q + 12), count = LoadBe32(base, q + 16);
  if (!table || count > 64) return Parked::kNone;
  uint32_t owner_id = 0;
  bool owner_known = false;
  Parked found = Parked::kNone;
  for (uint32_t i = 0; i < count; i++) {
    if (!reinterpret_cast<const std::atomic<uint8_t>*>(base + table + 12 * i + 8)->load(std::memory_order_acquire))
      continue;
    if (!owner_known) {
      owner_known = true;
      const uint32_t kthread = LoadBe32(base, cs + 0x18);
      auto* ks = rex::system::kernel_state();
      if (kthread && ks)
        if (auto t = rex::system::XObject::GetNativeObject<rex::system::XThread>(ks, base + kthread)) {
          uint32_t id = 0;
          if (t->GetTLSValue(LoadBe32(base, kThreadIdSlotPtr), &id))
            owner_id = id;
        }
    }
    if (owner_id && LoadBe32(base, table + 12 * i) == owner_id) return Parked::kOwner;
    found = Parked::kOther;
  }
  return found;
}
std::atomic<uint32_t> g_other_parked{0};
std::atomic<uint32_t> g_served{0};
std::atomic<uint32_t> g_coroutine_returns{0};
std::atomic<uint32_t> g_coroutine_draws{0};
std::atomic<uint32_t> g_answer_first{0};  // r111
std::atomic<uint32_t> g_answer_parallel_served{0}, g_answer_parallel_returns{0};  // r112
void StoreBe32(uint8_t* base, uint32_t va, uint32_t v) {
  v = __builtin_bswap32(v);
  std::memcpy(base + va, &v, 4);
}
constexpr uint32_t kUpdateObjectPtr4 = 0x82DC9BD0;  // [[0x82DC9BD0]]->vtable[+104]: message 4's update (sub_8226C860)
void CallCs(void (*fn)(PPCContext&, uint8_t*), PPCContext& ctx, uint8_t* base, uint32_t cs);
// Message 4's work as main's loop sub_8226C860 does it (loc_8226C8BC): Q[64] = 1, then under Q's own section (Q + 20)
// the head taken off, s = sub_822E88B0(); sub_822E88A0(1); [[0x82DC9BD0]]->vtable[+104](); sub_822E9A40();
// sub_822E9AD8(); sub_822E88A0(s); and sub_8226C298(Q), which wakes the parked posters once the queue is empty AND
// leaves Q + 20 (the loop's taking path keeps the section for it). r103 left Q + 20 here too, so the answer left it a
// second time: the queue's section broken, the next post to main never got in (the freeze of 12-08 22:04, right after
// "main served message 4 ... (#1)"). Returns the head message (-1: empty), served only when it is 4.
int ServeHead(PPCContext& ctx, uint8_t* base) {
  const uint32_t q = LoadBe32(base, kMainQueuePtr);
  if (!q) return -1;
  CallCs(__imp__RtlEnterCriticalSection, ctx, base, q + 20);
  const uint32_t head = LoadBe32(base, q + 56), tail = LoadBe32(base, q + 60), size = LoadBe32(base, q + 48);
  const uint32_t ring = LoadBe32(base, q + 52);
  const int msg = (head != tail && size && ring) ? int(LoadBe32(base, ring + 4 * head)) : -1;
  if (msg != 4) {
    CallCs(__imp__RtlLeaveCriticalSection, ctx, base, q + 20);
    return msg;
  }
  base[q + 64] = 1;
  StoreBe32(base, q + 56, (head + 1) % size);
  __imp__sub_822E88B0(ctx, base);
  const uint32_t saved = ctx.r3.u32;
  ctx.r3.u64 = 1;
  __imp__sub_822E88A0(ctx, base);
  const uint32_t obj = LoadBe32(base, kUpdateObjectPtr4);
  if (obj) {
    const uint32_t fn = LoadBe32(base, LoadBe32(base, obj) + 104);
    ctx.r3.u64 = obj;
    rex::ppc::CallGuest(rex::runtime::ResolveIndirectFunction(fn), ctx, base);
  }
  __imp__sub_822E9A40(ctx, base);
  __imp__sub_822E9AD8(ctx, base);
  ctx.r3.u64 = saved;
  __imp__sub_822E88A0(ctx, base);
  ctx.r3.u64 = q;
  __imp__sub_8226C298(ctx, base);  // answers, and leaves Q + 20
  return 4;
}
bool ParallelMode(const uint8_t* base) {
  return reinterpret_cast<const std::atomic<uint8_t>*>(base + kParallelModeByte)->load(std::memory_order_acquire) != 0;
}
void CallCs(void (*fn)(PPCContext&, uint8_t*), PPCContext& ctx, uint8_t* base, uint32_t cs) {
  ctx.r3.u64 = cs;
  rex::ppc::CallGuest(fn, ctx, base);
}
void Yield0(PPCContext& ctx, uint8_t* base) {
  ctx.r3.u64 = 0;
  __imp__sub_822EADE0(ctx, base);
}
}  // namespace

REX_HOOK_RAW(sub_822EB9A8) {
  static const bool on = REXCVAR_GET(prototype_yield_fix);
  if (!on) {
    __imp__sub_822EB9A8(ctx, base);
    return;
  }
  const uint32_t obj = ctx.r3.u32;
  const uint32_t lr = uint32_t(ctx.lr);
  static const bool faithful = REXCVAR_GET(prototype_yield_fix_faithful);
  if (faithful && !ParallelMode(base)) {
    // Coroutine mode: drawn only with obj[176] free (r106, see prototype_yield_fix_coroutine_draw).
    static const bool draw = REXCVAR_GET(prototype_yield_fix_coroutine_draw);
    static const bool answer_first = REXCVAR_GET(prototype_yield_fix_answer_first);
    const uint32_t cs = draw ? LoadBe32(base, obj + 176) : 0;
    if (cs && answer_first && SomeoneParkedOnMain(base)) {
      const uint32_t n = g_answer_first.fetch_add(1) + 1;
      if (n <= 4 || (n & (n - 1)) == 0)
        REXLOG_INFO("[prototype_yield_fix] coroutine mode: a thread waits on main's reply, main's yield returns without "
                    "drawing so its loop answers (#{})", n);
      ctx.lr = lr;
      return;
    }
    if (cs) {
      CallCs(__imp__RtlTryEnterCriticalSection, ctx, base, cs);
      if (ctx.r3.u32) {
        Yield0(ctx, base);
        CallCs(__imp__RtlLeaveCriticalSection, ctx, base, cs);
        const uint32_t d = g_coroutine_draws.fetch_add(1) + 1;
        if (d <= 2 || (d & (d - 1)) == 0)
          REXLOG_INFO("[prototype_yield_fix] coroutine mode: main's yield drew with CS {:08X} free (#{}; {} returned "
                      "with it held)", cs, d, g_coroutine_returns.load());
        ctx.lr = lr;
        return;
      }
    }
    const uint32_t n = g_coroutine_returns.fetch_add(1) + 1;
    if (n <= 4 || (n & (n - 1)) == 0)
      REXLOG_INFO("[prototype_yield_fix] coroutine mode: main's yield returns without drawing, CS obj[176] held (#{}; "
                  "{} drawn with it free)", n, g_coroutine_draws.load());
    ctx.lr = lr;
    return;
  }
  const uint32_t a = ParallelMode(base) ? LoadBe32(base, obj + 176) : 0;
  if (!a) {
    Yield0(ctx, base);
    ctx.lr = lr;
    return;
  }
  const uint32_t b = LoadBe32(base, obj + 180);
  CallCs(__imp__RtlLeaveCriticalSection, ctx, base, b);
  static const bool answer_parallel = REXCVAR_GET(prototype_yield_fix_answer_parallel);
  if (answer_parallel && SomeoneParkedOnMain(base)) {
    const int head = ServeHead(ctx, base);
    if (head == 4) {
      const uint32_t n = g_answer_parallel_served.fetch_add(1) + 1;
      if (n <= 4 || (n & (n - 1)) == 0)
        REXLOG_INFO("[prototype_yield_fix] parallel mode: a thread waited on main's reply, message 4 served before the "
                    "draw (#{})", n);
    } else if (head >= 0 && head != 1 && head != 2) {
      CallCs(__imp__RtlEnterCriticalSection, ctx, base, b);
      const uint32_t n = g_answer_parallel_returns.fetch_add(1) + 1;
      if (n <= 4 || (n & (n - 1)) == 0)
        REXLOG_INFO("[prototype_yield_fix] parallel mode: a thread waits on main's reply (message {}), main's yield "
                    "returns without drawing so its loop answers (#{})", head, n);
      ctx.lr = lr;
      return;
    }
  }
  uint32_t parked_looks = 0, other_looks = 0, waited_looks = 0;
  std::chrono::steady_clock::time_point parked_since{};
  for (uint32_t spins = 0;; spins++) {
    CallCs(__imp__RtlTryEnterCriticalSection, ctx, base, a);
    if (ctx.r3.u32) break;
    // The section's owner parked waiting on main's reply (sub_8226D038) for over ~1 ms (20 looks 50 us apart), or the
    // mode switched to coroutine: main goes on without the section, as the coroutine path does; the owner cannot run
    // until main answers through the same queue, so the two still take turns.
    Parked who = Parked::kNone;
    if (spins >= 64) {
      static const bool exact = REXCVAR_GET(prototype_yield_fix_owner_only);
      who = !exact ? (SomeoneParkedOnMain(base) ? Parked::kOwner : Parked::kNone) : WhoIsParkedOnMain(base, a);
    }
    static const bool serve = REXCVAR_GET(prototype_yield_fix_serve);
    if (serve) {
      // A thread (the owner or another) has waited on main's reply for ~1 ms: the queue's head says why.
      //   4 (a resource not ready, mid-frame, the section held): main serves it here and keeps waiting for the section;
      //   1 or 2 (Main XThread's frame hand-off, sub_8226D230 / sub_8226D140: at a frame's edge, nothing half-changed):
      //     main goes on without the section at once, as r101 did;
      //   anything else for 200 ms: main goes on without it too, and says so.
      if (who == Parked::kNone) {
        waited_looks = 0;
        parked_since = {};
      } else if (++waited_looks % 20 == 0) {
        if (parked_since == std::chrono::steady_clock::time_point{}) parked_since = std::chrono::steady_clock::now();
        const int head = ServeHead(ctx, base);
        if (head == 4) {
          const uint32_t n = g_served.fetch_add(1) + 1;
          if (n <= 8 || (n & (n - 1)) == 0)
            REXLOG_INFO("[prototype_yield_fix] main served message 4 for {} inside its yield and keeps waiting for CS "
                        "{:08X} (#{})", who == Parked::kOwner ? "the section's owner" : "another thread", a, n);
          waited_looks = 0;
          parked_since = {};
        } else if ((head == 1 || head == 2) && who == Parked::kOwner) {
          parked_looks = 20;  // the owner's frame hand-off: the old path, at once
        } else if (std::chrono::steady_clock::now() - parked_since >= std::chrono::milliseconds(200)) {
          REXLOG_WARN("[prototype_yield_fix] CS {:08X}: a thread has waited on main for 200 ms, the queue's head {}: "
                      "main goes on without the section", a, head);
          parked_looks = 20;
        }
      }
    } else {
      parked_looks = who == Parked::kOwner ? parked_looks + 1 : 0;
      // Another thread waits on main while the owner runs: main waits for the section, which the owner lets go between
      // frames (sub_8226D140); after 200 ms (4000 looks 50 us apart) main goes on as before rather than freeze.
      other_looks = who == Parked::kOther ? other_looks + 1 : 0;
      if (other_looks == 20) {
        const uint32_t n = g_other_parked.fetch_add(1) + 1;
        if (n <= 8 || (n & (n - 1)) == 0)
          REXLOG_INFO("[prototype_yield_fix] CS {:08X}: another thread waits on main, not the section's owner: main "
                      "keeps waiting for the section (#{}; before 12-08 it went on without it)", a, n);
      }
      if (other_looks >= 4000) {
        REXLOG_WARN("[prototype_yield_fix] CS {:08X}: another thread has waited on main for 200 ms with the owner "
                    "holding the section: main goes on without it (the old fallback)", a);
        parked_looks = 20;
      }
    }
    if (!ParallelMode(base) || parked_looks >= 20) {
      CallCs(__imp__RtlEnterCriticalSection, ctx, base, b);
      const uint32_t n = g_fallbacks.fetch_add(1) + 1;
      if (n <= 8 || (n & (n - 1)) == 0)
        REXLOG_INFO("[prototype_yield_fix] main went on without CS {:08X}: owner parked on its reply (#{}, parallel {}, "
                    "{})", a, n, ParallelMode(base), faithful ? "no drawing" : "drawn");
      // Faithful: without the section main does not draw (the scene may be half-changed); it returns to its walk
      // and its loop answers the parked thread.
      if (!faithful) Yield0(ctx, base);
      ctx.lr = lr;
      return;
    }
    if (spins < 64)
      std::this_thread::yield();
    else
      std::this_thread::sleep_for(std::chrono::microseconds(50));
  }
  CallCs(__imp__RtlEnterCriticalSection, ctx, base, b);
  Yield0(ctx, base);
  CallCs(__imp__RtlLeaveCriticalSection, ctx, base, a);
  ctx.lr = lr;
}

// prototype-nx (2026-11-29, the user's session 12:37, out/switch_logs/user30) - the second freeze: "main" blocked on its own
// queue.
//
// THE GAME
//   The queue Q = [0x82D844C4] is consumed by "main" in its message loop sub_8226C860 (sub_8226C190 / loc 8226C9C8 wait
//   on Q+4 while it is empty). Message 4, posted by sub_8226D648 from sub_822E9890 / sub_822E9978 when a resource is not
//   ready, makes main run: Q[64] = 1; s = sub_822E88B0(); sub_822E88A0(1); [[0x82DC9BD0]]->vtable[+104]();
//   sub_822E9A40(); sub_822E9AD8(); sub_822E88A0(s); then it answers the poster (sub_8226C298), who sleeps meanwhile.
//   In the user's session main itself called sub_822E9890 (from 0x822c6e64 <- 0x826d49c4) with the resource not ready:
//   it posted message 4 to its own queue and slept until it was answered, which only main does. Main XThread's next
//   message (sub_8226D140, Q again) then waited forever too.
//
// THE FIX
//   On the consumer's thread sub_8226D648 runs message 4's work itself, at once, as its loop would (there is no poster to
//   answer). Every other thread posts as before. Off with prototype_yield_fix = false.
namespace {
thread_local bool t_queue_consumer = false;
std::atomic<uint32_t> g_self_posts{0};
constexpr uint32_t kUpdateObjectPtr = 0x82DC9BD0;  // 0x82DD0000 - 25648 (sub_8226C860: lis r27,-32035; lwz -25648(r27))
}  // namespace

REX_EXTERN(__imp__sub_8226C860);
REX_EXTERN(__imp__sub_8226D648);
REX_EXTERN(__imp__sub_822E88A0);
REX_EXTERN(__imp__sub_822E88B0);
REX_EXTERN(__imp__sub_822E9A40);
REX_EXTERN(__imp__sub_822E9AD8);

REX_HOOK_RAW(sub_8226C860) {
  t_queue_consumer = true;  // main's message loop: this thread consumes Q
  __imp__sub_8226C860(ctx, base);
}

REX_HOOK_RAW(sub_8226D648) {
  static const bool on = REXCVAR_GET(prototype_yield_fix);
  if (!on || !t_queue_consumer) {
    __imp__sub_8226D648(ctx, base);
    return;
  }
  const uint32_t lr = uint32_t(ctx.lr);
  const uint32_t n = g_self_posts.fetch_add(1) + 1;
  if (n <= 8 || (n & (n - 1)) == 0)
    REXLOG_INFO("[prototype_yield_fix] main posted message 4 to its own queue (lr {:08X}): run inline (#{})", lr, n);
  const uint32_t q = LoadBe32(base, kMainQueuePtr);
  if (q) base[q + 64] = 1;
  __imp__sub_822E88B0(ctx, base);
  const uint32_t saved = ctx.r3.u32;
  ctx.r3.u64 = 1;
  __imp__sub_822E88A0(ctx, base);
  const uint32_t obj = LoadBe32(base, kUpdateObjectPtr);
  if (obj) {
    const uint32_t fn = LoadBe32(base, LoadBe32(base, obj) + 104);
    ctx.r3.u64 = obj;
    rex::ppc::CallGuest(rex::runtime::ResolveIndirectFunction(fn), ctx, base);
  }
  __imp__sub_822E9A40(ctx, base);
  __imp__sub_822E9AD8(ctx, base);
  ctx.r3.u64 = saved;
  __imp__sub_822E88A0(ctx, base);
  ctx.lr = lr;
}

// prototype-nx (2026-12-11, r113) - the endless loading screen (r112 at stock clocks: run280, run284, run289 and two of
// the user's loads; r110 at 1428 MHz on 12-10).
//
// THE GAME
//   The engine's stream requests: the file thread (sub_82AEB6F8) hands a request to a stream (sub_82AE5E88: under the
//   stream's lock at +12, [+112] = 1 "pending", [+116] = the request, then it wakes the stream's servicer) and waits on
//   its semaphore +248. The servicer, sub_82AE6210, under the lock: [+112] == 1 and [+121] == 0 ("not busy") -> [+121] = 1,
//   lock left, the request run, then sub_82AE5DC0 (under the lock [+112] = [+116] = 0, lock left, the file thread woken
//   through sub_82AEB588) and only THEN, with no lock, [+121] = 0.
//   Between the wake and that store the file thread hands the next request over and wakes the servicer, which finds the
//   stream still "busy" and goes back to sleep: the request is never run, the file thread waits forever, the loader stops
//   right after the audio banks and the loading screen keeps coming (the 360 never ran the woken thread inside those few
//   instructions; LTO + PGO, or a faster CPU, does).
//
// THE FIX
//   Called from sub_82AE6210 (return address 0x82AE63B8), sub_82AE5DC0 clears [+121] together with [+112] and [+116],
//   under the same lock and before it wakes the file thread. [+112] is cleared in the same section, so no servicer can
//   start the same request twice. Off with prototype_fix_stream_busy = false.
REXCVAR_DEFINE_BOOL(prototype_fix_stream_busy, true, "Prototype/Fixes",
                    "Stream requests: clear the stream's busy byte inside its lock before waking the file thread (the "
                    "endless loading screen of 12-10 / 12-11). false: as the game (the busy byte cleared after the wake)")
    .lifecycle(rex::cvar::Lifecycle::kInitOnly);
extern "C" bool prototype_fix_stream_busy_on() {
  static const bool on = REXCVAR_GET(prototype_fix_stream_busy);
  return on;
}
REX_EXTERN(__imp__sub_82AE5DC0);
REX_EXTERN(__imp__sub_82AEB588);
namespace {
std::atomic<uint32_t> g_stream_busy_fixed{0};
void CallVirtualAt(PPCContext& ctx, uint8_t* base, uint32_t obj, uint32_t slot) {
  const uint32_t fn = LoadBe32(base, LoadBe32(base, obj) + slot);
  ctx.r3.u64 = obj;
  rex::ppc::CallGuest(rex::runtime::ResolveIndirectFunction(fn), ctx, base);
}
}  // namespace
// The end of a request run by sub_82AE6210 (its recompiled code reaches it through the hook below, its hot copy
// app/generated/hot/n_82AE6210.h directly).
void prototype_stream_done(PPCContext& ctx, uint8_t* base) {
  const uint32_t lr = uint32_t(ctx.lr);
  if (!prototype_fix_stream_busy_on() || lr != 0x82AE63B8) {
    static std::atomic<uint32_t> other{0};
    if (other.fetch_add(1) == 0)
      REXLOG_INFO("[prototype_fix_stream_busy] a request ended by another path (lr {:08X}): as the game (#1)", lr);
    __imp__sub_82AE5DC0(ctx, base);
    return;
  }
  const uint32_t stream = ctx.r3.u32, result = ctx.r4.u32;
  const uint32_t lock = stream + 12;
  CallVirtualAt(ctx, base, lock, 0);  // the stream's lock
  base[stream + 112] = 0;
  StoreBe32(base, stream + 116, 0);
  base[stream + 121] = 0;  // the game clears it after the wake (sub_82AE6210 at 0x82AE63B8)
  CallVirtualAt(ctx, base, lock, 4);  // left
  const uint32_t n = g_stream_busy_fixed.fetch_add(1) + 1;
  if (n == 1)
    REXLOG_INFO("[prototype_fix_stream_busy] stream requests: busy byte cleared inside the lock before the wake (#1)");
  ctx.r3.u64 = LoadBe32(base, stream + 212);
  ctx.r4.u64 = result;
  ctx.lr = 0x82AE5E18;
  __imp__sub_82AEB588(ctx, base);
  ctx.lr = lr;
}
REX_HOOK_RAW(sub_82AE5DC0) { prototype_stream_done(ctx, base); }

// prototype-nx (2026-12-11, r114) - the frozen picture (the user's session 16:36:50, r113b; stall dumps in
// out/switch_logs/user1637).
//
// THE GAME
//   Main XThread found a resource not ready, posted message 4 to main's queue (sub_822E9760 -> sub_8226D038) and parked
//   until main answers. main took the message in its loop (sub_8226DD70 -> sub_822E9A40 -> sub_822BE0D0 ->
//   sub_8265F6D8 -> sub_827E35D0) and blocked entering CS 0x82DC99D0 (the lock guard sub_8226D658's section), held by a
//   thread that cannot let it go until main answers: no frame came again, the audio kept going.
//
// THE FIX
//   main's contended enters do not block on the full waiter: main polls the section (try-take, 50 us sleeps for 2 ms,
//   then 500 us) and, when the section's owner is parked waiting on main's reply (its record in main's queue), the owner
//   cannot run again until main answers, as in the game's coroutine mode (one of the two at a time): main borrows the
//   section (owner and recursion kept, main the owner, the lock count one deeper as a nested enter) and, at main's last
//   leave, gives it back to the owner as it was, with no wake. One log line names the owner each time (powers of two).
//   Other threads: unchanged. Off with prototype_fix_cs_borrow = false.
REXCVAR_DEFINE_BOOL(prototype_fix_cs_borrow, true, "Prototype/Fixes",
                    "main's contended critical section enters poll instead of blocking, and borrow the section when "
                    "its owner is parked waiting on main's reply (the frozen picture of 2026-12-11: CS 0x82DC99D0)")
    .lifecycle(rex::cvar::Lifecycle::kInitOnly);

extern "C" {
extern bool (*g_rex_critsec_before_block)(void* cs, uint32_t cur_thread);
extern bool (*g_rex_critsec_lent_leave)(void* cs);
extern volatile unsigned char g_rex_critsec_lent;
}

namespace {
// The 360's X_RTL_CRITICAL_SECTION: +0x10 lock count (host order, -1 free), +0x14 recursion (BE), +0x18 owner (BE).
struct Lent {
  void* cs = nullptr;
  uint32_t borrower = 0, owner = 0, recursion = 0;
};
Lent g_lent[4];  // main's only: one thread touches it
std::atomic<uint32_t> g_borrows{0}, g_main_polls{0};

uint32_t HostBe32(const void* p) {
  uint32_t v;
  std::memcpy(&v, p, 4);
  return __builtin_bswap32(v);
}
void HostStoreBe32(void* p, uint32_t v) {
  v = __builtin_bswap32(v);
  std::memcpy(p, &v, 4);
}

bool MainBeforeBlock(void* cs, uint32_t cur_thread) {
  if (!t_queue_consumer) return false;
  static const bool on = REXCVAR_GET(prototype_fix_cs_borrow);
  if (!on) return false;
  auto* ks = rex::system::kernel_state();
  if (!ks) return false;
  uint8_t* base = ks->memory()->virtual_membase();
  const uint32_t va = uint32_t(static_cast<uint8_t*>(cs) - base);
  auto* bytes = static_cast<uint8_t*>(cs);
  auto* lock_count = reinterpret_cast<int32_t*>(bytes + 0x10);
  const auto t0 = std::chrono::steady_clock::now();
  for (uint32_t look = 0;; look++) {
    int32_t expected = -1;
    if (__atomic_load_n(lock_count, __ATOMIC_ACQUIRE) == -1 &&
        __atomic_compare_exchange_n(lock_count, &expected, 0, false, __ATOMIC_ACQ_REL, __ATOMIC_ACQUIRE)) {
      HostStoreBe32(bytes + 0x18, cur_thread);
      HostStoreBe32(bytes + 0x14, 1);
      return true;
    }
    if (look % 4 == 0 && WhoIsParkedOnMain(base, va) == Parked::kOwner) {
      Lent* slot = nullptr;
      for (Lent& l : g_lent)
        if (!l.cs) {
          slot = &l;
          break;
        }
      if (!slot) break;  // four lent already (never seen): the full waiter, as before
      slot->cs = cs;
      slot->borrower = cur_thread;
      slot->owner = HostBe32(bytes + 0x18);
      slot->recursion = HostBe32(bytes + 0x14);
      __atomic_add_fetch(lock_count, 1, __ATOMIC_ACQ_REL);
      HostStoreBe32(bytes + 0x18, cur_thread);
      HostStoreBe32(bytes + 0x14, 1);
      g_rex_critsec_lent = 1;
      const uint32_t n = g_borrows.fetch_add(1) + 1;
      if (n <= 8 || (n & (n - 1)) == 0)
        REXLOG_INFO("[prototype_fix_cs_borrow] main borrowed CS {:08X} from its owner KTHREAD {:08X} (recursion {}), "
                    "parked on main's reply, after {:.1f} ms (#{})",
                    va, slot->owner, slot->recursion,
                    std::chrono::duration<double, std::milli>(std::chrono::steady_clock::now() - t0).count(), n);
      return true;
    }
    if (look == 0) {
      const uint32_t n = g_main_polls.fetch_add(1) + 1;
      if (n == 1)
        REXLOG_INFO("[prototype_fix_cs_borrow] main's contended enters poll (first: CS {:08X})", va);
    }
    std::this_thread::sleep_for(std::chrono::microseconds(look < 40 ? 50 : 500));
  }
  return false;
}

bool MainLentLeave(void* cs) {
  if (!t_queue_consumer) return false;  // main's leaves only (the owner's own leave never gives back)
  for (Lent& l : g_lent) {
    if (l.cs != cs) continue;
    auto* bytes = static_cast<uint8_t*>(cs);
    if (HostBe32(bytes + 0x18) != l.borrower) return false;
    HostStoreBe32(bytes + 0x14, l.recursion);
    HostStoreBe32(bytes + 0x18, l.owner);
    __atomic_sub_fetch(reinterpret_cast<int32_t*>(bytes + 0x10), 1, __ATOMIC_ACQ_REL);
    l = Lent{};
    bool any = false;
    for (const Lent& o : g_lent) any |= o.cs != nullptr;
    if (!any) g_rex_critsec_lent = 0;
    return true;
  }
  return false;
}

struct InstallCsBorrow {
  InstallCsBorrow() {
    g_rex_critsec_before_block = &MainBeforeBlock;
    g_rex_critsec_lent_leave = &MainLentLeave;
  }
} g_install_cs_borrow;
}  // namespace
