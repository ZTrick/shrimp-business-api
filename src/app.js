const express = require('express');
const cors = require('cors');
const bodyParser = require('body-parser');

const app = express();
const PORT = process.env.PORT || 3001;

// 中间件
app.use(cors());
app.use(bodyParser.json());
app.use(bodyParser.urlencoded({ extended: true }));

// ===== 请求日志中间件 =====
app.use((req, res, next) => {
  const start = Date.now();
  const time = new Date().toISOString().replace('T', ' ').substring(0, 19);

  // 响应结束时打印日志
  res.on('finish', () => {
    const ms = Date.now() - start;
    const status = res.statusCode;
    const icon = status < 400 ? 'OK ' : 'ERR';
    console.log(`[${time}] ${icon} ${req.method} ${req.path} ${status} ${ms}ms`);
  });

  next();
});

// 路由
const memberRoutes = require('./routes/members');
const activityRoutes = require('./routes/activities');
const dataRoutes = require('./routes/data');
const shopRoutes = require('./routes/shop');

app.use('/api/members', memberRoutes);
app.use('/api/activities', activityRoutes);
app.use('/api/data', dataRoutes);
app.use('/api/shop', shopRoutes);

// 健康检查
app.get('/api/health', (req, res) => {
  res.json({ code: 0, status: 'ok', message: '虾店通API运行正常', port: PORT });
});

// 404 处理
app.use((req, res) => {
  console.log(`[404] ${req.method} ${req.path}`);
  res.status(404).json({ code: 404, message: '接口不存在' });
});

// 错误处理
app.use((err, req, res, next) => {
  console.error(`[ERR] ${req.method} ${req.path}`, err.message);
  res.status(500).json({ code: 500, message: '服务器内部错误' });
});

// 启动服务器
app.listen(PORT, () => {
  console.log('================================');
  console.log(`  虾店通 API 服务已启动`);
  console.log(`  地址: http://localhost:${PORT}`);
  console.log(`  时间: ${new Date().toLocaleString('zh-CN')}`);
  console.log('================================');
});
