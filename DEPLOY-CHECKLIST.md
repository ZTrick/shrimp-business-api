# 🚀 虾店通 Railway 部署清单

## 📋 部署前检查

- [x] package.json 配置完整
- [x] src/app.js 入口文件正确
- [x] .gitignore 已创建
- [x] README.md 已创建
- [x] 所有依赖已安装

## 🔑 需要的账号

- [ ] GitHub 账号（https://github.com）
- [ ] Railway 账号（https://railway.app）

## 📝 部署步骤

### 步骤 1：创建 GitHub 仓库

```
1. 访问 https://github.com/new
2. Repository name: shrimp-business-api
3. Description: 虾店通 - 后端 API 服务
4. Public（公开）
5. 点击 Create repository
```

**获得的信息**：
- 仓库 URL：`https://github.com/你的用户名/shrimp-business-api.git`

### 步骤 2：上传代码到 GitHub

在项目目录运行：

```bash
git init
git add .
git commit -m "Initial commit: shrimp-business API"
git branch -M main
git remote add origin https://github.com/你的用户名/shrimp-business-api.git
git push -u origin main
```

### 步骤 3：在 Railway 部署

```
1. 访问 https://railway.app
2. 点击 New Project
3. 选择 Deploy from GitHub
4. 授权 GitHub 账号
5. 选择 shrimp-business-api 仓库
6. 点击 Deploy
7. 等待 3-5 分钟部署完成
```

### 步骤 4：获取部署地址

部署完成后，Railway 会显示：
```
https://shrimp-business-api-production.up.railway.app
```

### 步骤 5：更新小程序配置

编辑 `D:\zll\work\projects\shrimp-business\utils\config.js`：

```javascript
const config = {
  // 修改这里
  apiBase: 'https://shrimp-business-api-production.up.railway.app/api',
  isDev: false
};
```

### 步骤 6：测试

在浏览器访问：
```
https://shrimp-business-api-production.up.railway.app/api/health
```

应该返回：
```json
{
  "code": 0,
  "status": "ok",
  "message": "虾店通API运行正常"
}
```

## 🎯 预期结果

| 项目 | 状态 |
|------|------|
| 后端服务 | ✅ 在线 |
| API 可访问 | ✅ 是 |
| 小程序连接 | ✅ 成功 |
| 数据加载 | ✅ 正常 |

## 📞 遇到问题

### 问题 1：GitHub 推送失败

**解决**：
```bash
git config --global user.name "你的名字"
git config --global user.email "你的邮箱"
git push -u origin main
```

### 问题 2：Railway 部署失败

**检查**：
1. package.json 中 start 脚本是否正确
2. 是否有 node_modules 文件夹（应该在 .gitignore 中）
3. Railway 日志中的错误信息

### 问题 3：小程序无法连接

**检查**：
1. API 地址是否正确
2. 是否使用 HTTPS
3. 微信开发者工具是否关闭了域名校验

## ✅ 完成标志

当以下条件都满足时，部署成功：

- [x] GitHub 仓库已创建
- [x] 代码已推送到 GitHub
- [x] Railway 部署完成
- [x] 公网地址可访问
- [x] API 返回正确数据
- [x] 小程序成功连接

---

**预计时间**：15-20 分钟

**成本**：完全免费（Railway 免费额度）

---

_龙大虾，准备好了吗？🦐_
