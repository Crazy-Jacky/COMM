@echo off
setlocal

set "ROOT=C:\Users\User\Documents\Codex\2026-06-12\files-mentioned-by-the-user-css\work\crazy-jacky-live2d"
set "XDG_CONFIG_HOME=%ROOT%\.local-config"
set "WRANGLER_REGISTRY_PATH=%ROOT%\.wrangler\registry"
set "WRANGLER_LOG_PATH=%ROOT%\.wrangler\logs"
set "WRANGLER_WRITE_LOGS=true"
set "CHOKIDAR_USEPOLLING=1"
set "CHOKIDAR_INTERVAL=300"

if not exist "%XDG_CONFIG_HOME%" mkdir "%XDG_CONFIG_HOME%"
if not exist "%WRANGLER_REGISTRY_PATH%" mkdir "%WRANGLER_REGISTRY_PATH%"
if not exist "%WRANGLER_LOG_PATH%" mkdir "%WRANGLER_LOG_PATH%"

cd /d "%ROOT%"
call npm.cmd run dev -- --host 127.0.0.1 --port 4322
