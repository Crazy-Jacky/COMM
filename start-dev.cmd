@echo off
setlocal
cd /d "%~dp0"
set "PATH=C:\Program Files\nodejs;C:\Program Files\Git\cmd;%PATH%"
set "XDG_CONFIG_HOME=%CD%\.wrangler-config"
set "WRANGLER_HOME=%CD%\.wrangler-config"
"C:\Program Files\nodejs\npm.cmd" run dev -- --host 127.0.0.1 --port 4322 >> "%CD%\dev-server-4322.log" 2>> "%CD%\dev-server-4322.err.log"
