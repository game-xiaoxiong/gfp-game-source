@echo off
REM =============================================================================
REM 功夫派游戏客户端运行脚本
REM 启动资源服务器并在浏览器中打开客户端页面
REM =============================================================================

cd /d "%~dp0\server"

echo 启动功夫派资源服务器 (端口 8000)...
echo 服务端目录: %CD%
echo.

REM 检查 Node.js
where node >nul 2>&1
if %errorlevel% neq 0 (
    echo 错误: 未找到 Node.js，请先运行 setup-env.bat 配置环境变量
    pause
    exit /b 1
)

REM 在新窗口启动资源服务器（仅 HTTP 部分，端口 8000）
start "GFP Resource Server" cmd /k "node server.js 8001 8000"

REM 等待服务器启动
timeout /t 3 >nul

REM 打开客户端页面
echo 正在打开客户端页面...
start "" "http://127.0.0.1:8000/game.html"

echo.
echo 客户端已在浏览器中打开：http://127.0.0.1:8000/game.html
echo 请确保服务端（登录桩）也在运行（端口 8001）
echo.
pause