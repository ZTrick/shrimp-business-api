#!/bin/bash

# 虾店通 API - Railway 部署脚本

echo "🦐 虾店通 API 部署到 Railway"
echo "================================"

# 检查 Git
if ! command -v git &> /dev/null; then
    echo "❌ Git 未安装，请先安装 Git"
    exit 1
fi

# 初始化 Git
echo "📝 初始化 Git 仓库..."
git init
git add .
git commit -m "Initial commit: shrimp-business API"
git branch -M main

# 提示用户
echo ""
echo "✅ 本地准备完成！"
echo ""
echo "📌 下一步操作："
echo "1. 访问 https://github.com/new 创建新仓库"
echo "2. 仓库名称：shrimp-business-api"
echo "3. 复制以下命令到终端："
echo ""
echo "   git remote add origin https://github.com/你的用户名/shrimp-business-api.git"
echo "   git push -u origin main"
echo ""
echo "4. 访问 https://railway.app"
echo "5. 点击 New Project → Deploy from GitHub"
echo "6. 选择 shrimp-business-api 仓库"
echo "7. 等待部署完成"
echo ""
echo "================================"
