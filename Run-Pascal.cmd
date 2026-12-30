@echo off
setlocal
rem ---------------------------------------------------------------
rem  dx12-pascal-meshemu-layer v2.1 ? GTX 10 / Pascal Launch Profile
rem ---------------------------------------------------------------

set "HERE=%~dp0"
set "GAME_EXE=%HERE%game_scarlett_master.exe"
if not "%~1"=="" set "GAME_EXE=%~1"

if not exist "%GAME_EXE%" (
    echo [ERROR] Executable not found: "%GAME_EXE%"
    echo Place this script next to the title executable or pass its path as first argument.
    pause
    exit /b 1
)

rem --- Runtimes ---
if exist "%HERE%fsr\amd_fidelityfx_loader_dx12.dll" set "LARP_FSR_PATH=%HERE%fsr"
if exist "%HERE%xess\libxess.dll" set "LARP_XESS_PATH=%HERE%xess"

rem --- Pascal Mesh Proxy & Adaptive Culling (v2.1) ---
set "LARP_MESH_CORNER=0"
set "LARP_CULL_SUBRANGE=1"
set "LARP_CULL_ADAPTIVE=1"
set "LARP_FRAME_POOL_WAIT=1"
set "LARP_SCRIPT_GUARD=1"

rem --- Zero-Hitch Memory & Driver Cache Tuning ---
set "LARP_DRIVER_CACHE_TRIM=0"
set "LARP_OPT_FEED_UNLOCKED=0"
set "LARP_D16_BIAS=1"
set "LARP_LOCK_SHARD=1"
set "LARP_HITCH_MS=110"

rem --- CPU 6C/12T Threading & Frame Generation ---
set "LARP_SUBRENDER_WORKERS=5"
set "LARP_THIN_THREADS=6"
set "LARP_THIN_PRIORITY=above_normal"
set "LARP_PLACEMENT=fast"
set "LARP_FG_HUDLESS=1"
set "LARP_FG_PACE_MADE=1"
set "LARP_FRAME_PACING=1"

rem --- Pascal No-RT & Shadow Atlas Baseline ---
set "LARP_RT=off"
set "LARP_RT_WHOLE=0"
set "LARP_ENGINE_TWEAKS=0"
set "LARP_TILED_SHADOWS=stripped"
set "LARP_TEXTURE_DETAIL=1"
set "LARP_CARD_BUDGET=10240"

"%HERE%vodka.exe" run "%GAME_EXE%" --execute --console series-s
exit /b %ERRORLEVEL%
