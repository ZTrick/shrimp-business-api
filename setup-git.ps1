# ============================================
# 虾店通 API - 本地 Git 初始化脚本
# 龙大虾可以直接复制粘贴执行
# ============================================

# 进入项目目录
cd D:\zll\work\projects\shrimp-business-api

# 检查 Git 是否安装
git --version
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Git 未安装，请先安装 Git" -ForegroundColor Red
    exit 1
}

Write-Host "✅ Git 已安装" -ForegroundColor Green
Write-Host ""

# 配置 Git（第一次使用）
Write-Host "📝 配置 Git 用户信息..." -ForegroundColor Cyan
$name = Read-Host "请输入你的名字"
$email = Read-Host "请输入你的 GitHub 邮箱"

git config --global user.name $name
git config --global user.email $email

Write-Host "✅ Git 用户配置完成" -ForegroundColor Green
Write-Host ""

# 初始化 Git
Write-Host "🔧 初始化 Git 仓库..." -ForegroundColor Cyan
git init
git add .
git commit -m "Initial commit: shrimp-business API"
git branch -M main

Write-Host "✅ Git 初始化完成" -ForegroundColor Green
Write-Host ""

# 添加远程仓库
Write-Host "🔗 添加远程仓库..." -ForegroundColor Cyan
$username = Read-Host "请输入你的 GitHub 用户名"
$repoUrl = "https://github.com/$username/shrimp-business-api.git"

git remote add origin $repoUrl

Write-Host "✅ 远程仓库已添加: $repoUrl" -ForegroundColor Green
Write-Host ""

# 推送到 GitHub
Write-Host "📤 推送代码到 GitHub..." -ForegroundColor Cyan
Write-Host "⚠️  可能需要在浏览器中登录 GitHub" -ForegroundColor Yellow
git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ 代码推送成功！" -ForegroundColor Green
    Write-Host ""
    Write-Host "🎉 完成！你的仓库地址：" -ForegroundColor Green
    Write-Host "   $repoUrl" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "📌 下一步：" -ForegroundColor Yellow
    Write-Host "   1. 获取 Railway Token"
    Write-Host "   2. 告诉我仓库 URL 和 Token"
    Write-Host "   3. 我来部署到 Railway"
} else {
    Write-Host "❌ 推送失败，请检查错误信息" -ForegroundColor Red
}

Write-Host ""
Write-Host "============================================" -ForegroundColor Cyan
