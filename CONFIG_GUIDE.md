# 配置指南

本文档详细介绍如何配置和使用 Claude Skills 仓库中的各种配置。

---

## 📋 目录

- [Settings 配置](#settings-配置)
- [MCP 配置](#mcp-配置)
- [技能配置](#技能配置)
- [插件配置](#插件配置)
- [环境变量](#环境变量)
- [最佳实践](#最佳实践)

---

## Settings 配置

### 文件位置

- `settings.json` - 当前使用的配置
- `settings-template.json` - 配置模板

### 配置结构

```json
{
  "enabledPlugins": {
    "插件名@来源": true/false
  },
  "env": {
    "环境变量名": "值"
  },
  "model": "使用的模型"
}
```

---

### 已安装的插件

| 插件 | 来源 | 用途 | 状态 |
|------|------|------|------|
| context7 | claude-plugins-official | 数据库 MCP | ✅ 启用 |
| document-skills | anthropic-agent-skills | 文档管理 | ✅ 启用 |
| frontend-design | claude-plugins-official | 前端设计 | ✅ 启用 |
| github | claude-plugins-official | GitHub MCP | ❌ 禁用 |
| pyright-lsp | claude-plugins-official | Python 类型检查 | ✅ 启用 |
| ralph-loop | claude-plugins-official | Python 循环功能 | ✅ 启用 |
| superpowers | claude-plugins-official | 超级能力 | ✅ 启用 |

---

### 启用/禁用插件

编辑 `settings.json`：

```json
{
  "enabledPlugins": {
    "context7@claude-plugins-official": true,
    "document-skills@anthropic-agent-skills": true,
    "frontend-design@claude-plugins-official": true,
    "github@claude-plugins-official": true,  // 改为 true 启用
    "pyright-lsp@claude-plugins-official": true,
    "ralph-loop@claude-plugins-official": true,
    "superpowers@claude-plugins-official": true
  }
}
```

修改后**必须重启 Claude Code**。

---

## MCP 配置

### 文件位置

- `mcp-config.json` - 当前 MCP 配置
- `mcp-config.dev.json` - 开发环境配置
- `mcp-config.prod.json` - 生产环境配置
- `mcp-config.test.json` - 测试环境配置
- `mcp-config.local.json` - 个人环境配置

### 配置结构

```json
{
  "mcpServers": {
    "服务器名": {
      "command": "命令",
      "args": ["参数1", "参数2"]
    }
  }
}
```

---

### 配置说明

#### context7

**用途**: 数据库操作和查询

```json
"context7": {
  "command": "npx",
  "args": ["-y", "@upstash/context7-mcp"]
}
```

**配置参数**:
- `-y`: 自动确认安装
- `@upstash/context7-mcp`: MCP 服务器包名

---

#### github

**用途**: GitHub API 访问，操作 PR、Issue 等

```json
"github": {
  "type": "http",
  "url": "https://api.githubcopilot.com/mcp/",
  "headers": {
    "Authorization": "Bearer ${GITHUB_PERSONAL_ACCESS_TOKEN}"
  }
}
```

**配置参数**:
- `type`: MCP 类型（http）
- `url`: GitHub MCP API 地址
- `Authorization`: 认证方式（使用环境变量）

**使用前提**:
1. 在 GitHub 生成 Personal Access Token
2. 设置环境变量：`GITHUB_PERSONAL_ACCESS_TOKEN`

---

## 技能配置

### 文件位置

`.claude/skills/` 目录下的每个子目录代表一个技能。

---

### 已安装的技能

| 技能 | 用途 | 触发方式 |
|------|------|----------|
| code-reviewer | 审查代码 | 自动触发 |
| frontend-code-review | 审查前端代码 | 自动触发 |
| explain-code | 解释代码 | 自动触发 |
| find-skills | 查找技能 | 自动触发 |
| fix | 修复代码问题 | 自动触发 |
| simplify | 简化代码 | 自动触发 |
| update-docs | 更新文档 | 自动触发 |
| pr-creator | 创建 PR | 自动触发 |
| fullstack-developer | 全栈开发 | 自动触发 |
| frontend-design | 前端设计 | 自动触发 |
| webapp-testing | Web 应用测试 | 自动触发 |
| cache-components | Next.js 缓存组件指导 | 自动触发 |
| codebase-visualizer | 代码库可视化 | 自动触发 |

---

### 技能配置文件

每个技能目录下都有一个 `skill.md` 文件，定义了技能的行为。

**触发规则**:
```markdown
TRIGGER when: code imports `xxxx`/`@xxxx`/`yyyyy`

DO NOT TRIGGER when: code imports `zzzz`/`wwww`/`vvvv`
```

---

### 自定义技能

#### 1. 创建新技能目录

```bash
mkdir .claude/skills/my-custom-skill
```

#### 2. 创建 skill.md 文件

```markdown
# My Custom Skill

## 📝 描述
这个技能用于...

## 🎯 触发条件
TRIGGER when: code handles X and Y

## ❌ 不触发条件
DO NOT TRIGGER when: code handles Z

## 🚀 执行内容
执行步骤...

## 📚 示例
示例代码...
```

#### 3. 测试技能

```bash
# 询问 Claude "你的技能"
```

---

## 插件配置

### 已安装的插件列表

插件存储在 `C:\Users\Administrator\.claude\plugins\` 目录。

### 安装插件

Claude Code 会自动从市场安装插件。手动安装：

```bash
# 下载插件包
# 解压到 ~/.claude/plugins/

# 重启 Claude Code
```

### 禁用插件

编辑 `settings.json`，将对应插件设置为 `false`：
```json
"enabledPlugins": {
  "plugin-name@source": false
}
```

---

## 环境变量

### Claude 环境变量

在 `settings.json` 的 `env` 字段中配置：

```json
"env": {
  "ANTHROPIC_AUTH_TOKEN": "your-token",
  "ANTHROPIC_BASE_URL": "https://api.open.bigmodel.cn/api/anthropic",
  "ANTHROPIC_MODEL": "GLM-4.7-Flash"
}
```

---

### 环境变量说明

| 变量名 | 说明 | 示例值 |
|--------|------|--------|
| ANTHROPIC_AUTH_TOKEN | API 认证令牌 | sk-xxxx |
| ANTHROPIC_BASE_URL | API 基础 URL | https://api.open.bigmodel.cn/api/anthropic |
| ANTHROPIC_MODEL | 默认模型 | GLM-4.7-Flash |
| ANTHROPIC_DEFAULT_HAIKU_MODEL | Haiku 模型 | GLM-4.7-Flash |
| ANTHROPIC_DEFAULT_OPUS_MODEL | Opus 模型 | GLM-4.7-Flash |
| ANTHROPIC_DEFAULT_SONNET_MODEL | Sonnet 模型 | GLM-4.7-Flash |
| ANTHROPIC_REASONING_MODEL | 推理模型 | GLM-4.7-Flash |
| GITHUB_PERSONAL_ACCESS_TOKEN | GitHub Token | ghp_xxxxx |

---

## 最佳实践

### 1. 配置管理

- ✅ 定期备份配置：使用 `backup.ps1`
- ✅ 版本控制：所有配置都在 Git 中
- ✅ 环境隔离：使用不同的环境配置
- ✅ 文档记录：修改配置时更新文档

---

### 2. 安全性

- ✅ 使用环境变量存储敏感信息
- ✅ 不要在代码中硬编码 Token
- ✅ 定期更新 Token
- ✅ 使用最小权限原则

---

### 3. 可维护性

- ✅ 定期检查配置状态：`status-check.ps1`
- ✅ 定期更新技能：`update-all.ps1`
- ✅ 提交前检查：`git status`
- ✅ 使用模板创建新配置

---

### 4. 协作

- ✅ 使用 Git 分支管理不同配置
- ✅ 提交时写清晰的提交信息
- ✅ 定期同步到 GitHub
- ✅ 在团队中分享配置

---

## 📚 常见问题

### Q: 修改配置后没有生效？

A: **必须重启 Claude Code**。

### Q: 如何导出当前配置？

A:
```powershell
# 复制配置文件
Copy-Item "settings.json" "backup/settings_$(Get-Date -Format 'yyyyMMdd').json"
```

### Q: 如何恢复默认配置？

A: 使用备份功能恢复：
```powershell
.\scripts\backup.ps1 -Restore
```

### Q: 插件安装失败怎么办？

A:
1. 检查网络连接
2. 清除缓存：`C:\Users\Administrator\.claude\cache`
3. 重启 Claude Code
4. 重新安装插件

---

## 📞 获取帮助

如有问题，请：
1. 查看常见问题部分
2. 检查日志文件
3. 提交 Issue
