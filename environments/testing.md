# 测试环境配置

## 📋 配置概览

**文件**: `mcp-config.test.json`

**激活方式**:
```powershell
.\scripts\switch-env.ps1 -Test
```

---

## 🔧 MCP 配置

### 启用的 MCP 服务器

#### ✅ context7

**用途**: 数据库操作和查询

**配置**:
```json
"context7": {
  "command": "npx",
  "args": ["-y", "@upstash/context7-mcp"]
}
```

**状态**: ✅ 启用

---

#### ✅ github

**用途**: GitHub API 访问，操作 PR、Issue 等

**配置**:
```json
"github": {
  "type": "http",
  "url": "https://api.githubcopilot.com/mcp/",
  "headers": {
    "Authorization": "Bearer ${GITHUB_PERSONAL_ACCESS_TOKEN}"
  }
}
```

**状态**: ✅ 启用

**使用前提**: 需要设置 `GITHUB_PERSONAL_ACCESS_TOKEN` 环境变量

---

## 🎯 使用场景

### 1. PR 审查

使用 `/review-pr` 技能审查代码变更。

### 2. Issue 管理

使用 GitHub MCP 创建和管理 Issue。

### 3. 测试验证

测试功能和修复。

---

## ⚙️ 配置特点

- ✅ 启用 context7
- ✅ 启用 github
- 🎯 支持所有功能
- 🧪 适合测试和审查

---

## 🚀 使用方法

### 1. 设置 GitHub Token

```powershell
# 临时设置
$env:GITHUB_PERSONAL_ACCESS_TOKEN = "your_token_here"

# 或设置系统环境变量（永久）
[System.Environment]::SetEnvironmentVariable("GITHUB_PERSONAL_ACCESS_TOKEN", "your_token_here", "User")
```

---

### 2. 切换环境

```powershell
.\scripts\switch-env.ps1 -Test
```

---

### 3. 重启 Claude Code

**重要**: 切换环境后必须重启 Claude Code。

---

### 4. 验证配置

```powershell
.\scripts\status-check.ps1
```

---

## 💡 最佳实践

### 1. PR 审查工作流

```powershell
# 1. 确认环境
.\scripts\switch-env.ps1 -Test

# 2. 重启 Claude Code

# 3. 审查 PR
# 使用 /review-pr 技能

# 4. 提交审查意见
# 记录问题和建议

# 5. 关闭 PR 或创建 Issue
```

---

### 2. Issue 管理

使用 GitHub MCP 创建和管理 Issue：

```bash
# 创建 Issue
create-issue --title "Bug: login page doesn't work" --body "User cannot login..."

# 查看 Issues
list-issues --state open

# 关闭 Issue
close-issue --issue-id 123
```

---

### 3. 测试验证

```powershell
# 使用 webapp-testing 技能
# 自动打开浏览器测试应用
```

---

## 📊 配置文件

### mcp-config.test.json

```json
{
  "mcpServers": {
    "context7": {
      "command": "npx",
      "args": ["-y", "@upstash/context7-mcp"]
    },
    "github": {
      "type": "http",
      "url": "https://api.githubcopilot.com/mcp/",
      "headers": {
        "Authorization": "Bearer ${GITHUB_PERSONAL_ACCESS_TOKEN}"
      }
    }
  }
}
```

---

## 🔗 相关资源

- [MCP 管理说明](../MCP_MANAGEMENT.md)
- [配置指南](../CONFIG_GUIDE.md)
- [快速开始](../QUICK_START.md)

---

## ⚠️ 注意事项

1. **重启 Claude Code**: 切换环境后必须重启
2. **GitHub Token**: 需要设置 GITHUB_PERSONAL_ACCESS_TOKEN
3. **Token 安全**: 不要硬编码 Token，使用环境变量
4. **权限控制**: Token 只授予必要的权限

---

## 🎯 总结

测试环境支持完整的 GitHub 功能，适合 PR 审查和 Issue 管理。

**适合**:
- ✅ PR 审查
- ✅ Issue 管理
- ✅ 功能测试
- ✅ 代码审查

**不适合**:
- ❌ 生产部署（使用生产环境）
- ❌ 日常开发（使用开发环境）
