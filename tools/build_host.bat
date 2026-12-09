@echo off
rem prototype-nx: builds the host SDK configured by tools\cfg_host.bat (target %1, or all).
call "%~dp0pc_env.bat" || exit /b 1
if not exist "%~dp0../out/host/build.ninja" call "%~dp0cfg_host.bat" || exit /b 1
if "%~1"=="" (cmake --build "%~dp0../out/host" -j %NUMBER_OF_PROCESSORS%) else (cmake --build "%~dp0../out/host" --target %1 -j %NUMBER_OF_PROCESSORS%)
