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

set "LARP_TEXTURE_DETAIL=1"
set "LARP_TILED_SHADOWS=stripped"
set "LARP_RAIN_FIX=1"
set "LARP_FG_HUDLESS=1"
set "LARP_FG_TURN_RESET=8"
set "LARP_SKIP_SHADOW_MESH=0"
set "LARP_FRAME_PACING=1"
set "LARP_PROMPTS=auto"
set "LARP_FIRST_PERSON=0"
set "SHIRAZ_XESS_FG_QUEUE=0"

set "LARP_RT=off"
set "LARP_ENGINE_TWEAKS=0"
set "LARP_CULL_ADAPTIVE=0"
set "LARP_DRIVER_CACHE_TRIM=0"
set "LARP_AMBIENT=0.8"
set "LARP_AMBIENT_ASIDE=1"
set "LARP_AMBIENT_SPECULAR=0"
set "LARP_EXP_AMBIENT_CLEAN=1"
if exist "%HERE%ambient-live.txt" set "LARP_AMBIENT_LIVE=%HERE%ambient-live.txt"

set "LARP_SKIP_INTRO=1"
set "LARP_PLACEMENT=fast"
set "LARP_SUBRENDER_WORKERS=2"
set "LARP_HEAP_PASS_HELPERS=2"
set "LARP_PIPELINE_WORKERS=2"
set "LARP_IN_WORLD_PIPELINE_WORKERS=1"
set "LARP_THIN_THREADS=6"
set "LARP_THIN_PRIORITY=above_normal"
set "LARP_LEND_PRIORITY=1"
set "LARP_OPT_FEED_UNLOCKED=0"
set "LARP_D16_BIAS=1"
set "LARP_LOCK_SHARD=1"
set "LARP_CARD_BUDGET=10240"
set "LARP_LAZY_PIPELINES=1"
set "LARP_HITCH_MS=110"

"%HERE%vodka.exe" run "%GAME_EXE%" --execute --console series-s
exit /b %ERRORLEVEL%
