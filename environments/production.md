# 生产环境配置

## 📋 配置概览

**文件**: `mcp-config.prod.json`

**激活方式**:
```powershell
.\scripts\switch-env.ps1 -Prod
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
- 生产环境数据库操作
- 数据查询和分析
- 数据库维护和优化

---

## 🎯 使用场景

### 1. 生产部署

- CI/CD 流水线
- 自动化部署
- 环境检查

### 2. 生产监控

- 数据查询
- 性能分析
- 问题排查

### 3. 数据维护

- 数据备份
- 数据清理
- 性能优化

---

## ⚙️ 配置特点

- ✅ 启用 context7
- ❌ 禁用 github（最小化配置，提高安全性）
- 🎯 专注于生产环境
- 🛡️ 安全第一
- ⚡ 性能优化

---

## 🚀 使用方法

### 1. 切换环境

```powershell
.\scripts\switch-env.ps1 -Prod
```

### 2. 重启 Claude Code

**重要**: 切换环境后必须重启 Claude Code。

### 3. 验证配置

```powershell
.\scripts\status-check.ps1
```

---

## 💡 最佳实践

### 1. 部署工作流

```powershell
# 1. 确认环境
.\scripts\switch-env.ps1 -Prod

# 2. 重启 Claude Code

# 3. 验证配置
.\scripts\status-check.ps1

# 4. 执行部署
# - CI/CD 操作
# - 环境检查
# - 数据库迁移

# 5. 记录部署
git add .
git commit -m "Production deployment: feature-x"
git push origin main
```

---

### 2. 生产监控

定期查询生产数据库：

```sql
-- 查询系统状态
SELECT COUNT(*) as total_users FROM users;

-- 查询错误日志
SELECT * FROM error_logs ORDER BY created_at DESC LIMIT 10;

-- 查询性能指标
SELECT * FROM performance_metrics WHERE timestamp > NOW() - INTERVAL '1 hour';
```

---

### 3. 数据维护

```powershell
# 定期备份
.\scripts\backup.ps1 -Create

# 查看备份
dir D:\Claude-Skills\backup
```

---

## 📊 配置文件

### mcp-config.prod.json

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

## 🔒 安全注意事项

### 1. 权限控制

- ✅ 最小权限原则
- ✅ 限制数据库访问
- ✅ 审查所有操作

### 2. 监控和日志

- ✅ 记录所有数据库操作
- ✅ 监控性能指标
- ✅ 定期检查日志

### 3. 备份和恢复

- ✅ 定期备份数据
- ✅ 测试备份恢复
- ✅ 制定恢复计划

---

## 📈 性能优化

### 1. 查询优化

- 使用索引
- 优化 SQL 查询
- 避免全表扫描

### 2. 缓存策略

- 使用 Redis 缓存
- 减少数据库查询
- 优化数据结构

### 3. 监控工具

- 查询性能指标
- 监控慢查询
- 优化瓶颈

---

## 🔄 更新和维护

### 1. 定期更新

```powershell
# 检查配置更新
.\scripts\update-all.ps1

# 更新 MCP 服务器
npx -y @upstash/context7-mcp@latest
```

### 2. 配置备份

```powershell
# 创建备份
.\scripts\backup.ps1 -Create

# 备份文件存储在 backup/ 目录
```

### 3. 日志记录

```bash
# 查看配置历史
git log --oneline -- mcp-config.prod.json

# 查看特定配置历史
git log --follow -p -- mcp-config.prod.json
```

---

## 🎯 生产环境检查清单

部署到生产环境前，请确认：

- ✅ 配置已切换到生产环境
- ✅ Claude Code 已重启
- ✅ 状态检查通过
- ✅ 数据库连接正常
- ✅ 备份已创建
- ✅ 日志已配置
- ✅ 监控已启用
- ✅ 回滚计划已准备

---

## ⚠️ 注意事项

1. **重启 Claude Code**: 切换环境后必须重启
2. **数据库连接**: 确保生产数据库连接正常
3. **权限设置**: 确保数据库权限最小化
4. **备份优先**: 执行重要操作前先备份
5. **测试先行**: 在测试环境验证后再部署

---

## 📞 故障排查

### 问题 1: 连接失败

**症状**: context7 连接数据库失败

**解决**:
```bash
# 检查数据库连接
ping database-server

# 检查防火墙设置
# 确保端口开放

# 检查网络连接
ping database-server
```

---

### 问题 2: 权限错误

**症状**: 数据库操作权限不足

**解决**:
```sql
-- 授予必要权限
GRANT SELECT, INSERT, UPDATE, DELETE ON database TO user;

-- 验证权限
SHOW GRANTS FOR user;
```

---

### 问题 3: 性能问题

**症状**: 查询响应慢

**解决**:
```sql
-- 分析查询性能
EXPLAIN ANALYZE query;

-- 添加索引
CREATE INDEX idx_users_email ON users(email);

-- 优化查询
SELECT * FROM users WHERE email = 'test@example.com' LIMIT 1;
```

---

## 🔗 相关资源

- [MCP 管理说明](../MCP_MANAGEMENT.md)
- [配置指南](../CONFIG_GUIDE.md)
- [快速开始](../QUICK_START.md)

---

## 🎯 总结

生产环境配置专注于安全性和性能，配置精简高效。

**适合**:
- ✅ 生产部署
- ✅ CI/CD 流水线
- ✅ 生产监控
- ✅ 数据维护

**不适合**:
- ❌ 开发工作（使用开发环境）
- ❌ PR 审查（使用测试环境）
