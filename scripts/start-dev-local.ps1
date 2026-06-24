$ErrorActionPreference = "Stop"

$root = "C:\Users\User\Documents\Codex\2026-06-12\files-mentioned-by-the-user-css\work\crazy-jacky-live2d"
$config = Join-Path $root ".local-config"
$registry = Join-Path $root ".wrangler\registry"
$logs = Join-Path $root ".wrangler\logs"

New-Item -ItemType Directory -Force -Path $config, $registry, $logs | Out-Null

$env:XDG_CONFIG_HOME = $config
$env:WRANGLER_REGISTRY_PATH = $registry
$env:WRANGLER_LOG_PATH = $logs
$env:WRANGLER_WRITE_LOGS = "true"

Set-Location $root
npm.cmd run dev -- --host 127.0.0.1 --port 4322
