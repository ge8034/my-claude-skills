# MCP 管理说明

本文档说明如何管理和使用 MCP（Model Context Protocol）服务器。

## 📋 MCP 配置文件

仓库包含以下 MCP 配置文件：

| 文件名 | 说明 | 提交到 Git |
|--------|------|-----------|
| `mcp-config.json` | 当前激活的 MCP 配置 | ✅ 是 |
| `mcp-config.dev.json` | 开发环境配置 | ✅ 是 |
| `mcp-config.prod.json` | 生产环境配置 | ✅ 是 |
| `mcp-config.test.json` | 测试环境配置 | ✅ 是 |
| `mcp-config.local.json` | 个人环境配置 | ❌ 否 |

---

## 🔧 MCP 服务器

### 已安装的 MCP 服务器

#### 1. Context7

**用途**: 数据库操作和查询

**配置**:
```json
{
  "context7": {
    "command": "npx",
    "args": ["-y", "@upstash/context7-mcp"]
  }
}
```

**状态**: ✅ 已启用

---

#### 2. GitHub

**用途**: GitHub API 访问，操作 PR、Issue 等

**配置**:
```json
{
  "github": {
    "type": "http",
    "url": "https://api.githubcopilot.com/mcp/",
    "headers": {
      "Authorization": "Bearer ${GITHUB_PERSONAL_ACCESS_TOKEN}"
    }
  }
}
```

**状态**: ❌ 默认禁用（需要时启用）

**使用前提**: 需要设置 `GITHUB_PERSONAL_ACCESS_TOKEN` 环境变量

**获取 Token**:
1. 访问 https://github.com/settings/tokens
2. 点击 "Generate new token (classic)"
3. 选择权限：`repo`、`public_repo`、`workflow` 等
4. 生成并复制 Token

---

## 🎯 使用场景

### 场景 1: 本地开发（默认）

**配置**: `mcp-config.dev.json`

```json
{
  "mcpServers": {
    "context7": {
      "command": "npx",
      "args": ["-y", "@upstash/context7-mcp"]
    }
  }
}
```

**说明**: 仅启用 context7，适合日常开发工作。

---

### 场景 2: 操作 GitHub PR

**配置**: 切换到 `mcp-config.test.json`（启用 github）

**步骤**:
```powershell
.\scripts\switch-env.ps1 -Test
```

**然后**:
1. 设置 GitHub Token：
   ```powershell
   $env:GITHUB_PERSONAL_ACCESS_TOKEN = "your_token_here"
   ```

2. 重启 Claude Code

3. 使用相关技能：
   - `/review-pr` - 审查 PR
   - `/create-pr` - 创建 PR

---

### 场景 3: 生产部署

**配置**: `mcp-config.prod.json`

**说明**: 仅启用 context7，最小化配置，适合生产环境。

---

### 场景 4: 个人环境

**配置**: `mcp-config.local.json`

**说明**: 启用所有 MCP 服务器，完全配置。

---

## 🛠️ MCP 管理操作

### 查看当前配置

```powershell
.\scripts\status-check.ps1
```

### 添加新的 MCP 服务器

1. 编辑对应的配置文件（如 `mcp-config.dev.json`）
2. 添加新服务器配置：
   ```json
   {
     "mcpServers": {
       "context7": {
         "command": "npx",
         "args": ["-y", "@upstash/context7-mcp"]
       },
       "your-server": {
         "command": "npx",
         "args": ["-y", "your-package-name"]
       }
     }
   }
   ```
3. 提交更改：
   ```powershell
   git add .
   git commit -m "Add new MCP server"
   git push origin main
   ```
4. 在其他设备拉取：`git pull origin main`

---

### 修改现有 MCP 配置

1. 编辑 `mcp-config.json`（主配置）
2. 提交并推送：
   ```powershell
   git add mcp-config.json
   git commit -m "Update MCP configuration"
   git push origin main
   ```

---

## ⚠️ 注意事项

### 1. Token 安全

**重要**: GitHub MCP 需要 Personal Access Token，但不要将 Token 硬编码在脚本或配置文件中。

**推荐方式**:
- 使用环境变量：
  ```powershell
  $env:GITHUB_PERSONAL_ACCESS_TOKEN = "your_token_here"
  ```
- 在系统环境变量中设置
- 使用 .env 文件（但不要提交到 Git）

---

### 2. 网络依赖

所有 MCP 服务器都通过 npm 安装和运行，需要网络连接。

---

### 3. 重启 Claude Code

修改 MCP 配置后，**必须重启 Claude Code** 才能使新配置生效。

---

### 4. 版本兼容性

MCP 协议正在发展中，请定期更新到最新版本：
```bash
npx -y @upstash/context7-mcp@latest
```

---

## 📚 相关资源

- [MCP 协议规范](https://modelcontextprotocol.io)
- [Claude Code MCP 文档](https://docs.claude.ai)
- [Context7 MCP](https://www.npmjs.com/package/@upstash/context7-mcp)
- [GitHub Copilot MCP](https://github.com/features/copilot/mcp)

---

## 🔗 集成其他 MCP 服务器

### 常见 MCP 服务器列表

| 服务器 | 包名 | 用途 |
|--------|------|------|
| Context7 | @upstash/context7-mcp | 数据库操作 |
| GitHub | (内置) | GitHub API |
| Filesystem | @modelcontextprotocol/server-filesystem | 文件系统访问 |
| SQLite | @modelcontextprotocol/server-sqlite | SQLite 数据库 |
| Puppeteer | @modelcontextprotocol/server-puppeteer | 浏览器自动化 |

### 添加示例

以 SQLite 为例：

1. 在 `mcp-config.dev.json` 中添加：
   ```json
   {
     "mcpServers": {
       "context7": {
         "command": "npx",
         "args": ["-y", "@upstash/context7-mcp"]
       },
       "sqlite": {
         "command": "npx",
         "args": ["-y", "@modelcontextprotocol/server-sqlite", "--db-path", "./database.db"]
       }
     }
   }
   ```

2. 保存文件，重启 Claude Code

3. 测试连接：
   ```sql
   -- 应该能连接到 SQLite
   SELECT * FROM users LIMIT 10;
   ```

---

## 🎯 最佳实践

1. **使用环境变量**：敏感信息（如 Token）使用环境变量，不要硬编码
2. **定期备份**：使用 `backup.ps1` 定期备份配置
3. **版本控制**：所有 MCP 配置都应该在 Git 中
4. **最小权限**：GitHub Token 只授予必要的权限
5. **定期更新**：定期更新 MCP 服务器到最新版本
6. **测试配置**：在切换环境前测试配置是否正常工作
