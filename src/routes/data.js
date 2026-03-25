const express = require('express');
const router = express.Router();

// 获取数据看板
router.get('/dashboard', (req, res) => {
  res.json({
    code: 0,
    data: {
      // 营业额
      revenue: {
        week: 8650,
        trend: 15,
        daily: [
          { day: '一', value: 980 },
          { day: '二', value: 1120 },
          { day: '三', value: 890 },
          { day: '四', value: 1350 },
          { day: '五', value: 1280 },
          { day: '六', value: 1680 },
          { day: '日', value: 1350 }
        ]
      },
      // 客流
      customers: {
        week: 186,
        trend: 8
      },
      // 客单价
      avgPrice: {
        value: 46.5,
        trend: 5
      },
      // 复购率
      repurchaseRate: {
        value: 32,
        trend: 3
      },
      // 沉睡率
      dormantRate: {
        value: 12,
        trend: -2
      },
      // 热销商品
      topProducts: [
        { rank: 1, name: '招牌炒粉', sales: 89, amount: 1335 },
        { rank: 2, name: '奶茶', sales: 67, amount: 1005 },
        { rank: 3, name: '蛋炒饭', sales: 45, amount: 675 },
        { rank: 4, name: '酸辣粉', sales: 38, amount: 570 },
        { rank: 5, name: '牛肉炒面', sales: 32, amount: 640 }
      ],
      // 客流高峰
      peakHours: [
        { label: '早餐 07:00-09:00', percent: 32 },
        { label: '午餐 11:00-13:00', percent: 45 },
        { label: '晚餐 17:00-19:00', percent: 28 }
      ]
    }
  });
});

// 获取今日数据
router.get('/today', (req, res) => {
  res.json({
    code: 0,
    data: {
      revenue: 1280,
      revenueTrend: 12,
      customers: 32,
      customerTrend: 8
    }
  });
});

module.exports = router;
