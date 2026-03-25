# Railway 部署指南

> 虾店通 API 部署到 Railway（免费云平台）

---

## 📋 前置条件

1. GitHub 账号（用于登录 Railway）
2. 后端代码已准备好

---

## 🚀 部署步骤

### 第一步：准备代码

✅ 已完成：
- [x] package.json 配置
- [x] src/app.js 入口文件
- [x] .gitignore 文件
- [x] README.md 文档

### 第二步：上传到 GitHub

1. 访问 https://github.com/new
2. 创建新仓库 `shrimp-business-api`
3. 本地初始化 Git：
   ```bash
   cd D:\zll\work\projects\shrimp-business-api
   git init
   git add .
   git commit -m "Initial commit: shrimp-business API"
   git branch -M main
   git remote add origin https://github.com/你的用户名/shrimp-business-api.git
   git push -u origin main
   ```

### 第三步：在 Railway 部署

1. 访问 https://railway.app
2. 点击 **New Project**
3. 选择 **Deploy from GitHub**
4. 授权 GitHub 账号
5. 选择 `shrimp-business-api` 仓库
6. 点击 **Deploy**

### 第四步：配置环境

Railway 会自动检测 Node.js 项目，自动运行：
```bash
npm install
npm start
```

### 第五步：获取公网地址

部署完成后，Railway 会分配一个公网 URL，例如：
```
https://shrimp-business-api-production.up.railway.app
```

---

## 🔧 更新小程序配置

部署成功后，更新小程序的 API 地址：

**文件**：`D:\zll\work\projects\shrimp-business\utils\config.js`

```javascript
// 修改前
apiBase: 'http://localhost:3001/api'

// 修改后
apiBase: 'https://shrimp-business-api-production.up.railway.app/api'
```

---

## ✅ 验证部署

部署完成后，访问以下地址验证：

```
https://shrimp-business-api-production.up.railway.app/api/health
```

应该返回：
```json
{
  "code": 0,
  "status": "ok",
  "message": "虾店通API运行正常",
  "port": 3001
}
```

---

## 📊 Railway 免费额度

- **计算时间**：500 小时/月（足够 24/7 运行）
- **带宽**：无限制
- **数据库**：可选（付费）
- **成本**：完全免费

---

## 🎯 下一步

1. 上传代码到 GitHub
2. 在 Railway 部署
3. 更新小程序 API 地址
4. 在微信开发者工具中测试

---

## 常见问题

**Q: 部署失败怎么办？**
A: 检查 package.json 中的 start 脚本是否正确

**Q: 如何查看日志？**
A: Railway 控制面板 → Logs 标签

**Q: 如何更新代码？**
A: 推送到 GitHub，Railway 会自动重新部署

---

_需要帮助？告诉龙大虾！🦐_
