# 快速开始指南

本指南帮助你在 5 分钟内完成 Claude Skills 仓库的初始化和配置。

---

## 📋 前置条件

- ✅ 已安装 Git
- ✅ 已安装 PowerShell
- ✅ 已有 GitHub 账号
- ✅ 有 GitHub Personal Access Token（可选）

---

## 🚀 5 分钟快速初始化

### 步骤 1: 克隆仓库（2 分钟）

打开 PowerShell：

```powershell
# 进入 D 盘
cd D:\

# 克隆仓库
git clone https://github.com/ge8034/my-claude-skills.git
cd my-claude-skills
```

---

### 步骤 2: 初始化 Git 仓库（1 分钟）

```powershell
# 初始化 Git（如果需要）
.\scripts\init-repo.ps1
```

---

### 步骤 3: 检查状态（1 分钟）

```powershell
# 查看当前配置状态
.\scripts\status-check.ps1
```

你应该看到：
- ✅ 技能文件列表
- ✅ MCP 服务器配置
- ✅ 已安装的插件
- ✅ Git 状态

---

### 步骤 4: 同步配置（1 分钟）

```powershell
# 拉取最新配置
.\scripts\sync-config.ps1 -Pull
```

---

## ✅ 完成！

现在你已经完成了基本的初始化。接下来：

### 基本操作

**查看状态**:
```powershell
.\scripts\status-check.ps1
```

**同步配置**:
```powershell
.\scripts\sync-config.ps1 -Pull
```

**备份配置**:
```powershell
.\scripts\backup.ps1 -Create
```

---

## 🎯 下一步

### 1. 推送到 GitHub

如果你还没有推送本地仓库：

```powershell
# 添加远程仓库
git remote add origin https://github.com/ge8034/my-claude-skills.git

# 推送到 GitHub
git branch -M main
git push -u origin main
```

---

### 2. 添加 GitHub Token（可选）

如果需要使用 GitHub MCP：

```powershell
# 设置环境变量（临时）
$env:GITHUB_PERSONAL_ACCESS_TOKEN = "your_token_here"

# 或设置系统环境变量（永久）
[System.Environment]::SetEnvironmentVariable("GITHUB_PERSONAL_ACCESS_TOKEN", "your_token_here", "User")
```

---

### 3. 切换环境

```powershell
# 开发环境
.\scripts\switch-env.ps1 -Dev

# 生产环境
.\scripts\switch-env.ps1 -Prod

# 测试环境
.\scripts\switch-env.ps1 -Test

# 个人环境
.\scripts\switch-env.ps1 -Local
```

**重要**: 切换环境后，**必须重启 Claude Code**。

---

## 📚 常用命令

### 状态检查
```powershell
.\scripts\status-check.ps1
```

### 同步配置
```powershell
.\scripts\sync-config.ps1 -Pull    # 拉取
.\scripts\sync-config.ps1 -Push    # 推送
```

### 环境切换
```powershell
.\scripts\switch-env.ps1 -Dev
.\scripts\switch-env.ps1 -Prod
.\scripts\switch-env.ps1 -Test
.\scripts\switch-env.ps1 -Local
```

### 备份配置
```powershell
.\scripts\backup.ps1 -Create   # 创建备份
.\scripts\backup.ps1 -Restore  # 恢复备份
```

### 更新配置
```powershell
.\scripts\update-all.ps1   # 检查更新
```

---

## 💡 实用技巧

### 1. 每日检查

每次使用前，运行状态检查：
```powershell
.\scripts\status-check.ps1
```

---

### 2. 定期备份

每周备份一次配置：
```powershell
.\scripts\backup.ps1 -Create
```

备份文件保存在 `backup/` 目录。

---

### 3. 跨设备同步

在新设备上：

```powershell
# 克隆仓库
cd D:\
git clone https://github.com/ge8034/my-claude-skills.git
cd my-claude-skills

# 同步配置
.\scripts\sync-config.ps1 -Pull
```

---

### 4. 提交更改

修改配置后：

```powershell
git add .
git commit -m "Update configuration"
git push origin main
```

---

## 🎯 环境使用指南

### 开发环境（Dev）

**适合**: 日常开发

**配置**:
- 启用 context7
- 禁用 github

**使用**:
```powershell
.\scripts\switch-env.ps1 -Dev
```

---

### 生产环境（Prod）

**适合**: 生产部署

**配置**:
- 启用 context7
- 禁用 github（最小化）

**使用**:
```powershell
.\scripts\switch-env.ps1 -Prod
```

---

### 测试环境（Test）

**适合**: 测试和 PR 审查

**配置**:
- 启用 context7
- 启用 github

**使用**:
```powershell
.\scripts\switch-env.ps1 -Test
```

---

### 个人环境（Local）

**适合**: 个人偏好

**配置**:
- 启用所有 MCP 服务器

**使用**:
```powershell
.\scripts\switch-env.ps1 -Local
```

---

## ❓ 常见问题

### Q: 初始化失败怎么办？

A:
1. 检查 Git 是否安装：`git --version`
2. 检查网络连接
3. 查看错误信息

---

### Q: 同步失败怎么办？

A:
1. 检查 GitHub Token（如果使用）
2. 检查网络连接
3. 确认远程仓库已添加：
   ```powershell
   git remote -v
   ```

---

### Q: 切换环境后配置没生效？

A:
1. 确认切换成功
2. **必须重启 Claude Code**
3. 运行状态检查确认配置：
   ```powershell
   .\scripts\status-check.ps1
   ```

---

## 📞 获取帮助

遇到问题？

1. 查看主文档：`README.md`
2. 查看 MCP 管理说明：`MCP_MANAGEMENT.md`
3. 查看配置指南：`CONFIG_GUIDE.md`
4. 运行状态检查：`.\scripts\status-check.ps1`

---

## 🎉 恭喜！

你已经完成了快速初始化！

开始享受集中管理配置的便利吧！

---

**提示**: 定期查看 `README.md` 了解最新功能和使用方法。
