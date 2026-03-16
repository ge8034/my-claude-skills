# 更新所有配置脚本
# 使用方法：.\update-all.ps1

$repoPath = $PSScriptRoot
$projectPath = Split-Path -Parent $PSScriptRoot

Write-Host "=== 更新所有配置脚本 ===" -ForegroundColor Cyan
Write-Host ""

$updatedCount = 0
$totalCount = 0

# 1. 检查技能文件更新
Write-Host "📚 检查技能文件更新..." -ForegroundColor Cyan
Write-Host ""

$skillsPath = "$repoPath/.claude/skills"
if (Test-Path $skillsPath) {
    $skills = Get-ChildItem -Path $skillsPath -Directory

    foreach ($skill in $skills) {
        $skillFile = Join-Path $skill.FullName "skill.md"

        if (Test-Path $skillFile) {
            $totalCount++
            $lastModified = (Get-Item $skillFile).LastWriteTime
            $lastCommitDate = git log -1 --format=%aI -- $skillFile 2>$null

            if ($lastCommitDate) {
                $lastCommitDate = [DateTime]$lastCommitDate
                $timeSinceCommit = (Get-Date) - $lastCommitDate

                if ($timeSinceCommit.Days -gt 30) {
                    Write-Host "  ⚠️  $($skill.Name) - 最后提交: $($lastCommitDate.ToString('yyyy-MM-dd'))" -ForegroundColor Yellow
                    Write-Host "     距今: $($timeSinceCommit.Days) 天" -ForegroundColor Yellow
                } else {
                    Write-Host "  ✅ $($skill.Name) - 已更新" -ForegroundColor Green
                    $updatedCount++
                }
            } else {
                Write-Host "  ⚠️  $($skill.Name) - 未跟踪到提交" -ForegroundColor Yellow
            }
        }
    }
}

# 2. 检查配置文件更新
Write-Host ""
Write-Host "⚙️  检查配置文件更新..." -ForegroundColor Cyan
Write-Host ""

$configFiles = @("mcp-config.json", "settings.json", "mcp-config.dev.json", "mcp-config.prod.json", "mcp-config.test.json")
foreach ($configFile in $configFiles) {
    $totalCount++
    $configPath = Join-Path $repoPath $configFile

    if (Test-Path $configPath) {
        $lastModified = (Get-Item $configPath).LastWriteTime
        $lastCommitDate = git log -1 --format=%aI -- $configPath 2>$null

        if ($lastCommitDate) {
            $lastCommitDate = [DateTime]$lastCommitDate
            $timeSinceCommit = (Get-Date) - $lastCommitDate

            if ($timeSinceCommit.Days -gt 30) {
                Write-Host "  ⚠️  $configFile - 最后提交: $($lastCommitDate.ToString('yyyy-MM-dd'))" -ForegroundColor Yellow
                Write-Host "     距今: $($timeSinceCommit.Days) 天" -ForegroundColor Yellow
            } else {
                Write-Host "  ✅ $configFile - 已更新" -ForegroundColor Green
                $updatedCount++
            }
        } else {
            Write-Host "  ⚠️  $configFile - 未跟踪到提交" -ForegroundColor Yellow
        }
    }
}

# 3. 检查 Git 远程仓库
Write-Host ""
Write-Host "🌐 检查远程仓库..." -ForegroundColor Cyan
Write-Host ""

if (Test-Path "$repoPath\.git") {
    $remote = git remote -v 2>$null

    if (-not $remote) {
        Write-Host "  ⚠️  未设置远程仓库" -ForegroundColor Yellow
        Write-Host "   命令: git remote add origin https://github.com/ge8034/my-claude-skills.git" -ForegroundColor Cyan
    } else {
        $localBranch = git branch --show-current
        $remoteBranch = git rev-parse --abbrev-ref --symbolic-full-name @{u} 2>$null

        if ($remoteBranch) {
            Write-Host "  ✅ 已连接到远程仓库" -ForegroundColor Green
            Write-Host "     本地分支: $localBranch" -ForegroundColor Green
            Write-Host "     远程分支: $remoteBranch" -ForegroundColor Green
        } else {
            Write-Host "  ⚠️  未跟踪远程分支" -ForegroundColor Yellow
        }
    }
}

# 4. 显示更新统计
Write-Host ""
Write-Host "=== 更新统计 ===" -ForegroundColor Cyan
Write-Host "总检查项: $totalCount" -ForegroundColor Yellow
Write-Host "已更新: $updatedCount" -ForegroundColor Green
Write-Host "需要更新: $($totalCount - $updatedCount)" -ForegroundColor Yellow

Write-Host ""

# 5. 建议操作
if ($updatedCount -lt $totalCount) {
    Write-Host "建议操作：" -ForegroundColor Cyan
    Write-Host "1. 提交过期的更改：" -ForegroundColor Cyan
    Write-Host "   git add ." -ForegroundColor Gray
    Write-Host "   git commit -m 'Update configuration'" -ForegroundColor Gray
    Write-Host ""
    Write-Host "2. 推送到远程仓库：" -ForegroundColor Cyan
    Write-Host "   git push origin main" -ForegroundColor Gray
    Write-Host ""
    Write-Host "3. 同步配置到本地：" -ForegroundColor Cyan
    Write-Host "   cd D:/Claude-Skills && .\scripts\sync-config.ps1 -Pull" -ForegroundColor Gray
    Write-Host ""
} else {
    Write-Host "✅ 所有配置都是最新的！" -ForegroundColor Green
}

Write-Host "=== 检查完成 ===" -ForegroundColor Green
