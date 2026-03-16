# Claude Skills 仓库初始化脚本
# 使用方法：.\init-repo.ps1

Write-Host "=== Claude Skills 仓库初始化 ===" -ForegroundColor Cyan
Write-Host ""

# 检查是否在正确的目录
$repoPath = $PSScriptRoot
if (-not (Test-Path "$repoPath\.claude\skills")) {
    Write-Host "❌ 未找到 .claude/skills 目录" -ForegroundColor Red
    exit 1
}

# 显示仓库信息
Write-Host "仓库路径: $repoPath" -ForegroundColor Yellow
Write-Host ""

# 初始化 Git 仓库
Write-Host "初始化 Git 仓库..." -ForegroundColor Cyan
if (-not (Test-Path "$repoPath\.git")) {
    git init
    Write-Host "✅ Git 仓库已初始化" -ForegroundColor Green
} else {
    Write-Host "ℹ️  Git 仓库已存在" -ForegroundColor Yellow
}

Write-Host ""

# 创建 .gitignore
Write-Host "创建 .gitignore 文件..." -ForegroundColor Cyan
$gitignoreContent = @"
# Claude Settings
settings.json

# MCP Configs
mcp-config.local.json

# Local Environment
local.json

# Node Modules
node_modules/

# Cache
.cache/

# Logs
*.log
logs/

# Temporary files
*.tmp
*.temp

# Environment Files
.env
.env.local
"@

$gitignoreContent | Out-File -FilePath "$repoPath\.gitignore" -Encoding UTF8
Write-Host "✅ .gitignore 已创建" -ForegroundColor Green

Write-Host ""

# 添加到 Git
Write-Host "添加文件到 Git..." -ForegroundColor Cyan
git add .
Write-Host "✅ 文件已添加" -ForegroundColor Green

Write-Host ""

# 创建初始提交
Write-Host "创建初始提交..." -ForegroundColor Cyan
git commit -m "Initial commit: Claude Skills repository setup"
Write-Host "✅ 初始提交已创建" -ForegroundColor Green

Write-Host ""
Write-Host "=== 初始化完成！ ===" -ForegroundColor Green
Write-Host ""
Write-Host "下一步操作：" -ForegroundColor Yellow
Write-Host "1. 设置远程仓库：" -ForegroundColor Cyan
Write-Host "   git remote add origin https://github.com/ge8034/my-claude-skills.git"
Write-Host ""
Write-Host "2. 推送到 GitHub：" -ForegroundColor Cyan
Write-Host "   git branch -M main"
Write-Host "   git push -u origin main"
Write-Host ""
