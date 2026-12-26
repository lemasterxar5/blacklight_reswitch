// prototype-nx (2026-12-26): which caller holds the console's heap. A session of 2026-12-15 (1.2.1) lost about 340 KB of
// heap a second for 43 minutes and then aborted with none left; the logs give the total only. This build form
// (-DPROTOTYPE_HEAP_TRACE=ON, a test build, never a release) records every live block of newlib's heap by its caller's
// return address and its size, and logs every 60 s the callers whose live bytes grew the most since the first report:
//   [heap trace] +12.3 MB in 4012 blocks of 3216 bytes, image+0x1234567 (live 13.0 MB)
// image+0x... is an offset for addr2line on the build's own ELF.
//
// newlib's _malloc_r, _free_r, _realloc_r, _calloc_r and _memalign_r are wrapped at the link (--wrap), which reaches the
// C library's own calls between its files as well. The tables are static and are touched under malloc's own lock (a
// recursive one). The small-block arena stays off in this form (blur_small_alloc.cpp), or its blocks would be unseen.
// Not compiled with LTO: --wrap needs ordinary definitions.
#if defined(__SWITCH__) && defined(PROTOTYPE_HEAP_TRACE)

#include <rex/logging.h>

#include <switch.h>
#include <malloc.h>
#include <sys/reent.h>

#include <algorithm>
#include <cstdint>
#include <cstring>
#include <thread>

extern "C" {
extern char _start;
void* __real__malloc_r(struct _reent*, size_t);
void __real__free_r(struct _reent*, void*);
void* __real__realloc_r(struct _reent*, void*, size_t);
void* __real__calloc_r(struct _reent*, size_t, size_t);
void* __real__memalign_r(struct _reent*, size_t, size_t);
int __real_posix_memalign(void**, size_t, size_t);
}

namespace {

struct Site {
  uintptr_t ra;
  uint32_t size;   // the block's exact size up to 64 KB, a power of two above
  uint32_t count;
  uint64_t bytes;
  uint64_t first;  // the live bytes at the first report
};
struct Block {
  uintptr_t p;     // 0: empty
  uint32_t size;
  uint32_t site;
};
constexpr uint32_t kSites = 1u << 14;
constexpr uint32_t kBlocks = 1u << 20;  // 16 MB
Site g_site[kSites];
Block g_block[kBlocks];
uint32_t g_blocks = 0, g_sites = 0;
uint64_t g_untracked = 0;

inline uint32_t HashBlock(uintptr_t p) { return uint32_t((uint64_t(p >> 4) * 0x9E3779B97F4A7C15ull) >> 44); }
static_assert(kBlocks == 1u << 20);

uint32_t SiteOf(uintptr_t ra, size_t n) {
  uint32_t size = uint32_t(std::min<size_t>(n, 0x80000000u));
  if (size > 65536) size = 1u << (31 - __builtin_clz(size));
  uint32_t h = uint32_t(((uint64_t(ra) ^ (uint64_t(size) << 32)) * 0x9E3779B97F4A7C15ull) >> 50);
  for (uint32_t k = 0; k < kSites - 1; ++k, h = (h + 1) & (kSites - 1)) {
    Site& s = g_site[h];
    if (!s.ra) {
      if (g_sites > kSites * 3 / 4) return ~0u;
      ++g_sites;
      s.ra = ra;
      s.size = size;
    }
    if (s.ra == ra && s.size == size) return h;
  }
  return ~0u;
}

// The caller holds malloc's lock in the three below.
bool Erase(uintptr_t p, Block* was = nullptr) {
  uint32_t i = HashBlock(p);
  while (g_block[i].p != p) {
    if (!g_block[i].p) return false;
    i = (i + 1) & (kBlocks - 1);
  }
  if (was) *was = g_block[i];
  Site& s = g_site[g_block[i].site];
  --s.count;
  s.bytes -= g_block[i].size;
  --g_blocks;
  // Linear probing without tombstones: later entries of the run move back.
  for (uint32_t j = (i + 1) & (kBlocks - 1); g_block[j].p; j = (j + 1) & (kBlocks - 1)) {
    const uint32_t home = HashBlock(g_block[j].p);
    if (((j - home) & (kBlocks - 1)) >= ((j - i) & (kBlocks - 1))) {
      g_block[i] = g_block[j];
      i = j;
    }
  }
  g_block[i].p = 0;
  return true;
}
void Insert(void* ptr, size_t n, uint32_t site) {
  const uintptr_t p = reinterpret_cast<uintptr_t>(ptr);
  Erase(p);  // memalign's inner malloc recorded it already
  if (site == ~0u || g_blocks > kBlocks / 4 * 3) {
    g_untracked += n;
    return;
  }
  uint32_t i = HashBlock(p);
  while (g_block[i].p) i = (i + 1) & (kBlocks - 1);
  const uint32_t size = uint32_t(std::min<size_t>(n, 0xFFFFFFFFu));
  g_block[i] = {p, size, site};
  ++g_blocks;
  g_site[site].bytes += size;
  ++g_site[site].count;
}
void Note(void* p, size_t n, uintptr_t ra) {
  if (p) Insert(p, n, SiteOf(ra, n));
}

thread_local uintptr_t t_site = 0;  // set by the callers in between (operator new, posix_memalign)
inline uintptr_t Ra(void* ra) { return t_site ? t_site : reinterpret_cast<uintptr_t>(ra); }

struct Lock {
  struct _reent* r;
  explicit Lock(struct _reent* r_) : r(r_) { __malloc_lock(r); }
  ~Lock() { __malloc_unlock(r); }
};

void Report(int minute) {
  constexpr int kTop = 24;
  struct Row {
    Site s;
    int64_t grew;
  } top[kTop];
  int rows = 0;
  uint64_t live = 0, untracked;
  uint32_t blocks, sites;
  {
    Lock lock(_REENT);
    blocks = g_blocks;
    sites = g_sites;
    untracked = g_untracked;
    for (Site& s : g_site) {
      if (!s.ra) continue;
      live += s.bytes;
      if (minute == 1) s.first = s.bytes;
      const int64_t grew = minute == 1 ? int64_t(s.bytes) : int64_t(s.bytes) - int64_t(s.first);
      if (grew <= 0) continue;
      int at = rows;
      while (at > 0 && top[at - 1].grew < grew) --at;
      if (at >= kTop) continue;
      if (rows < kTop) ++rows;
      for (int k = rows - 1; k > at; --k) top[k] = top[k - 1];
      top[at] = {s, grew};
    }
  }
  REXLOG_INFO("[heap trace] minute {}: {:.1f} MB live in {} blocks, {} callers; not recorded {:.1f} MB; {}", minute,
              double(live) / 1048576.0, blocks, sites, double(untracked) / 1048576.0,
              minute == 1 ? "the largest:" : "the most grown since minute 1:");
  for (int i = 0; i < rows; ++i)
    REXLOG_INFO("[heap trace] {:+.2f} MB, blocks of {} bytes, {} live ({:.2f} MB), image+0x{:X}",
                double(top[i].grew) / 1048576.0, top[i].s.size, top[i].s.count, double(top[i].s.bytes) / 1048576.0,
                uint64_t(top[i].s.ra - reinterpret_cast<uintptr_t>(&_start)));
}

}  // namespace

// The caller of operator new (blur_small_alloc.cpp) names its own caller around the malloc. Returns what was there.
uintptr_t PrototypeHeapTraceSite(uintptr_t ra) {
  const uintptr_t was = t_site;
  t_site = ra;
  return was;
}

void PrototypeHeapTraceStart() {
  REXLOG_INFO("[heap trace] on: a test build, slower than a release; a report every 60 s");
  new std::thread([] {  // kept: devkitA64's std::thread has no detach
    for (int minute = 1;; ++minute) {
      svcSleepThread(60'000'000'000ll);
      Report(minute);
    }
  });
}

extern "C" {
void* __wrap__malloc_r(struct _reent* r, size_t n) {
  const uintptr_t ra = Ra(__builtin_return_address(0));
  Lock lock(r);
  void* p = __real__malloc_r(r, n);
  Note(p, n, ra);
  return p;
}
void __wrap__free_r(struct _reent* r, void* p) {
  if (!p) return;
  Lock lock(r);
  Erase(reinterpret_cast<uintptr_t>(p));
  __real__free_r(r, p);
}
void* __wrap__calloc_r(struct _reent* r, size_t a, size_t b) {
  const uintptr_t ra = Ra(__builtin_return_address(0));
  Lock lock(r);
  void* p = __real__calloc_r(r, a, b);
  Note(p, a * b, ra);
  return p;
}
void* __wrap__memalign_r(struct _reent* r, size_t align, size_t n) {
  const uintptr_t ra = Ra(__builtin_return_address(0));
  Lock lock(r);
  void* p = __real__memalign_r(r, align, n);
  Note(p, n, ra);
  return p;
}
void* __wrap__realloc_r(struct _reent* r, void* old, size_t n) {
  const uintptr_t ra = Ra(__builtin_return_address(0));
  Lock lock(r);
  Block was{};
  const bool had = old && Erase(reinterpret_cast<uintptr_t>(old), &was);
  void* p = __real__realloc_r(r, old, n);
  if (p) Note(p, n, ra);
  else if (had && n) Insert(old, was.size, was.site);  // failed: the old block lives on
  return p;
}
int __wrap_posix_memalign(void** out, size_t align, size_t n) {
  const uintptr_t was = t_site;
  if (!was) t_site = reinterpret_cast<uintptr_t>(__builtin_return_address(0));
  const int result = __real_posix_memalign(out, align, n);
  t_site = was;
  return result;
}
}

#endif
