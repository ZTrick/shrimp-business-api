const express = require('express');
const router = express.Router();

// 获取店铺信息
router.get('/', (req, res) => {
  res.json({
    code: 0,
    data: {
      id: 1,
      name: '王记炒粉店',
      avatar: '🏪',
      level: '标准版会员',
      owner: '王老板',
      phone: '138****8888',
      address: 'XX市XX区XX街道',
      createdAt: '2026-01-01'
    }
  });
});

// 更新店铺信息
router.put('/', (req, res) => {
  res.json({
    code: 0,
    message: '更新成功',
    data: req.body
  });
});

// 获取待办提醒
router.get('/reminders', (req, res) => {
  res.json({
    code: 0,
    data: [
      {
        id: 1,
        icon: '👤',
        title: '王阿姨预约了今天 14:00 美甲',
        desc: '⏰ 还有2小时',
        type: 'appointment'
      },
      {
        id: 2,
        icon: '😴',
        title: '李哥 30天没来了',
        desc: '💡 建议发送唤醒优惠券',
        type: 'dormant'
      }
    ]
  });
});

// 获取AI经营建议
router.get('/ai-suggestion', (req, res) => {
  res.json({
    code: 0,
    data: {
      suggestion: '今天周三，客流通常较少。建议：\n• 推出"周三特惠"活动\n• 给沉睡客户发优惠券唤醒'
    }
  });
});

module.exports = router;
