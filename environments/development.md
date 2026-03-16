# 开发环境配置

## 📋 配置概览

**文件**: `mcp-config.dev.json`

**激活方式**:
```powershell
.\scripts\switch-env.ps1 -Dev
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

**使用场景**:
- 本地数据库操作
- 数据查询和分析
- 数据库结构管理

---

## 🎯 使用场景

### 1. 日常开发

- 编写代码
- 数据库操作
- 查询数据

### 2. 本地测试

- 测试代码逻辑
- 验证数据库操作

### 3. 学习和练习

- 学习数据库查询
- 练习 MCP 使用

---

## ⚙️ 配置特点

- ✅ 启用 context7
- ❌ 禁用 github（不需要 GitHub 操作）
- 🎯 专注于本地开发工作
- 📦 配置精简，性能最优

---

## 🚀 使用方法

### 1. 切换环境

```powershell
.\scripts\switch-env.ps1 -Dev
```

### 2. 重启 Claude Code

**重要**: 切换环境后必须重启 Claude Code。

### 3. 验证配置

```powershell
.\scripts\status-check.ps1
```

---

## 💡 最佳实践

### 1. 开发工作流

```powershell
# 1. 启动开发环境
.\scripts\switch-env.ps1 -Dev

# 2. 重启 Claude Code

# 3. 开始开发工作
# - 编写代码
# - 操作数据库
# - 查询数据

# 4. 工作完成后
git add .
git commit -m "Update development code"
git push origin main
```

---

### 2. 数据库操作

使用 context7 MCP 进行数据库操作：

```sql
-- 查询示例
SELECT * FROM users WHERE created_at > NOW() - INTERVAL '1 day';

-- 插入示例
INSERT INTO logs (message, timestamp) VALUES ('Test message', NOW());
```

---

### 3. 代码审查

使用 code-reviewer 技能：

```
# Claude Code 会自动触发
/review my-code

# 或手动触发
我需要你审查这段代码...
```

---

## 📊 配置文件

### mcp-config.dev.json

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

---

## 🔗 相关资源

- [MCP 管理说明](../MCP_MANAGEMENT.md)
- [配置指南](../CONFIG_GUIDE.md)
- [快速开始](../QUICK_START.md)

---

## ⚠️ 注意事项

1. **重启 Claude Code**: 切换环境后必须重启
2. **数据库连接**: 确保数据库连接正常
3. **网络连接**: 需要 npm 下载 context7
4. **权限设置**: 确保数据库权限正确

---

## 🎯 总结

开发环境专注于本地开发工作，配置精简高效。

**适合**:
- ✅ 日常开发
- ✅ 本地测试
- ✅ 数据库操作
- ✅ 代码学习和练习

**不适合**:
- ❌ GitHub 操作（需要测试环境）
- ❌ 生产部署（需要生产环境）
