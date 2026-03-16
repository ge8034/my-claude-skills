# 🎭 Claude Skills 仓库

个人 Claude 技能配置库，集中管理 Skills、MCP、Plugin、Agent、Hooks，实现跨设备同步和版本控制。

## 📋 目录

- [功能特性](#功能特性)
- [仓库结构](#仓库结构)
- [快速开始](#快速开始)
- [使用指南](#使用指南)
- [环境配置](#环境配置)
- [管理脚本](#管理脚本)
- [常见问题](#常见问题)

---

## ✨ 功能特性

- ✅ **集中管理** - 统一管理所有 Claude 配置
- ✅ **多环境支持** - 开发、生产、测试、个人环境独立配置
- ✅ **跨设备同步** - 通过 Git 同步配置到多台设备
- ✅ **版本控制** - 所有配置都有 Git 历史记录
- ✅ **快速切换** - 一键切换不同环境配置
- ✅ **备份恢复** - 定期备份配置，随时恢复
- ✅ **自动化脚本** - 提供 PowerShell 脚本简化操作
- ✅ **Agent 支持** - 预置调试专家和代码审查员 Agent
- ✅ **自定义技能** - 包含 UI/UX 设计系统等自定义技能
- ✅ **插件管理** - 集中管理所有插件配置

---

## 📁 仓库结构

```
D:\Claude-Skills/
├── README.md                     # 主文档
├── MCP_MANAGEMENT.md            # MCP 管理说明
├── CONFIG_GUIDE.md              # 配置指南
├── QUICK_START.md               # 快速开始指南
│
├── mcp-config.json               # 当前 MCP 配置
├── mcp-config.dev.json          # 开发环境配置
├── mcp-config.prod.json         # 生产环境配置
├── mcp-config.test.json         # 测试环境配置
├── mcp-config.local.json        # 个人环境配置（不提交）
│
├── settings.json                 # Claude 全局设置
├── settings-template.json       # 设置模板
│
├── .claude/
│   ├── skills/                  # 所有技能文件
│   │   ├── code-reviewer/
│   │   ├── frontend-code-review/
│   │   ├── fix/
│   │   ├── explain-code/
│   │   ├── find-skills/
│   │   ├── simplify/
│   │   ├── update-docs/
│   │   ├── pr-creator/
│   │   ├── fullstack-developer/
│   │   ├── frontend-design/
│   │   ├── webapp-testing/
│   │   ├── cache-components/
│   │   ├── codebase-visualizer/
│   │   └── ui-ux-pro-max/       # 自定义 UI/UX 技能
│   ├── agents/                  # 自定义 Agent
│   │   ├── debugger-expert.md
│   │   └── 代码审查员.md
│   └── hooks/                   # 自定义 Hooks
│
├── templates/                   # 配置模板
│   ├── mcp-template.json
│   └── settings-template.json
│
├── scripts/                     # 管理脚本
│   ├── init-repo.ps1           # 初始化仓库
│   ├── sync-config.ps1         # 同步配置
│   ├── switch-env.ps1          # 切换环境
│   ├── status-check.ps1        # 状态检查
│   ├── backup.ps1              # 备份配置
│   └── update-all.ps1          # 更新所有配置
│
└── environments/                # 环境说明
    ├── development.md
    ├── production.md
    ├── testing.md
    └── local.md
```

---

## 🚀 快速开始

### 1. 克隆仓库

```powershell
cd D:\
git clone https://github.com/ge8034/my-claude-skills.git
cd my-claude-skills
```

### 2. 初始化 Git 仓库

```powershell
.\scripts\init-repo.ps1
```

### 3. 检查状态

```powershell
.\scripts\status-check.ps1
```

### 4. 同步配置

```powershell
.\scripts\sync-config.ps1 -Pull
```

---

## 📖 使用指南

### 检查当前状态

```powershell
.\scripts\status-check.ps1
```

查看所有已安装的技能、MCP 服务器、插件配置和 Git 状态。

### 切换环境

```powershell
# 切换到开发环境
.\scripts\switch-env.ps1 -Dev

# 切换到生产环境
.\scripts\switch-env.ps1 -Prod

# 切换到测试环境
.\scripts\switch-env.ps1 -Test

# 切换到个人环境
.\scripts\switch-env.ps1 -Local
```

切换后**必须重启 Claude Code**。

### 同步配置

```powershell
# 从 GitHub 拉取配置
.\scripts\sync-config.ps1 -Pull

# 推送本地配置到 GitHub
.\scripts\sync-config.ps1 -Push
```

### 备份配置

```powershell
# 创建备份
.\scripts\backup.ps1 -Create

# 恢复备份
.\scripts\backup.ps1 -Restore
```

### 更新所有配置

```powershell
# 检查并更新所有配置
.\scripts\update-all.ps1
```

---

## 🔧 环境配置

### 开发环境 (Dev)

**特点**：
- 启用 context7
- 禁用 github（不需要 GitHub 操作）

**使用场景**：
- 本地开发
- 日常编程工作

### 生产环境 (Prod)

**特点**：
- 启用 context7
- 禁用 github（最小化配置）

**使用场景**：
- 生产部署
- CI/CD 环境

### 测试环境 (Test)

**特点**：
- 启用 context7
- 启用 github

**使用场景**：
- 测试使用
- PR 审查

### 个人环境 (Local)

**特点**：
- 启用所有 MCP 服务器
- 完整配置

**使用场景**：
- 个人偏好配置
- 所有功能开启

详细说明请查看 [环境配置](environments/) 目录。

---

## 🎯 已安装的技能

### Claude Code 技能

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

### 自定义技能

| 技能 | 用途 | 来源 |
|------|------|------|
| ui-ux-pro-max | UI/UX 设计系统 | GuanDan2 项目 |

---

## 🤖 自定义 Agent

| Agent | 用途 | 文件 |
|-------|------|------|
| debugger-expert | 调试专家 Agent | agents/debugger-expert.md |
| 代码审查员 | 代码审查员 Agent | agents/代码审查员.md |

---

## 🛠️ 管理脚本

| 脚本 | 功能 | 使用示例 |
|------|------|----------|
| `init-repo.ps1` | 初始化 Git 仓库 | `.\scripts\init-repo.ps1` |
| `sync-config.ps1` | 同步配置到 GitHub | `.\scripts\sync-config.ps1 -Pull` |
| `switch-env.ps1` | 切换环境 | `.\scripts\switch-env.ps1 -Dev` |
| `status-check.ps1` | 检查状态 | `.\scripts\status-check.ps1` |
| `backup.ps1` | 备份/恢复配置 | `.\scripts\backup.ps1 -Create` |
| `update-all.ps1` | 更新所有配置 | `.\scripts\update-all.ps1` |

---

## ❓ 常见问题

### Q1: 切换环境后配置没有生效？

**A**: 必须重启 Claude Code 才能使新配置生效。

### Q2: 如何添加新的 MCP 服务器？

**A**:
1. 编辑对应的 mcp-config.{env}.json 文件
2. 添加新的服务器配置
3. 提交更改：`git add .` 和 `git commit -m "Add new MCP server"`
4. 推送到 GitHub：`git push origin main`

### Q3: 如何同步到其他设备？

**A**:
```powershell
# 在新设备上
git clone https://github.com/ge8034/my-claude-skills.git
cd my-claude-skills
.\scripts\sync-config.ps1 -Pull
```

### Q4: 配置被覆盖了怎么办？

**A**: 使用备份功能恢复：
```powershell
.\scripts\backup.ps1 -Restore
```

### Q5: 如何禁用某个插件？

**A**: 编辑 `settings.json` 文件，设置对应的插件为 `false`：
```json
"enabledPlugins": {
  "context7@claude-plugins-official": true,
  "document-skills@anthropic-agent-skills": false
}
```

---

## 📚 相关文档

- [MCP 管理说明](MCP_MANAGEMENT.md)
- [配置指南](CONFIG_GUIDE.md)
- [快速开始](QUICK_START.md)
- [环境配置详情](environments/)

---

## 🤝 贡献

欢迎提交 Issue 和 Pull Request！

---

## 📄 许可证

MIT License

---

**提示**: 定期使用 `status-check.ps1` 检查配置状态，确保配置同步和更新。
