# 配置同步脚本
# 使用方法：.\sync-config.ps1 -Pull  或  .\sync-config.ps1 -Push

param(
    [Parameter(Mandatory=$false)]
    [ValidateSet("Pull", "Push")]
    [string]$Action = "Pull"
)

$repoPath = $PSScriptRoot
$projectPath = Split-Path -Parent $PSScriptRoot

Write-Host "=== 配置同步脚本 ===" -ForegroundColor Cyan
Write-Host "操作: $Action" -ForegroundColor Yellow
Write-Host ""

# Pull 操作
if ($Action -eq "Pull") {
    Write-Host "🔄 从 GitHub 拉取配置..." -ForegroundColor Cyan

    if (Test-Path "$repoPath\.git") {
        git pull origin main
        if ($LASTEXITCODE -eq 0) {
            Write-Host "✅ 配置已拉取" -ForegroundColor Green
        } else {
            Write-Host "❌ 拉取失败，可能需要先设置远程仓库" -ForegroundColor Red
        }
    } else {
        Write-Host "❌ 未找到 Git 仓库" -ForegroundColor Red
    }
}

# Push 操作
if ($Action -eq "Push") {
    Write-Host "📤 推送配置到 GitHub..." -ForegroundColor Cyan

    # 检查是否有未提交的更改
    $status = git status --porcelain
    if ($status) {
        Write-Host "ℹ️  发现未提交的更改：" -ForegroundColor Yellow
        git status
        $commit = Read-Host "是否提交这些更改？(y/n)"
        if ($commit -eq 'y') {
            git add .
            $message = Read-Host "输入提交消息"
            if ([string]::IsNullOrWhiteSpace($message)) {
                $message = "Update configuration"
            }
            git commit -m $message
            Write-Host "✅ 更改已提交" -ForegroundColor Green
        }
    }

    # 推送到 GitHub
    if (Test-Path "$repoPath\.git") {
        git push origin main
        if ($LASTEXITCODE -eq 0) {
            Write-Host "✅ 配置已推送到 GitHub" -ForegroundColor Green
        } else {
            Write-Host "❌ 推送失败，可能需要先设置远程仓库" -ForegroundColor Red
        }
    } else {
        Write-Host "❌ 未找到 Git 仓库" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "=== 同步完成 ===" -ForegroundColor Green
