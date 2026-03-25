$gitPath = "D:\zll\work\software\git\bin\git.exe"

cd D:\zll\work\projects\shrimp-business-api

Write-Host "================================" -ForegroundColor Cyan
Write-Host "Shrimp Business API - Push to GitHub" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "Checking Git..." -ForegroundColor Cyan
$version = & $gitPath --version
Write-Host "OK: $version" -ForegroundColor Green
Write-Host ""

Write-Host "Enter your information:" -ForegroundColor Yellow
$name = Read-Host "Your name"
$email = Read-Host "Your GitHub email"

& $gitPath config --global user.name $name
& $gitPath config --global user.email $email

Write-Host "OK: Git user configured" -ForegroundColor Green
Write-Host ""

Write-Host "Initializing Git repository..." -ForegroundColor Cyan
& $gitPath init
& $gitPath add .
& $gitPath commit -m "Initial commit: shrimp-business API"
& $gitPath branch -M main

Write-Host "OK: Git repository initialized" -ForegroundColor Green
Write-Host ""

Write-Host "Adding remote repository..." -ForegroundColor Cyan
$username = Read-Host "Your GitHub username"
$repoUrl = "https://github.com/$username/shrimp-business-api.git"

& $gitPath remote add origin $repoUrl

Write-Host "OK: Remote repository added: $repoUrl" -ForegroundColor Green
Write-Host ""

Write-Host "Pushing code to GitHub..." -ForegroundColor Cyan
Write-Host "Note: You may need to login in browser" -ForegroundColor Yellow
Write-Host ""

& $gitPath push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "SUCCESS: Code pushed successfully!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Your repository: $repoUrl" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Next steps:" -ForegroundColor Yellow
    Write-Host "1. Get Railway Token" -ForegroundColor Cyan
    Write-Host "2. Tell me your repo URL and token" -ForegroundColor Cyan
    Write-Host "3. I will deploy to Railway" -ForegroundColor Cyan
} else {
    Write-Host ""
    Write-Host "ERROR: Push failed" -ForegroundColor Red
}

Write-Host ""
Write-Host "================================" -ForegroundColor Cyan
