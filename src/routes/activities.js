const express = require('express');
const router = express.Router();
const activities = require('../data/activities');

// 获取营销活动列表
router.get('/', (req, res) => {
  res.json({
    code: 0,
    data: activities,
    total: activities.length
  });
});

// 获取单个活动
router.get('/:id', (req, res) => {
  const activity = activities.find(a => a.id === parseInt(req.params.id));
  if (activity) {
    res.json({ code: 0, data: activity });
  } else {
    res.json({ code: 404, message: '活动不存在' });
  }
});

// 新增活动
router.post('/', (req, res) => {
  const newActivity = {
    id: activities.length + 1,
    ...req.body,
    sent: 0,
    used: 0,
    createdAt: new Date().toISOString()
  };
  activities.push(newActivity);
  res.json({ code: 0, data: newActivity, message: '创建成功' });
});

// 更新活动
router.put('/:id', (req, res) => {
  const index = activities.findIndex(a => a.id === parseInt(req.params.id));
  if (index !== -1) {
    activities[index] = { ...activities[index], ...req.body };
    res.json({ code: 0, data: activities[index], message: '更新成功' });
  } else {
    res.json({ code: 404, message: '活动不存在' });
  }
});

module.exports = router;
