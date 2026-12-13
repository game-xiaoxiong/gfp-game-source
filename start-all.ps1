<#
 功夫派离线版 · 一键启动 (PowerShell 版, M4)
 用法:
   .\start-all.ps1            默认打开重制版(权威模式)
   .\start-all.ps1 official   打开官方客户端
   .\start-all.ps1 local      打开重制版(本地模式)
#>
param([string]$Mode = "server")

$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

Write-Host "=============================================" -ForegroundColor Cyan
Write-Host " 功夫派离线版 - 完整启动" -ForegroundColor Cyan
Write-Host "=============================================" -ForegroundColor Cyan

# 1) Node
if (-not (Get-Command node -ErrorAction SilentlyContinue)) {
    Write-Host "[ERR] 未找到 Node.js，请先运行 setup-env.bat" -ForegroundColor Red
    exit 1
}
Write-Host "[OK] Node.js: $(node -v)" -ForegroundColor Green

# 2) 端口检测
foreach ($p in 8000, 8001) {
    $busy = Get-NetTCPConnection -LocalPort $p -State Listen -ErrorAction SilentlyContinue
    if ($busy) { Write-Host "[WARN] 端口 $p 已被占用 (PID $($busy.OwningProcess))" -ForegroundColor Yellow }
}

# 3) 启动服务端
Write-Host "[1/3] 启动服务端 (stub 8001 / http 8000)..." -ForegroundColor Cyan
$proc = Start-Process -FilePath "cmd.exe" -ArgumentList '/k','node server.js 8001 8000' -WorkingDirectory (Join-Path $PSScriptRoot "server") -PassThru -WindowStyle Normal

# 4) 健康检查
Write-Host "[2/3] 等待服务端就绪..." -ForegroundColor Cyan
$ready = $false
for ($i = 0; $i -lt 15; $i++) {
    try {
        $r = Invoke-WebRequest -UseBasicParsing -TimeoutSec 2 -Uri "http://127.0.0.1:8000/game.html"
        if ($r.StatusCode -eq 200) { $ready = $true; break }
    } catch { Start-Sleep -Seconds 1 }
}
if (-not $ready) {
    Write-Host "[ERR] 服务端未就绪，请查看服务端窗口日志" -ForegroundColor Red
    exit 1
}
Write-Host "      服务端已就绪 (HTTP 200)" -ForegroundColor Green

# 5) 打开客户端
$url = switch ($Mode) {
    "official" { "http://127.0.0.1:8000/game.html" }
    "local"    { "http://127.0.0.1:8000/game-custom.html" }
    default    { "http://127.0.0.1:8000/game-custom.html?server=1&uid=1" }
}
Write-Host "[3/3] 打开客户端: $url" -ForegroundColor Cyan
Start-Process $url

Write-Host "=============================================" -ForegroundColor Cyan
Write-Host " 启动完成！按回车关闭服务端..." -ForegroundColor Cyan
Write-Host "=============================================" -ForegroundColor Cyan
Read-Host | Out-Null
try { Stop-Process -Id $proc.Id -Force -ErrorAction SilentlyContinue } catch {}
