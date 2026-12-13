@echo off
REM 编译功夫派单机版 AS3 -> SWF（复用 maiyatang 的 Flex 4.16.1 + playerglobal32）
setlocal
set FLEXSDK=%USERPROFILE%\SDKs\flex416
set PLAYERGLOBAL=%USERPROFILE%\SDKs\playerglobal32_0.swc
set JAVA=D:\path\jre8\bin\java.exe
set SRC=%~dp0src
set OUT=%~dp0build
if not exist "%OUT%" mkdir "%OUT%"

REM M1 数据统一：编译前同步 client/data -> shared/data（单一真理源）
node "%~dp0..\tools\sync-data.js" >nul 2>&1

"%JAVA%" -Duser.language=en -Duser.country=US "-Dflexlib=%FLEXSDK%\frameworks" -jar "%FLEXSDK%\lib\mxmlc.jar" ^
    -load-config= "-source-path+=%SRC%" ^
    "-output=%OUT%\Main.swf" ^
    -swf-version=11 "-external-library-path+=%PLAYERGLOBAL%" ^
    -debug=false -optimize=true -locale=en_US ^
    "%SRC%\Main.as" > "%OUT%\mxmlc-out.txt" 2>&1
echo exit=%errorlevel%
type "%OUT%\mxmlc-out.txt" | findstr /i "error warning" | findstr /v /i "no errors" 
if exist "%OUT%\Main.swf" ( echo OK: %OUT%\Main.swf ) else ( echo BUILD FAILED )
endlocal
