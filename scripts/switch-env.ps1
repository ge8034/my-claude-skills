# 环境切换脚本
# 使用方法：.\switch-env.ps1 -Dev  或  .\switch-env.ps1 -Prod

param(
    [Parameter(Mandatory=$true)]
    [ValidateSet("Dev", "Prod", "Test", "Local")]
    [string]$Environment
)

$repoPath = $PSScriptRoot
$projectPath = Split-Path -Parent $PSScriptRoot

# 定义环境名称
$envNames = @{
    "Dev" = "开发环境"
    "Prod" = "生产环境"
    "Test" = "测试环境"
    "Local" = "个人环境"
}

$envName = $envNames[$Environment]

Write-Host "=== 切换到 $envName ===" -ForegroundColor Cyan
Write-Host ""

# 备份当前配置
Write-Host "🔄 备份当前配置..." -ForegroundColor Cyan
$currentMcpConfig = "$repoPath/mcp-config.json"
$backupMcpConfig = "$repoPath/mcp-config.backup.json"
Copy-Item -Force $currentMcpConfig $backupMcpConfig
Write-Host "✅ 当前配置已备份到: $backupMcpConfig" -ForegroundColor Green

# 复制目标环境配置
$targetMcpConfig = "$repoPath/mcp-config.$Environment.json"
if (Test-Path $targetMcpConfig) {
    Copy-Item -Force $targetMcpConfig $currentMcpConfig
    Write-Host "✅ 已复制 $envName 配置" -ForegroundColor Green
} else {
    Write-Host "⚠️  未找到 $envName 配置文件，跳过" -ForegroundColor Yellow
}

# 提示重启 Claude Code
Write-Host ""
Write-Host "⚠️  重要提示：" -ForegroundColor Yellow
Write-Host "请重启 Claude Code 以使配置生效。" -ForegroundColor Yellow
Write-Host ""
Write-Host "重启步骤：" -ForegroundColor Cyan
Write-Host "1. 关闭当前 Claude Code 窗口" -ForegroundColor Cyan
Write-Host "2. 重新启动 Claude Code" -ForegroundColor Cyan
Write-Host ""
Write-Host "或使用命令: Get-Process | Where-Object {$_.ProcessName -like '*claude*'} | Stop-Process -Force" -ForegroundColor Cyan
Write-Host ""

# 确认是否提交更改
$commit = Read-Host "是否提交这些更改？(y/n)"
if ($commit -eq 'y') {
    Write-Host ""
    Write-Host "提交更改..." -ForegroundColor Cyan
    git add mcp-config.json
    $message = Read-Host "输入提交消息"
    if ([string]::IsNullOrWhiteSpace($message)) {
        $message = "Switch to $envName environment"
    }
    git commit -m $message
    Write-Host "✅ 更改已提交" -ForegroundColor Green
}

Write-Host ""
Write-Host "✅ 环境切换完成！" -ForegroundColor Green
