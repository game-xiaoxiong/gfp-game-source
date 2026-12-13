@echo off
REM =============================================================================
REM 功夫派游戏客户端构建脚本
REM =============================================================================

cd /d "%~dp0\client"

echo 构建功夫派客户端...
echo 客户端目录: %CD%
echo.

REM 检查 Java
where java >nul 2>&1
if %errorlevel% neq 0 (
    echo 错误: 未找到 Java，请先运行 setup-env.bat 配置环境变量
    pause
    exit /b 1
)

REM 检查 Flex SDK
if not exist "%FLEXSDK%\lib\mxmlc.jar" (
    echo 错误: 未找到 Flex SDK，请检查 FLEXSDK 环境变量
    echo 当前 FLEXSDK=%FLEXSDK%
    pause
    exit /b 1
)

REM 检查 PlayerGlobal
if not exist "%PLAYERGLOBAL%" (
    echo 错误: 未找到 PlayerGlobal SWC，请检查 PLAYERGLOBAL 环境变量
    echo 当前 PLAYERGLOBAL=%PLAYERGLOBAL%
    pause
    exit /b 1
)

REM 运行构建脚本
call build.cmd

echo.
if exist build\Main.swf (
    echo 构建成功！输出文件: %CD%\build\Main.swf
) else (
    echo 构建失败，请查看 build\mxmlc-out.txt
)
pause