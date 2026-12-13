<# 
===============================================================================
功夫派游戏环境变量设置脚本 (PowerShell 版)
请根据实际安装路径修改下面的变量，然后以管理员身份运行此脚本
===============================================================================
#>

# 请修改以下路径为实际安装路径
$FlexSDK = "E:\path\flex416"
$PlayerGlobal = "E:\path\playerglobal32_0.swc"
$JavaHome = "E:\path\jre8"
$NodeHome = "E:\path\nodejs"

Write-Host "正在设置环境变量..." -ForegroundColor Cyan

# 设置系统环境变量（需要管理员权限）
[Environment]::SetEnvironmentVariable("FLEXSDK", $FlexSDK, "Machine")
[Environment]::SetEnvironmentVariable("PLAYERGLOBAL", $PlayerGlobal, "Machine")
[Environment]::SetEnvironmentVariable("JAVA_HOME", $JavaHome, "Machine")
[Environment]::SetEnvironmentVariable("NODE_HOME", $NodeHome, "Machine")

# 更新 PATH
$currentPath = [Environment]::GetEnvironmentVariable("PATH", "Machine")
$newPaths = @(
    "$FlexSDK\bin",
    "$JavaHome\bin",
    "$NodeHome"
)
$updatedPath = $currentPath
foreach ($p in $newPaths) {
    if ($currentPath -notlike "*$p*") {
        $updatedPath += ";$p"
    }
}
[Environment]::SetEnvironmentVariable("PATH", $updatedPath, "Machine")

Write-Host "环境变量设置完成！" -ForegroundColor Green
Write-Host ""
Write-Host "请重新打开 PowerShell 窗口以使环境变量生效。" -ForegroundColor Yellow
Write-Host ""
Write-Host "验证方法：" -ForegroundColor Cyan
Write-Host "  java -version"
Write-Host "  node --version"
Write-Host "  `$env:FLEXSDK\bin\mxmlc -version"
Write-Host ""
Read-Host "按回车键退出"