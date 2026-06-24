@echo off
setlocal

set "ROOT=C:\Users\User\Documents\Codex\2026-06-12\files-mentioned-by-the-user-css\work\crazy-jacky-live2d"
set "LOG=%ROOT%\.wrangler\dev-console.log"

if not exist "%ROOT%\.wrangler" mkdir "%ROOT%\.wrangler"

start "" /b cmd.exe /c ""%ROOT%\scripts\start-dev-local.cmd" >> "%LOG%" 2>&1"
