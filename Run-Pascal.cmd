@echo off
setlocal
rem ---------------------------------------------------------------
rem  Pascal (GTX 10) Launcher - v1.2-pascal-cull-opt
rem  Optimizado para GPUs NVIDIA GTX 10 (Pascal) + CPU 6C/12T
rem ---------------------------------------------------------------
set "HERE=%~dp0"
set "GAME=%~1"
if defined GAME (
if exist "%GAME%" (
set "GAMEDIR=%GAME%"
) else (
set "GAMEDIR=%~dp1"
)
) else (
if exist "%HERE%game-path.txt" (
for /f "usebackq delims=" %%p in (powershell -NoProfile -Command "(Get-Content '%HERE%game-path.txt' -Raw | ConvertFrom-Json).folder") do set "GAMEDIR=%%p"
)
)
if not defined GAMEDIR (
echo   Arrastra la carpeta del juego sobre Run-Pascal.cmd o configura game-path.txt
pause
exit /b 1
)
set "GAME_EXE=%GAMEDIR%\game_scarlett_master.exe"
if not exist "%GAME_EXE%" (
echo   No se encontro game_scarlett_master.exe en "%GAMEDIR%"
pause
exit /b 1
)
rem --- runtimes beside the exe -------------------------------------
if exist "%HERE%fsr\amd_fidelityfx_loader_dx12.dll" set "LARP_FSR_PATH=%HERE%fsr"
if exist "%HERE%xess\libxess.dll" set "LARP_XESS_PATH=%HERE%xess"
if exist "%HERE%dlss\sl.interposer.dll" set "LARP_DLSS_PATH=%HERE%dlss"
if exist "%HERE%streamline\sl.interposer.dll" set "LARP_STREAMLINE_DIR=%HERE%streamline"
rem --- picture -----------------------------------------------------
set "LARP_RESOLUTION=1920x1080"
rem set "LARP_TEXTURE_DETAIL=1"
set "LARP_RAIN_FIX=1"
set "LARP_FG_HUDLESS=1"
set "LARP_FG_TURN_RESET=8"
set "LARP_SKIP_SHADOW_MESH=0"
set "LARP_TILED_SHADOWS=stripped"
set "LARP_FRAME_PACING=1"
set "LARP_PROMPTS=auto"
set "LARP_FIRST_PERSON=0"
rem --- light & anti-RT ---------------------------------------------
set "LARP_RT=off"
set "LARP_RT_WHOLE=0"
set "LARP_ENGINE_TWEAKS=0"
set "LARP_AMBIENT=0.8"
set "LARP_AMBIENT_ASIDE=1"
set "LARP_AMBIENT_SPECULAR=0"
set "LARP_EXP_AMBIENT_CLEAN=1"
if exist "%HERE%ambient-live.txt" set "LARP_AMBIENT_LIVE=%HERE%ambient-live.txt"
rem --- intro -------------------------------------------------------
set "LARP_SKIP_INTRO=1"