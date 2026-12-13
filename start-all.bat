@echo off
REM =============================================================================
REM 功夫派离线版 · 一键启动（M4 增强：端口检测 + 健康检查 + 进程守护）
REM 用法：
REM   start-all.bat            默认启动并打开重制版客户端(服务端权威模式)
REM   start-all.bat official   打开官方客户端 game.html
REM   start-all.bat local      打开重制版客户端(本地存档模式)
REM =============================================================================
setlocal enabledelayedexpansion
cd /d "%~dp0"

echo =============================================================================
echo  功夫派离线版 - 完整启动
echo =============================================================================
echo.

REM 1) Node.js 检查
where node >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERR] 未找到 Node.js，请先运行 setup-env.bat 配置环境变量
    pause
    exit /b 1
)
echo [OK] Node.js 已就绪

REM 2) 端口占用检测（8000/8001）
set PORTBUSY=0
for /f "tokens=*" %%a in ('netstat -ano ^| findstr /R /C:":8000 .*LISTENING" /C:":8001 .*LISTENING"') do (
    set PORTBUSY=1
    echo [WARN] 检测到端口占用: %%a
)
if "!PORTBUSY!"=="1" (
    echo [WARN] 端口 8000/8001 已被占用，服务端可能启动失败。
    echo        可先关闭占用进程，或修改 server\config.json 的默认端口。
)

REM 3) 启动服务端（登录桩 8001 + HTTP 8000）
echo [1/3] 启动服务端（登录桩 8001 + HTTP 资源服 8000）...
start "GFP Server" cmd /k "node server.js 8001 8000"

REM 4) 健康检查（最多 15 次 x 1s）
echo [2/3] 等待服务端就绪...
set READY=0
for /l %%i in (1,1,15) do (
    if "!READY!"=="0" (
        for /f %%c in ('powershell -NoProfile -Command "try{(Invoke-WebRequest -UseBasicParsing -TimeoutSec 2 http://127.0.0.1:8000/game.html).StatusCode}catch{0}"') do set CODE=%%c
        if "!CODE!"=="200" (
            set READY=1
            echo      服务端已就绪 ^(HTTP 200^)
        ) else (
            timeout /t 1 >nul
        )
    )
)
if "!READY!"=="0" (
    echo [ERR] 服务端未能在预期时间内就绪，请查看 "GFP Server" 窗口日志
    echo       常见原因：端口被占用 / 防火墙拦截
    pause
    exit /b 1
)

REM 5) 打开客户端
set MODE=%1
if "%MODE%"=="official" (
    set URL=http://127.0.0.1:8000/game.html
) else if "%MODE%"=="local" (
    set URL=http://127.0.0.1:8000/game-custom.html
) else (
    set URL=http://127.0.0.1:8000/game-custom.html?server=1^&uid=1
)
echo [3/3] 打开客户端：!URL!
start "" "!URL!"

echo.
echo =============================================================================
echo  启动完成！
echo -----------------------------------------------------------------------------
echo  重制版(权威): http://127.0.0.1:8000/game-custom.html?server=1^&uid=1
echo  重制版(本地): http://127.0.0.1:8000/game-custom.html
echo  官方客户端  : http://127.0.0.1:8000/game.html
echo  服务端日志  : server\server.log  ^| 协议日志 server\stub.log
echo.
echo  全量验收    : tools\verify-all.bat
echo  重新编译    : build-client.bat  ^(需 FLEXSDK/JAVA^)
echo =============================================================================
echo.
echo 按任意键关闭服务端窗口并退出...
pause >nul
taskkill /f /fi "WINDOWTITLE eq GFP Server*" >nul 2>&1
endlocal
