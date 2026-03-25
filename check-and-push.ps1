$gitPath = "D:\zll\work\software\git\bin\git.exe"
cd D:\zll\work\projects\shrimp-business-api

Write-Host "================================" -ForegroundColor Cyan
Write-Host "Checking and Pushing Code" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan
Write-Host ""

# Check local git status
Write-Host "1. Checking local Git status..." -ForegroundColor Yellow
if (Test-Path '.git') {
    Write-Host "   OK: Local Git repository exists" -ForegroundColor Green
} else {
    Write-Host "   ERROR: No local Git repository" -ForegroundColor Red
    exit 1
}

Write-Host ""

# Check remote
Write-Host "2. Checking remote configuration..." -ForegroundColor Yellow
$remoteOutput = & $gitPath remote -v
if ($remoteOutput) {
    Write-Host "   Current remote:" -ForegroundColor Cyan
    Write-Host $remoteOutput
} else {
    Write-Host "   No remote configured, adding origin..." -ForegroundColor Yellow
    & $gitPath remote add origin https://github.com/ZTrick/shrimp-business-api.git
    Write-Host "   OK: Remote added" -ForegroundColor Green
}

Write-Host ""

# Check commits
Write-Host "3. Checking commits..." -ForegroundColor Yellow
$commits = & $gitPath log --oneline -1
if ($commits) {
    Write-Host "   Latest commit: $commits" -ForegroundColor Green
} else {
    Write-Host "   No commits found, creating initial commit..." -ForegroundColor Yellow
    & $gitPath add .
    & $gitPath commit -m "Initial commit: shrimp-business API"
    Write-Host "   OK: Initial commit created" -ForegroundColor Green
}

Write-Host ""

# Check branch
Write-Host "4. Checking branch..." -ForegroundColor Yellow
$branch = & $gitPath branch --show-current
Write-Host "   Current branch: $branch" -ForegroundColor Cyan

Write-Host ""

# Get token
Write-Host "5. Getting GitHub token..." -ForegroundColor Yellow
$token = Read-Host "Enter your GitHub Personal Access Token"

if ([string]::IsNullOrEmpty($token)) {
    Write-Host "ERROR: Token is empty" -ForegroundColor Red
    exit 1
}

Write-Host "   OK: Token received" -ForegroundColor Green

Write-Host ""

# Push
Write-Host "6. Pushing to GitHub..." -ForegroundColor Cyan

$repoUrl = "https://ZTrick:$token@github.com/ZTrick/shrimp-business-api.git"
& $gitPath remote set-url origin $repoUrl

& $gitPath push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "SUCCESS: Code pushed!" -ForegroundColor Green
    Write-Host "Repository: https://github.com/ZTrick/shrimp-business-api" -ForegroundColor Cyan
} else {
    Write-Host ""
    Write-Host "ERROR: Push failed" -ForegroundColor Red
}

Write-Host ""
Write-Host "================================" -ForegroundColor Cyan
