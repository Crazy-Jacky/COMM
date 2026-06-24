@echo off
setlocal EnableExtensions EnableDelayedExpansion
cd /d "%~dp0"

set "XDG_CONFIG_HOME=%CD%\.wrangler-config"
set "WRANGLER_HOME=%CD%\.wrangler-config"

if not exist ".env" (
  echo [ERROR] 找不到 .env，請先在專案根目錄放入 CLOUDFLARE_ACCOUNT_ID 與 CLOUDFLARE_API_TOKEN。
  exit /b 1
)

for /f "usebackq tokens=1,* delims==" %%A in (".env") do (
  set "key=%%A"
  set "value=%%B"
  if defined key (
    if not "!key:~0,1!"=="#" (
      if not "!value!"=="" (
        set "!key!=!value!"
      )
    )
  )
)

echo [1/2] 建置 dist-release...
"C:\Program Files\nodejs\npm.cmd" run astro -- build --outDir dist-release
if errorlevel 1 exit /b %errorlevel%

echo [2/2] 部署到 Cloudflare Workers...
"C:\Program Files\nodejs\npx.cmd" wrangler deploy -c dist-release\client\wrangler.json
exit /b %errorlevel%
