# 虾店通 API 服务

中小商家数字化工具 - 后端 API 服务

## 快速开始

### 本地运行

```bash
npm install
npm start
```

服务将在 `http://localhost:3001` 启动

### API 文档

#### 会员管理
- `GET /api/members` - 获取会员列表
- `GET /api/members/stats` - 获取会员统计
- `GET /api/members/:id` - 获取会员详情
- `POST /api/members` - 新增会员
- `PUT /api/members/:id` - 更新会员

#### 营销活动
- `GET /api/activities` - 获取活动列表

#### 数据看板
- `GET /api/data/dashboard` - 获取数据看板
- `GET /api/data/today` - 获取今日数据

#### 店铺信息
- `GET /api/shop/reminders` - 获取待办提醒
- `GET /api/shop/ai-suggestion` - 获取AI建议

## 技术栈

- Node.js v20+
- Express.js
- CORS
- Body Parser

## 部署

### Railway 部署

1. 访问 https://railway.app
2. 使用 GitHub 登录
3. 创建新项目，选择此仓库
4. 自动部署完成

### 环境变量

- `PORT` - 服务端口（默认 3001）

## 开发

```bash
npm run dev  # 使用 nodemon 开发模式
```

## 许可证

MIT
