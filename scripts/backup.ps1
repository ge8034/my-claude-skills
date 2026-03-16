# 配置备份脚本
# 使用方法：.\backup.ps1 -Create  或  .\backup.ps1 -Restore

param(
    [Parameter(Mandatory=$false)]
    [ValidateSet("Create", "Restore")]
    [string]$Action = "Create"
)

$repoPath = $PSScriptRoot
$backupDir = "$repoPath/backup"
$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"

Write-Host "=== 配置备份脚本 ===" -ForegroundColor Cyan
Write-Host "操作: $Action" -ForegroundColor Yellow
Write-Host ""

# Create 操作
if ($Action -eq "Create") {
    Write-Host "🔄 创建备份..." -ForegroundColor Cyan

    # 创建备份目录
    if (-not (Test-Path $backupDir)) {
        New-Item -ItemType Directory -Path $backupDir | Out-Null
        Write-Host "✅ 创建备份目录: $backupDir" -ForegroundColor Green
    }

    # 备份 MCP 配置
    $backupMcp = "$backupDir/mcp-config_$timestamp.json"
    Copy-Item -Force "$repoPath/mcp-config.json" $backupMcp
    Write-Host "✅ MCP 配置已备份" -ForegroundColor Green

    # 备份设置文件
    $backupSettings = "$backupDir/settings_$timestamp.json"
    Copy-Item -Force "$repoPath/settings.json" $backupSettings
    Write-Host "✅ 设置文件已备份" -ForegroundColor Green

    # 备份技能文件
    $backupSkills = "$backupDir/skills_$timestamp.tar.gz"
    Compress-Archive -Path "$repoPath/.claude/skills/*" -DestinationPath $backupSkills -Force
    Write-Host "✅ 技能文件已压缩备份" -ForegroundColor Green

    # 备份 Git 历史
    $backupGit = "$backupDir/repository_$timestamp.tar.gz"
    Compress-Archive -Path "$repoPath\.git" -DestinationPath $backupGit -Force
    Write-Host "✅ Git 历史已备份" -ForegroundColor Green

    Write-Host ""
    Write-Host "✅ 所有配置已备份到: $backupDir" -ForegroundColor Green
    Write-Host ""
    Write-Host "备份文件列表:" -ForegroundColor Cyan
    Get-ChildItem $backupDir -File | ForEach-Object {
        Write-Host "  - $($_.Name) ($([math]::Round($_.Length / 1KB, 2)) KB)" -ForegroundColor Gray
    }
}

# Restore 操作
if ($Action -eq "Restore") {
    Write-Host "🔄 恢复备份..." -ForegroundColor Cyan

    # 列出可用的备份
    $backupFiles = Get-ChildItem $backupDir -File -Filter "*.tar.gz"
    if ($backupFiles.Count -eq 0) {
        Write-Host "❌ 未找到备份文件" -ForegroundColor Red
        exit 1
    }

    Write-Host "找到 $($backupFiles.Count) 个备份文件：" -ForegroundColor Yellow
    for ($i = 0; $i -lt $backupFiles.Count; $i++) {
        $backupFile = $backupFiles[$i]
        $backupName = [DateTime]$backupFile.Name.Split('_')[1] -replace '_', '/'
        Write-Host "  [$i] $backupName ($([math]::Round($backupFile.Length / 1KB, 2)) KB)" -ForegroundColor Cyan
    }

    # 选择备份
    $choice = Read-Host "请输入要恢复的备份编号 (0-$($backupFiles.Count-1))"

    if ($choice -ge 0 -and $choice -lt $backupFiles.Count) {
        $selectedBackup = $backupFiles[$choice]
        $selectedName = $selectedBackup.Name

        Write-Host ""
        Write-Host "⚠️  警告: 此操作将覆盖当前配置！" -ForegroundColor Yellow
        $confirm = Read-Host "确认恢复此备份？(y/n)"

        if ($confirm -eq 'y') {
            # 恢复 Git 历史
            Write-Host "恢复 Git 历史..." -ForegroundColor Cyan
            Remove-Item -Force "$repoPath\.git" -Recurse -ErrorAction SilentlyContinue
            Expand-Archive -Path $selectedBackup.FullName -DestinationPath $repoPath -Force
            Write-Host "✅ Git 历史已恢复" -ForegroundColor Green

            # 恢复技能文件
            Write-Host "恢复技能文件..." -ForegroundColor Cyan
            Remove-Item -Force "$repoPath/.claude/skills" -Recurse -ErrorAction SilentlyContinue
            Expand-Archive -Path $selectedBackup.FullName -DestinationPath $repoPath -Force
            Write-Host "✅ 技能文件已恢复" -ForegroundColor Green

            # 恢复配置文件
            $configFiles = @("mcp-config.json", "settings.json")
            foreach ($configFile in $configFiles) {
                $backupConfig = Join-Path $backupDir $configFile
                if (Test-Path $backupConfig) {
                    Copy-Item -Force $backupConfig "$repoPath/$configFile"
                    Write-Host "✅ $configFile 已恢复" -ForegroundColor Green
                }
            }

            # 恢复后的提示
            Write-Host ""
            Write-Host "✅ 备份恢复完成！" -ForegroundColor Green
            Write-Host ""
            Write-Host "⚠️  重要提示：" -ForegroundColor Yellow
            Write-Host "请重启 Claude Code 以使配置生效。" -ForegroundColor Yellow
            Write-Host ""
        } else {
            Write-Host "❌ 恢复已取消" -ForegroundColor Red
        }
    } else {
        Write-Host "❌ 无效的选择" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "=== 备份操作完成 ===" -ForegroundColor Green
