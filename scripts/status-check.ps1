# 状态检查脚本
# 使用方法：.\status-check.ps1

$repoPath = $PSScriptRoot
$projectPath = Split-Path -Parent $PSScriptRoot

Write-Host "=== Claude Skills 仓库状态检查 ===" -ForegroundColor Cyan
Write-Host ""

# 1. 检查 Git 仓库
Write-Host "📁 Git 仓库状态:" -ForegroundColor Yellow
if (Test-Path "$repoPath\.git") {
    $branch = git branch --show-current
    $status = git status --short
    if ([string]::IsNullOrWhiteSpace($status)) {
        $statusMsg = "Clean"
    } else {
        $statusMsg = "Modified files"
    }
    Write-Host "   分支: $branch" -ForegroundColor Green
    Write-Host "   状态: $statusMsg" -ForegroundColor Green
    if (-not [string]::IsNullOrWhiteSpace($status)) {
        Write-Host "   未提交更改:" -ForegroundColor Yellow
        $status | ForEach-Object { Write-Host "     $_" -ForegroundColor Gray }
    }
} else {
    Write-Host "   ❌ 未初始化 Git 仓库" -ForegroundColor Red
}
Write-Host ""

# 2. 检查 MCP 配置
Write-Host "🔌 MCP 服务器配置:" -ForegroundColor Yellow
$envs = @("Dev", "Prod", "Test", "Local")
foreach ($env in $envs) {
    $configFile = "$repoPath/mcp-config.$env.json"
    if (Test-Path $configFile) {
        Write-Host "   $env 环境:" -ForegroundColor Cyan
        try {
            $config = Get-Content $configFile -Raw | ConvertFrom-Json
            foreach ($server in $config.mcpServers.PSObject.Properties.Name) {
                $enabled = $config.mcpServers.$server -ne $null
                $statusIcon = if ($enabled) { "✅" } else { "❌" }
                Write-Host "     $statusIcon $server" -ForegroundColor Green
            }
        } catch {
            Write-Host "     ⚠️  无法读取配置" -ForegroundColor Yellow
        }
    } else {
        Write-Host "   $env 环境: ❌ 未找到配置文件" -ForegroundColor Yellow
    }
}
Write-Host ""

# 3. 检查当前 MCP 配置
Write-Host "📋 当前 MCP 配置:" -ForegroundColor Yellow
$currentConfig = "$repoPath/mcp-config.json"
if (Test-Path $currentConfig) {
    try {
        $config = Get-Content $currentConfig -Raw | ConvertFrom-Json
        foreach ($server in $config.mcpServers.PSObject.Properties.Name) {
            $enabled = $config.mcpServers.$server -ne $null
            $statusIcon = if ($enabled) { "✅" } else { "❌" }
            Write-Host "   $statusIcon $server" -ForegroundColor Green
        }
    } catch {
        Write-Host "   ⚠️  无法读取配置" -ForegroundColor Yellow
    }
} else {
    Write-Host "   ❌ 未找到配置文件" -ForegroundColor Red
}
Write-Host ""

# 4. 检查技能文件
Write-Host "📚 技能文件:" -ForegroundColor Yellow
$skillsPath = "$repoPath/.claude/skills"
if (Test-Path $skillsPath) {
    $skills = Get-ChildItem -Path $skillsPath -Directory
    Write-Host "   已安装技能: $($skills.Count) 个" -ForegroundColor Green
    foreach ($skill in $skills) {
        $skillFile = Join-Path $skill.FullName "skill.md"
        if (Test-Path $skillFile) {
            $skillInfo = Get-Content $skillFile -Raw | Select-String -Pattern "TRIGGER" -Context 0,1
            if ($skillInfo) {
                $triggerLine = $skillInfo.Line.Trim()
                Write-Host "   - $($skill.Name): $triggerLine" -ForegroundColor Gray
            } else {
                Write-Host "   - $($skill.Name)" -ForegroundColor Gray
            }
        }
    }
} else {
    Write-Host "   ❌ 未找到技能目录" -ForegroundColor Red
}
Write-Host ""

# 5. 检查插件配置
Write-Host "🔧 已安装插件:" -ForegroundColor Yellow
$settingsFile = "$repoPath/settings.json"
if (Test-Path $settingsFile) {
    try {
        $settings = Get-Content $settingsFile -Raw | ConvertFrom-Json
        $plugins = $settings.enabledPlugins.PSObject.Properties.Name
        Write-Host "   总数: $($plugins.Count) 个" -ForegroundColor Green
        foreach ($plugin in $plugins) {
            Write-Host "   - $plugin" -ForegroundColor Green
        }
    } catch {
        Write-Host "   ⚠️  无法读取插件配置" -ForegroundColor Yellow
    }
} else {
    Write-Host "   ❌ 未找到插件配置" -ForegroundColor Red
}
Write-Host ""

# 6. 显示 Git 远程仓库
Write-Host "🌐 远程仓库:" -ForegroundColor Yellow
if (Test-Path "$repoPath\.git") {
    $remote = git remote -v 2>$null
    if ($remote) {
        Write-Host "   $remote" -ForegroundColor Green
    } else {
        Write-Host "   ⚠️  未设置远程仓库" -ForegroundColor Yellow
        Write-Host "   命令: git remote add origin https://github.com/ge8034/my-claude-skills.git" -ForegroundColor Cyan
    }
} else {
    Write-Host "   ❌ 未初始化 Git 仓库" -ForegroundColor Red
}
Write-Host ""

Write-Host "=== 状态检查完成 ===" -ForegroundColor Green
