@echo off
REM =============================================================================
REM 功夫派游戏服务端启动脚本
REM =============================================================================

cd /d "%~dp0\server"

echo 启动功夫派离线服务端...
echo 服务端目录: %CD%
echo.

REM 检查 Node.js
where node >nul 2>&1
if %errorlevel% neq 0 (
    echo 错误: 未找到 Node.js，请先运行 setup-env.bat 配置环境变量
    pause
    exit /b 1
)

REM 启动服务端
REM 用法: node server.js <stubPort> [httpPort]
REM   stubPort: 登录/游戏桩端口 (默认随机)
REM   httpPort: HTTP 资源服务器端口 (默认随机，0=随机)
node server.js 8001 8000

pause