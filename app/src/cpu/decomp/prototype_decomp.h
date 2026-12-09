// prototype-nx (2026-12-04): the shared pieces of the decompiled game code (app/src/cpu/decomp/decomp_<area>.cpp), after
// colosia-nx's game/overrides/decomp_*.cpp. Each file is one area of the game: its hot call tree written as C++ that
// does what the game does (the same memory writes in the same order, the game's callees still called through their
// recompiled or decompiled entries), a header comment saying what each function is for, and a cvar per file for A/B.
#pragma once

#include <cstdint>
#include <cstring>

#include <rex/cvar.h>
#include <rex/hook.h>
#include <rex/logging.h>
#include <rex/ppc.h>

namespace prototype_decomp {

// Guest memory (big-endian).
[[gnu::always_inline]] inline uint32_t L32(const uint8_t* b, uint32_t a) {
  uint32_t v;
  std::memcpy(&v, b + a, 4);
  return __builtin_bswap32(v);
}
[[gnu::always_inline]] inline void S32(uint8_t* b, uint32_t a, uint32_t v) {
  v = __builtin_bswap32(v);
  std::memcpy(b + a, &v, 4);
}
[[gnu::always_inline]] inline uint64_t L64(const uint8_t* b, uint32_t a) {
  uint64_t v;
  std::memcpy(&v, b + a, 8);
  return __builtin_bswap64(v);
}
[[gnu::always_inline]] inline void S64(uint8_t* b, uint32_t a, uint64_t v) {
  v = __builtin_bswap64(v);
  std::memcpy(b + a, &v, 8);
}

// A virtual call's target from the function table the recompiled code reads (no lock); ResolveIndirectFunction
// outside the code range or for an empty slot. The same function either way.
inline PPCFunc* Indirect(uint8_t* base, uint32_t target) {
  constexpr uint64_t kImageBase = 0x82000000ull, kImageSize = 0xE60000ull, kCodeBase = 0x82230000ull,
                     kCodeSize = 0x987124ull, kThunkReserve = 0x10000ull;
  if (uint32_t(target - uint32_t(kCodeBase)) < kCodeSize + kThunkReserve) {
    if (PPCFunc* f = *reinterpret_cast<PPCFunc**>(base + kImageBase + kImageSize +
                                                   uint64_t(uint32_t(target - uint32_t(kCodeBase))) * 2)) {
      return f;
    }
  }
  return rex::runtime::ResolveIndirectFunction(target);
}

// A guest stack frame of 'size' bytes (the back chain written, as stwu does); restores r1 when it goes.
struct Frame {
  PPCContext& ctx;
  uint32_t sp, at;
  Frame(PPCContext& c, uint8_t* base, uint32_t size) : ctx(c), sp(c.r1.u32), at(c.r1.u32 - size) {
    S32(base, at, sp);
    ctx.r1.u64 = at;
  }
  ~Frame() { ctx.r1.u64 = sp; }
};

}  // namespace prototype_decomp
