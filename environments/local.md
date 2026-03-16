# 个人环境配置

## 📋 配置概览

**文件**: `mcp-config.local.json`

**激活方式**:
```powershell
.\scripts\switch-env.ps1 -Local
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

### 1. 完整功能测试

使用所有 MCP 服务器和插件。

### 2. 个人项目开发

自定义配置，满足个人偏好。

### 3. 功能探索

测试新功能和新插件。

---

## ⚙️ 配置特点

- ✅ 启用所有 MCP 服务器
- ✅ 所有插件启用
- 🎯 完整配置
- 📦 满足个人偏好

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
.\scripts\switch-env.ps1 -Local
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

### 1. 定制配置

根据个人偏好调整配置：

```json
// 在 mcp-config.local.json 中自定义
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

### 2. 插件管理

自定义插件启用状态：

```json
// 在 settings.json 中自定义
{
  "enabledPlugins": {
    "context7@claude-plugins-official": true,
    "document-skills@anthropic-agent-skills": true,
    "frontend-design@claude-plugins-official": true,
    "github@claude-plugins-official": true,
    "pyright-lsp@claude-plugins-official": true,
    "ralph-loop@claude-plugins-official": true,
    "superpowers@claude-plugins-official": true
  }
}
```

---

### 3. 环境变量管理

自定义环境变量：

```json
{
  "env": {
    "ANTHROPIC_AUTH_TOKEN": "your-token",
    "ANTHROPIC_BASE_URL": "https://open.bigmodel.cn/api/anthropic",
    "ANTHROPIC_MODEL": "GLM-4.7-Flash",
    "GITHUB_PERSONAL_ACCESS_TOKEN": "your-token"
  }
}
```

---

## 📊 配置文件

### mcp-config.local.json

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

## 🎨 自定义配置

### 1. 添加自定义技能

```bash
# 创建自定义技能
mkdir .claude/skills/my-skill

# 创建 skill.md
cat > .claude/skills/my-skill/skill.md << 'EOF'
# My Custom Skill

TRIGGER when: code handles my specific case

DO NOT TRIGGER when: code handles other cases
EOF
```

---

### 2. 添加自定义 MCP

```json
{
  "mcpServers": {
    "my-custom-mcp": {
      "command": "npx",
      "args": ["-y", "my-custom-mcp"]
    }
  }
}
```

---

### 3. 添加自定义插件

下载插件到 `~/.claude/plugins/` 目录。

---

## 🔗 相关资源

- [MCP 管理说明](../MCP_MANAGEMENT.md)
- [配置指南](../CONFIG_GUIDE.md)
- [快速开始](../QUICK_START.md)

---

## ⚠️ 注意事项

1. **重启 Claude Code**: 切换环境后必须重启
2. **GitHub Token**: 需要设置 GITHUB_PERSONAL_ACCESS_TOKEN
3. **配置备份**: 定期备份配置文件
4. **版本控制**: 配置变更要提交到 Git

---

## 🎯 总结

个人环境提供完整功能，支持自定义配置。

**适合**:
- ✅ 完整功能测试
- ✅ 个人项目开发
- ✅ 功能探索
- ✅ 自定义配置

**不适合**:
- ❌ 生产部署（使用生产环境）
- ❌ PR 审查（使用测试环境）
