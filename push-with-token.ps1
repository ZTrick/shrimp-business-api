$gitPath = "D:\zll\work\software\git\bin\git.exe"
cd D:\zll\work\projects\shrimp-business-api

Write-Host "================================" -ForegroundColor Cyan
Write-Host "Shrimp Business API - Push to GitHub" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "Since you are already logged in to GitHub in browser," -ForegroundColor Yellow
Write-Host "we will use GitHub Personal Access Token for authentication." -ForegroundColor Yellow
Write-Host ""

Write-Host "Step 1: Create Personal Access Token" -ForegroundColor Cyan
Write-Host "1. Go to: https://github.com/settings/tokens" -ForegroundColor Cyan
Write-Host "2. Click 'Generate new token (classic)'" -ForegroundColor Cyan
Write-Host "3. Check 'repo' permission" -ForegroundColor Cyan
Write-Host "4. Click 'Generate token'" -ForegroundColor Cyan
Write-Host "5. Copy the token (you will only see it once)" -ForegroundColor Cyan
Write-Host ""

$token = Read-Host "Paste your GitHub Personal Access Token"

if ([string]::IsNullOrEmpty($token)) {
    Write-Host "ERROR: Token is empty" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "Step 2: Configure Git with token..." -ForegroundColor Cyan

& $gitPath config --global user.name "ZTrick"
& $gitPath config --global user.email "your-email@example.com"

Write-Host "OK: Git configured" -ForegroundColor Green
Write-Host ""

Write-Host "Step 3: Pushing code..." -ForegroundColor Cyan

$repoUrl = "https://ZTrick:$token@github.com/ZTrick/shrimp-business-api.git"

& $gitPath remote remove origin 2>$null
& $gitPath remote add origin $repoUrl

& $gitPath push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "SUCCESS: Code pushed successfully!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Your repository: https://github.com/ZTrick/shrimp-business-api" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Next steps:" -ForegroundColor Yellow
    Write-Host "1. Get Railway Token" -ForegroundColor Cyan
    Write-Host "2. Tell me your repo URL and token" -ForegroundColor Cyan
    Write-Host "3. I will deploy to Railway" -ForegroundColor Cyan
} else {
    Write-Host ""
    Write-Host "ERROR: Push failed" -ForegroundColor Red
    Write-Host "Check your token and try again" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "================================" -ForegroundColor Cyan
