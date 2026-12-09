<h1 align=center>Blacklight ReSwitch</h1>

<p align=center>A native Nintendo Switch port of <b>Prototype</b> (Xbox 360): the game's executable statically
recompiled, drawn natively with deko3d, with LSFG frame generation.</p>

> [!IMPORTANT]
> This repository holds source code only: no game files, no NRO and no code generated from the game's executable.
> To build it you need your own legal copy of Prototype for the Xbox 360.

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

- **How it works:** it generates one frame between every two real ones. With the game capped at 30 real fps, the
  screen shows 60.
- **Turning it on:** from the in-game menu, opened with **L + R + −**. It is switched on there, and you choose between
  the *Performance* and *Quality* modes.
- **Shaders it needs:** LSFG needs a shader cache made from **your own copy of `Lossless.dll`** (Lossless Scaling),
  prepared on the PC and copied to `sdmc:/switch/prototype-nx/lsfg/Cache/`. It is not distributed here.

## Performance at stock clocks

Measured on the console with the project's automated test: a scripted 6-minute play session, run twice. Both runs used
the same build and the same settings. LSFG does not change these figures, which count real frames only.

| Conditions | Average fps | 1 % low |
| --- | --- | --- |
| Handheld mode, stock clocks (CPU 1020 MHz, GPU 460.8 MHz, RAM 1331 MHz), 50 % crowd density, 2x MSAA, dynamic resolution 540–720p | **24.7 – 24.9** | ~14 |

- **With LSFG:** the screen shows twice the real frames, up to 60 fps with the 30 fps cap.
- **Goal:** a steady 30 fps at 50 % crowd density, at stock clocks and with no graphics cuts. It is not reached yet.

## Recommended clocks

To hold 30 fps in the busiest areas:

| CPU | GPU | RAM |
| --- | --- | --- |
| **1428 MHz** | **Stock** | **1600 MHz** |

Raising the clocks needs an overclocking tool such as sys-clk. Use it at your own risk.

## Building

The tools and the steps are in [docs/building.md](docs/building.md): devkitPro (devkitA64, libnx, deko3d), LLVM,
CMake/Ninja and Python 3. In short:

1. Extract the disc and point `app/assets` at the folder that holds `default.xex`.
2. `tools\build_host.bat` and `tools\build_pc.bat` generate the recompiled code and translate the shaders.
3. `tools\build_switch.bat` makes the NRO.

**Icon:** the NRO uses `tools/switch/icon/prototype_icon.jpg`, which is not included because it is the game's official
artwork. Put a square 256×256 JPG of your choice there.

## Installing on the console

- Copy the NRO and `prototype.toml` to `sdmc:/switch/prototype-nx/`.
- Copy the disc's files to `sdmc:/switch/prototype-nx/game_root/`.
- Optional: the LSFG cache, as described above.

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
