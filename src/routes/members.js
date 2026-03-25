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
  const { name, phone, level, tags } = req.body;
  
  // 验证必填字段
  if (!name || !phone) {
    return res.status(400).json({ 
      code: 400, 
      message: '名字和手机号不能为空' 
    });
  }
  
  // 生成新的会员 ID
  const newId = Math.max(...members.map(m => m.id), 0) + 1;
  
  // 确定会员状态和标签
  let status = 'new';
  let tag = '🆕 新客';
  let tagType = 'new';
  let memberTags = tags || '新客';
  
  if (level === 'VIP') {
    tagType = 'vip';
    tag = '👑 VIP';
    if (!tags) {
      memberTags = '新客 | VIP';
    }
  } else if (level === '超级VIP') {
    tagType = 'vip';
    tag = '👑 超级VIP';
    if (!tags) {
      memberTags = '新客 | 超级VIP';
    }
  }
  
  // 创建新会员对象，与 Mock 数据结构保持一致
  const newMember = {
    id: newId,
    icon: '👤',
    name: name.trim(),
    phone: phone.trim(),
    totalSpent: 0,
    lastVisit: '今天',
    tags: memberTags,                    // 标签画像（包含用户输入的标签）
    tag: tag,
    tagType: tagType,
    status: status,
    level: level,
    joinDate: new Date().toISOString().split('T')[0],
    createdAt: new Date().toISOString().split('T')[0],
    visitCount: 0
  };
  
  // 添加到会员列表
  members.push(newMember);
  
  res.json({ 
    code: 0, 
    data: newMember, 
    message: '新增成功' 
  });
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
