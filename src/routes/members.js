const express = require('express');
const router = express.Router();
const members = require('../data/members');

// 获取会员列表
router.get('/', (req, res) => {
  const { status, keyword } = req.query;
  let result = [...members];
  
  // 按状态筛选
  if (status && status !== 'all') {
    result = result.filter(m => m.status === status);
  }
  
  // 按关键词搜索
  if (keyword) {
    const kw = keyword.toLowerCase();
    result = result.filter(m => 
      m.name.toLowerCase().includes(kw) || 
      m.phone.includes(kw)
    );
  }
  
  res.json({
    code: 0,
    data: result,
    total: result.length
  });
});

// 获取会员统计
router.get('/stats', (req, res) => {
  const stats = {
    all: members.length,
    new: members.filter(m => m.status === 'new').length,
    old: members.filter(m => m.status === 'old').length,
    dormant: members.filter(m => m.status === 'dormant').length
  };
  res.json({ code: 0, data: stats });
});

// 获取单个会员
router.get('/:id', (req, res) => {
  const member = members.find(m => m.id === parseInt(req.params.id));
  if (member) {
    res.json({ code: 0, data: member });
  } else {
    res.json({ code: 404, message: '会员不存在' });
  }
});

// 新增会员
router.post('/', (req, res) => {
  const newMember = {
    id: members.length + 1,
    ...req.body,
    createdAt: new Date().toISOString()
  };
  members.push(newMember);
  res.json({ code: 0, data: newMember, message: '新增成功' });
});

// 更新会员
router.put('/:id', (req, res) => {
  const index = members.findIndex(m => m.id === parseInt(req.params.id));
  if (index !== -1) {
    members[index] = { ...members[index], ...req.body };
    res.json({ code: 0, data: members[index], message: '更新成功' });
  } else {
    res.json({ code: 404, message: '会员不存在' });
  }
});

module.exports = router;
