@echo off
REM =============================================================================
REM 功夫派游戏环境变量设置脚本
REM 请根据实际安装路径修改下面的变量，然后以管理员身份运行此脚本
REM =============================================================================

REM 1. Flex SDK 4.16.1 路径（包含 frameworks, lib 等目录）
set FLEXSDK=E:\path\flex416

REM 2. PlayerGlobal SWC 文件路径（Flash Player 32 对应的 playerglobal.swc）
set PLAYERGLOBAL=E:\path\playerglobal32_0.swc

REM 3. Java 运行时路径（需要 Java 8，用于运行 mxmlc 编译器）
set JAVA=E:\path\jre8\bin\java.exe

REM 4. Node.js 路径（用于运行服务端 server.js）
set NODE=E:\path\nodejs\node.exe

echo.
echo 正在设置环境变量...
echo.

REM 设置用户环境变量（永久生效）
setx FLEXSDK "%FLEXSDK%" /M
setx PLAYERGLOBAL "%PLAYERGLOBAL%" /M
setx JAVA_HOME "%JAVA%" /M
setx NODE_HOME "%NODE%" /M

REM 将相关目录添加到 PATH
setx PATH "%PATH%;%FLEXSDK%\bin;%JAVA_HOME%\..;%NODE_HOME%\.." /M

echo.
echo 环境变量设置完成！
echo.
echo 请重新打开命令行窗口以使环境变量生效。
echo.
echo 验证方法：
echo   java -version
echo   node --version
echo   "%FLEXSDK%\bin\mxmlc" -version
echo.
pause