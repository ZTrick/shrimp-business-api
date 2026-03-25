$gitPath = "D:\zll\work\software\git\bin\git.exe"
cd D:\zll\work\projects\shrimp-business-api

Write-Host "================================" -ForegroundColor Cyan
Write-Host "Shrimp Business API - Push via SSH" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan
Write-Host ""

# Check if SSH key exists
Write-Host "Checking SSH key..." -ForegroundColor Yellow
$sshKey = "$env:USERPROFILE\.ssh\id_rsa"

if (Test-Path $sshKey) {
    Write-Host "OK: SSH key found" -ForegroundColor Green
} else {
    Write-Host "Generating SSH key..." -ForegroundColor Cyan
    & $gitPath config --global user.name "ZTrick"
    & $gitPath config --global user.email "your-email@example.com"
    
    # Generate SSH key
    ssh-keygen -t rsa -b 4096 -f $sshKey -N ""
    Write-Host "OK: SSH key generated" -ForegroundColor Green
}

Write-Host ""

# Change remote to SSH
Write-Host "Changing remote to SSH..." -ForegroundColor Yellow
& $gitPath remote remove origin
& $gitPath remote add origin git@github.com:ZTrick/shrimp-business-api.git

Write-Host "OK: Remote changed to SSH" -ForegroundColor Green
Write-Host ""

# Push
Write-Host "Pushing code to GitHub..." -ForegroundColor Cyan
Write-Host "Note: You may need to add SSH key to GitHub" -ForegroundColor Yellow
Write-Host ""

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
    Write-Host "Try adding SSH key to GitHub:" -ForegroundColor Yellow
    Write-Host "1. Run: cat $sshKey.pub" -ForegroundColor Cyan
    Write-Host "2. Copy the output" -ForegroundColor Cyan
    Write-Host "3. Go to GitHub Settings > SSH Keys > Add new" -ForegroundColor Cyan
    Write-Host "4. Paste and save" -ForegroundColor Cyan
}

Write-Host ""
Write-Host "================================" -ForegroundColor Cyan
