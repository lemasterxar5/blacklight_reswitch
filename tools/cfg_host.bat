@echo off
rem prototype-nx: the host SDK (rexglue.exe) from this port's sdk/ into out/host; its tools land in sdk/out/win-amd64.
call "%~dp0pc_env.bat" || exit /b 1
cmake -S "%~dp0../sdk" -B "%~dp0../out/host" -G Ninja -DCMAKE_BUILD_TYPE=Release %REX_CMAKE_COMPILERS% -DREXGLUE_ENABLE_TRACY=OFF
