<h1 align=center>Blacklight ReSwitch</h1>

<p align=center>A native Nintendo Switch port of <b>Prototype</b> (Xbox 360): the game's executable statically
recompiled, drawn natively with deko3d, with LSFG frame generation.</p>

> [!IMPORTANT]
> This repository holds no game files. The ready-made NRO and shader cache are in [Releases](https://github.com/lemasterxar5/blacklight_reswitch/releases);
> to install or build it you need your own legal copy of Prototype for the Xbox 360.

## What it is

- **CPU:** the game's `default.xex` is recompiled from PowerPC to native ARM64 code with [rexglue](sdk/). It is not an
  emulator: the game runs as a native Switch program. Some of its hottest functions (the crowd's skinning, the constant
  lists and others) are rewritten by hand for speed.
- **GPU:** the [Renut](https://github.com/masterspike52/reNut) renderer translates the game's Direct3D calls and its
  Xenos shaders to deko3d, the Switch GPU's native API. It is built on
  [renut_nx_ultimate_base](https://github.com/ChanseyIsTheBest/renut_nx_ultimate_base).
- **Faithful picture:** the picture is the Xbox 360 original's, with no graphics cut for speed.

## LSFG (frame generation)

Blacklight ReSwitch includes **LSFG** (Lossless Scaling Frame Generation) on deko3d, through
[lsfg-deko3d](app/thirdparty/lsfg-deko3d). The implementation follows [celosia nx](https://github.com/lemasterxar5/colosia-nx)'s.

- **How it works:** it generates one frame between every two real ones. Three modes: **30 x2** (30 real fps, 60 on
  screen), **25 x2** (25 real, 50 on screen) and **20 x2** (20 real, 40 on screen). On the Switch's 60 Hz screen the
  25 x2 and 20 x2 images last one or two refreshes, so their pace is a little less even than 30 x2's.
- **Off by default** (since 1.2.0): turn it on, pick the mode and switch between *Performance* and *Quality* in the
  [in-game menu](#in-game-menu-renut-menu) (**L + R + −**).
- **Shaders it needs:** LSFG needs a shader cache made from **your own copy of `Lossless.dll`** (Lossless Scaling),
  in `sdmc:/switch/prototype-nx/lsfg/Cache/`. It is not distributed here: the [installer](#installing-on-the-console)
  prepares it in your browser from your `Lossless.dll`.

## Performance at stock clocks

Measured on the console with the project's automated test: a scripted 6-minute play session, run twice. Both runs used
the same build and the same settings. LSFG does not change these figures, which count real frames only. The test plays
the Day 18 prologue, the heaviest part of the game.

| Conditions | Average fps | 1 % low |
| --- | --- | --- |
| 1.2.0's base, handheld mode, stock clocks (CPU 1020 MHz, GPU 460.8 MHz, RAM 1331 MHz), 50 % crowd density, MSAA off, 720p, four runs | **26.7 – 27.5** | **18.3 – 19.0** |
| 1.0.0, the same test with 2x MSAA and dynamic resolution 540–720p | 24.7 – 24.9 | ~14 |

- **By scene, at stock clocks:** heavy scenes average about **23 fps**; in the open world the frame rate varies
  between **26 and 30 fps**.
- **With LSFG:** the screen shows twice the real frames, up to 60 fps with the 30 fps cap.
- **Goal:** a steady 30 fps at 50 % crowd density, at stock clocks and with no graphics cuts. It is not reached yet.

## Recommended clocks

To hold 30 fps in the busiest areas:

| CPU | GPU | RAM |
| --- | --- | --- |
| **1428 MHz** | **Stock** | **1600 MHz** |

Raising the clocks needs an overclocking tool such as sys-clk. Use it at your own risk.

## In-game menu (Renut menu)

Open it with **L + R + −** (held together); **+** closes it. **Up/Down** chooses an option, **Left/Right** changes it
and **L/R** switches tabs. Changes are saved to `sdmc:/switch/prototype-nx/prototype.toml`.

- **Settings:** the options below.
- **Achievements:** the game's achievements and which ones are unlocked.
- **P1 / P2 Controls:** the Switch button that presses each Xbox 360 button, for each player, with a reset to defaults.

### Resolution

| Mode | Default | Fixed choices | Dynamic resolution (off by default) |
| --- | --- | --- | --- |
| **Handheld** | **1280×720**, fixed | 960×540, 1024×576, 1088×612, 1152×648, 1216×684, 1280×720 | 540–720 lines |
| **Docked** | **1707×960**, fixed | 1280×720, 1408×792, 1536×864, 1600×900, 1664×936, 1707×960, 1728×972, 1792×1008, 1920×1080 | 720–1080 lines |

The resolution is that of the game's 3D image. The HUD and text stay sharp: docked, they are drawn at 1080p. With
dynamic resolution on, the 3D image goes lower while the GPU is busy and back up when it is not.

### Settings

| Option | What it does | Default |
| --- | --- | --- |
| Language \* | The game's language. *System* follows the console's language; a language the game does not have shows English. The menu uses the same language. | System |
| Framerate cap | 30 fps keeps a steady pace; 50 fps is smoother but a little uneven on a 60 Hz screen; 60 fps lets the game go faster where it can; Off: no cap. With LSFG on, the game is held at 30 real fps anyway. | Off |
| Fixed handheld resolution | The size of the 3D image in handheld mode while handheld dynamic resolution is off. Lower is faster. | 1280×720 |
| Handheld dynamic resolution | On: the 3D image in handheld mode goes between 540 and 720 lines, lower while the GPU is busy. | Off |
| Fixed docked resolution | The size of the 3D image on the TV while docked dynamic resolution is off. Lower is faster. | 1707×960 |
| Docked dynamic resolution | On: the 3D image on the TV goes between 720 and 1080 lines, lower while the GPU is busy. | Off |
| Upscaling | How the 3D image is scaled to the screen when it is drawn below the screen's resolution. Bilinear: the cheapest, softer. Bicubic: sharper, a little more GPU work. | Bilinear |
| Crowd and traffic density | Pedestrians and cars on screen, in percent of the game's own (100 %, 75 %, 50 %, 25 %). Fewer means less to draw and simulate and more frames per second; 100 % is as on the Xbox 360. Changes at once. | 50 % |
| Frame generation (LSFG) | One generated frame between each two real ones: twice the frames on screen. 30 x2: the game held at 30 real fps (60 on screen); 25 x2: 25 real (50 on screen); 20 x2: 20 real (40 on screen). Paused while the menu is open. Off: real frames only. | Off |
| LSFG quality | The network that makes the generated frames. Performance: the light one, less GPU work. Quality: the full one, a cleaner picture in motion, more GPU work. | Performance |
| Rumble | Controller vibration. | On |
| SMAA | Edge smoothing applied to the 3D image after the game draws it, before the HUD (costs a little GPU time). | Off |
| MSAA | The game's own edge smoothing (Off, 2x, 4x): smoother edges, lower frame rate (4x is about 9 % slower than Off). | Off |
| 4-core mode \* | The game uses all four CPU cores when started from its [forwarder](#installing-on-the-console). Highly recommended: off is much slower. | On |
| Xbox button layout | Face buttons by position, as on an Xbox 360 pad (the bottom button is A). Off: by letter (the Switch's A is A). | Off |
| Joy-Con sideways | Single Joy-Cons are held sideways, one per player. | On |
| Joy-Con sideways stick | A sideways Joy-Con's stick is turned to match the grip. | On |
| Menu buttons | The buttons that open this menu: A+B+X+Y+L+R, L+R+(−), L+R+(+), ZL+ZR+(−) or both sticks. | L+R+(−) |
| Menu colour | The menu's colour: green, yellow, red, blue, purple, pink, orange, white or rainbow. | Green |
| Menu font | The menu's font: the console's own, a pixel font, Roboto, Karla or Cousine. | System |
| Background opacity | How solid the black behind the menu is (0–100 %). Lower lets the game show through. | 80 % |

\* Takes effect at the next start of the game. The resolution, dynamic resolution and MSAA options apply when the menu
closes; the rest change at once.

The [performance figures](#performance-at-stock-clocks) above were measured with 2x MSAA and handheld dynamic
resolution on, not with these defaults.

## What's new in 1.3.0

- **Renut base 987:** the port is level with the ultimate base at 5c5e409a (docs/ultimate-sync.md).
- **Built-in settings read again:** a setting written twice made 1.2.1 ignore the whole built-in settings file.
- **Session leaks fixed:** the base's fixes for the `ts` and `clkrst` system sessions.
- **New shader cache:** `renut.nro` and both `deko3d_shaders` files must be updated together. With an older cache every
  shader is compiled during play, which stutters. A place not played before can still stutter once.
- **Known problem:** the crash after about 40 minutes of play (memory running out) is not confirmed fixed.

## What's new in 1.2.1

- **Frozen picture fixed:** one of the game's threads could wait for another's reply while that one, serving the
  request, waited for a lock the first held; the picture stopped for good (the sound went on). The serving thread now
  borrows the lock while its holder is parked waiting on it. Option `prototype_fix_cs_borrow` (on).
- **Stream requests:** the engine's stream servicer clears its busy flag together with the request's completion, under
  the stream's lock. Option `prototype_fix_stream_busy` (on). Part of it is a patch in the generated code
  (`sub_82AE6210`, `sub_82AE4EF8`).
- **Renut base 736** and a new PGO profile.
- **LSFG:** lower latency in 25 x2 and 20 x2 (the game's own frame limiter holds the rate, `renut_lsfg_low_latency`,
  on); the LSFG cache folder is shared with other LSFG ports (`sdmc:/config/lsfg/Cache/Deko3D` first).
- **Less measuring:** the disc I/O accounting and its `[io]` report, the XMA audio cost meter and its `[xma]` report and
  the XMA frame cache report are off by default (`prototype_measurements`, false).

## What's new in 1.2.0

- **Endless loading screen fixed:** with the CPU clock raised, a cinematic or a load could stay on the loading
  screen forever (the render thread kept drawing the loading screen instead of answering the game thread). Option
  `prototype_yield_fix_answer_first` (on).
- **A crash in play fixed:** the game looked a camera node up in an 11-entry ring and, when it was missing, read the word
  past the ring's end as a node number; on the Xbox 360 that read hit mapped memory, here it crashed. Option
  `prototype_fix_8267D740` (on). The fix is a patch in the generated code (`sub_8267D740`), so a build from regenerated
  code needs it applied again.
- **No more stops to compile shaders in play:** the release's shader cache now holds the generic variants too (13,121
  in all), so draws no longer wait for a shader compile (in 1.0.0, up to 12 s of such stops in a session).
- **Renut base 662** and a new PGO profile: the render thread does the same work in less time (about 0.7 ms a frame).
- **LSFG:** off by default; new 25 x2 and 20 x2 modes.
- **Less measuring:** the renderer's periodic report (`prototype_report_seconds`, now 0 = off) and the stall watchdog
  (`banjo_stall_watch_seconds`, now 0) are off by default; the per-draw counts only that report read are not kept.

## Building

The tools and the steps are in [docs/building.md](docs/building.md): devkitPro (devkitA64, libnx, deko3d), LLVM,
CMake/Ninja and Python 3. In short:

1. Extract the disc and point `app/assets` at the folder that holds `default.xex`.
2. `tools\build_host.bat` and `tools\build_pc.bat` generate the recompiled code and translate the shaders.
3. `tools\build_switch.bat` makes the NRO.

**Icon:** the NRO uses `tools/switch/icon/prototype_icon.jpg`, which is not included because it is the game's official
artwork. Put a square 256×256 JPG of your choice there.

## Installing on the console

The **[Blacklight ReSwitch installer](https://lemasterxar5.github.io/blacklight_reswitch/)** builds the whole package
for the microSD from your own copy of the game. It runs entirely in your browser: your game is never uploaded.

1. **Choose your game:** open the installer on a computer (Chrome, Edge or Firefox) and pick your Xbox 360 disc image
   (`.iso`) or the extracted folder that holds `default.xex`. The installer checks the executable's SHA-256 and tells
   you whether your copy is supported and complete.
2. **LSFG (optional):** choose `Lossless.dll` from your own copy of Lossless Scaling (in its Steam folder). The
   installer prepares the LSFG shaders for both the Performance and the Quality mode. Skip it to play without LSFG.
3. **Create the package:**
   - **`blacklight_reswitch.zip`**, for a first install: the NRO, the precompiled shader cache (so the first run does
     not stop to compile shaders), the LSFG shaders and your game files.
   - **`blacklight_reswitch-update.zip`**, when the game is already on the microSD: only the new NRO, the shader cache
     and LSFG. Your settings and saves are kept.

   The NRO and the shader cache come from this repository's [latest release](https://github.com/lemasterxar5/blacklight_reswitch/releases/latest).
   The zip is written to disk as it is made; the full one is about 7.4 GB.
4. **Copy it to the Switch:** extract the zip to the **root** of the microSD. It creates `switch/prototype-nx/` with
   `renut.nro`, `deko3d_shaders.bin`, `lsfg/` and `game_root/`.
5. **Make the four-core forwarder (required for full speed):** in [Sphaira](https://github.com/ITotalJustice/sphaira/releases),
   create a forwarder for `sdmc:/switch/prototype-nx/renut.nro` and start the game from it.
   - The **first** launch from the forwarder writes the four-core NPDM
     (`sdmc:/atmosphere/contents/<forwarder id>/exefs/main.npdm`). Close the game and launch the forwarder **again**:
     from then on the game runs on **4 CPU cores** (0–3).
   - Started from the Homebrew Menu (title takeover, holding **R**), the game gets only the **3 cores** of a homebrew
     launch and runs noticeably slower. The performance figures above are with four cores.
   - Four-core mode is on by default; it can be turned off in the in-game menu (**L + R + −**). Keep it on.
6. **Play:** `prototype.toml`, with your options, is created at the first start.

**By hand:** download `renut.nro`, `deko3d_shaders.bin` and `deko3d_shaders.bin.idx` from the release into
`sdmc:/switch/prototype-nx/`, and copy the disc's files (without `$SystemUpdate`) to `sdmc:/switch/prototype-nx/game_root/`.

## Credits

- **[rexglue](sdk/):** the static recompilation SDK.
- **[reNut](https://github.com/masterspike52/reNut):** the original renderer.
- **[renut_nx_ultimate_base](https://github.com/ChanseyIsTheBest/renut_nx_ultimate_base):** the base this port is built
  on, which gathers the work of the Switch ports it comes from.
- **[celosia nx](https://github.com/lemasterxar5/colosia-nx) and lsfg-deko3d:** the frame generation.
- Third-party libraries and their licences are listed in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

## Licence

GPL-3.0 ([LICENSE](LICENSE)). Prototype is a trademark of its respective owners. This project is not affiliated with
or endorsed by them.
