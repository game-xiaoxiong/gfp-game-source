@echo off
REM =============================================================================
REM 全量验收：数据一致性 + 规则镜像 + 协议行为 + 协议注册
REM 用法：tools\verify-all.bat
REM =============================================================================
cd /d "%~dp0.."
echo ============ 1/5 数据一致性 ============
node tools\verify-data-parity.js
if %errorlevel% neq 0 exit /b 1
echo.
echo ============ 2/5 规则镜像 ============
node tools\test-gamelogic.js
if %errorlevel% neq 0 exit /b 1
echo.
echo ============ 3/5 协议行为 ============
node tools\test-protocol.js
if %errorlevel% neq 0 exit /b 1
echo.
echo ============ 4/5 协议注册 ============
node tools\verify-protocol.js
if %errorlevel% neq 0 exit /b 1
echo.
echo ============ 5/5 权威 API ============
node tools\test-api.js
if %errorlevel% neq 0 exit /b 1
echo.
echo ============================================
echo  ALL VERIFY PASSED
echo ============================================
