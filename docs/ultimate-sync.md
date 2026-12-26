# Syncs with the ultimate base

LAST: 5c5e409a (renut_nx_ultimate_base, 2026-12-21)

## 2026-12-26: port 736 (8ebba818) -> 5c5e409a

All 37 commits of the range (ports 737-987, uam patch 19, the LSFG work, the memory predictor, the natives library,
pull requests 4 and 5 with the ts and clkrst session leaks), merged file by file against the version each file of this
port came from.

### Conflicts

20 files had both the port's and the base's changes on the same lines. In each, both were kept; the port's own values
stay where the base has another game's (name, author, version, title, hook addresses, menu texts).

- `app/CMakeLists.txt`, `app/cmake/banjo_renut_gpu.cmake`: the port's options and settings, the base's new sources.
- `app/src/game_menu.cpp`, `game_menu_text.h`: the port's rows, and the base's frame cap steps (port 731: 30 to 60 in
  steps of 5, Off).
- `lsfg_present.cpp`, `render_thread.cpp`, `banjo_renut_tuning.cpp`, `draw.cpp`, `command_buffers.cpp`, `resource.cpp`,
  `resources.h`, `banjo_hot_guest.cpp`, `banjo_hand_natives.h`, `profiler.cpp`, `dlc_install.cpp`,
  `rectangle_list_gs.hlsl`, `plume_deko3d.cpp`, `plume_deko3d_commands.cpp`, `shader_recompiler.cpp`, `wait_registry.h`.
- `prototype_thunks.{cpp,inc}` were this port's first form of the base's `renut_branch_thunks.{cpp,inc}` (port 688):
  removed for the base's.

### Fixed here

- **The built-in settings were never read.** `app/prototype_switch_defaults.toml` set `banjo_deko3d_gpr32` twice. A key
  set twice is a TOML error, and the runtime then drops the whole file; the error came before the log opened. A console
  log of 1.2.1 shows it (`renut_gpu_backend = "d3d12" needs Vulkan`, the texture reserve at 192 MB, not 384). 58 of the
  241 settings differ from the code's defaults, `dishonored_renut_lockfree_queue` (off here for its freezes) and
  `thread_semaphore_wake_one` among them. The first line is out (`true`; the later one, `false`, is kept), the configure
  stops on a key set twice, and `LoadConfigString` reports a file it cannot read (stderr, and the log once it opens).
  Picture, speed and logging can change with this: they are the file's now.
- **sub_8267D740's ring crash fix** was an edit of generated code. `tools/prototype_gen_patches.py` makes it now, from
  `tools/post_codegen.py`, so a new code generation keeps it.
- **The port's own natives call the game through `RexGuestCall`** (game-code idea 267 keeps the guest registers' address
  in x27). `REX_EXTERN` does it by itself; the eleven calls by address in `prototype_natives.cpp` and
  `prototype_coroutine_yield.cpp` did not, and would have entered the game with a wrong x27: `rex::ppc::CallGuest` now.
- `input_switch_handheld_last` was in the input driver twice (the port's, and the base's port 748 made from it): the
  base's is kept.
- **The base's port 415 fields are left out** of `guest/resources.h`: this port's `x360_tail` holds the declaration's
  guest record already, and with both the record was there twice.
- **The embedded shader files build with LTO.** `.incbin` takes a path relative to `app/`, given with `-Wa,-I`; an LTO
  link assembles again without it and stops ("file not found: out/renut_switch/deko3d_glsl.bin"). The two sources that
  embed them are compiled with `-fno-lto` (`app/cmake/banjo_renut_gpu.cmake`). A fault of the base's too.

### The memory leak

A 43 minute console session of 1.2.1 lost about 340 KB/s of the CPU heap (about 950 MB) and then ended in a deko3d
abort. The code that leaks is not identified. The session ran without the built-in settings (above), which may or may
not be the cause. `-DPROTOTYPE_HEAP_TRACE=ON` builds an NRO that logs the heap's growth by caller (`[heap trace]` lines)
to find it.

### The shader cache must be made again

The sync brings the base's uam (patches 9 to 14) and new shader text. The port had kept the cache tag `uam110-sw8-bnx4`
because its uam had no patch 14; it has it now, so the tag is the base's `bnx7`. With the old tag the console kept
1.2.1's shaders and compiled the rest during play: 327 draws waited for a compile in 15 minutes, 36 of them in a row
(13.2 s without a new picture).

**A release needs a new `deko3d_shaders.bin` and `.idx`;** 1.2.1's is refused now, and without the new one every shader is
compiled during play. From the console's own pipeline list and log:

```
# the shaders the NRO holds: the translated ones, with tools/hand_shaders in place of the same names
cp -r out/deko3d_shaders/glsl_opt out/deko3d_shaders/glsl_ship
cp tools/hand_shaders/*.glsl out/deko3d_shaders/glsl_ship/
python tools/deko3d_variant_cache.py --generic --glsl out/deko3d_shaders/glsl_ship --list <pipeline_list.bin> --raw-inputs <pipeline_list.bin> --runtime-log <renut_NNN.log>
python tools/deko3d_cache_index.py out/deko3d_shaders/deko3d_shaders.bin
```

`--raw-inputs` is needed: without it 215 of the 391 variants its log names are missing, with it 52, which the log adds.

`--glsl` is needed too: `deko3d_shader_package.py` puts the 14 hand-written shaders of `tools/hand_shaders` into the NRO,
the cache tool's default folder has the translated ones. The first cache of this sync was made without it, so the console
compiled those 14 during play. If the tool prints "without their GLSL (another shader package)", the folder is wrong.

### Keys

None turned on. `banjo_display_sync_no_late_snap_multi` stays on in this port (its own console run, port 677; off in the
base).

### Checks

- The Switch NRO (`switch-pgo-use`: LTO, PGO, shaders embedded) links: 100,616,395 bytes. 909 shaders, 0 failed.
- `fixed_ctx_check.py`: 54,012 game functions, none changes x27, no host function calls the game without `RexGuestCall`.
- `hook_bypass_check.py`: 365 hooked addresses, 0 bypassed. `switch_check.py`: 0 tables truncated, wrong or missed; one odd
  shape (0x827C32D0, generated as an indirect jump) not traced by hand.
- C++ tests: 94 pass. Python tests: `fnv_v11_ports`, `prefetch_ab` and `localize_batch1` fail, on the untouched base
  too; `peer_round_1212`, `port_natives` and `switch_hot_bulk_pgo` fail here because they expect the base's sample game.
- **`pgo_profile_check.py` fails: the profile is older than this sync.** Of draw.cpp's 1161 functions 912 changed since
  the training and 75 are not in it (textures.cpp 134 and 18 of 349, queued.cpp 172 and 35 of 182). Those are built
  without their counts, so the renderer may be slower than it could be: train again (docs/building.md, section 4).
- **One 15 minute console session** (handheld, frame generation on), before the shader cache fix above: no crash. The free
  memory fell from 1783 MB to 1631 once loaded and stood at 1493-1600 after it. Speed was not compared: another crowd
  density, other places, shaders compiled during play.
- **A second one of 14 minutes** (crowd density 25 %), with a new shader cache: no crash, "smooth" to the player. 70 draws
  waited for a compile (327 in the first): 11 on the hand-written shaders above, 59 on vertex shader variants no list
  had, most of them in one stretch of 90 seconds with pauses of up to 3.4 s. The next cache holds all of them; a place
  nobody has played yet can still compile.
- **A third one of 35 minutes** (3 of them asleep or at HOME; crowd density 25 to 100 %), with that cache: no crash. None of
  the 129 variants the console compiled was in the cache: new places. 65 draws waited, the longest pause 4.8 s. The
  release's cache has these too; that last file has not been played.
- **The leak is not shown to be fixed.** At 14 minutes the third session had 865 MB of heap free, 1.2.1 had 843 at 13. The
  log names no free memory after that; the governor's low mark (256 MB) was not reached in 32 minutes awake, 1.2.1
  reached it at 36 and ended at 46.
