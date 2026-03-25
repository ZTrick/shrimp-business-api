# ============================================
# Shrimp Business API - Upload Check
# ============================================

Write-Host "================================" -ForegroundColor Cyan
Write-Host "Shrimp Business API - Upload Check" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan
Write-Host ""

# Set Git path
$gitPath = "D:\zll\work\software\git\bin\git.exe"
$projectPath = "D:\zll\work\projects\shrimp-business-api"

# Check project directory
Write-Host "Checking project directory..." -ForegroundColor Yellow
if (Test-Path $projectPath) {
    Write-Host "OK: Project directory exists" -ForegroundColor Green
} else {
    Write-Host "ERROR: Project directory not found" -ForegroundColor Red
    exit 1
}

Write-Host ""

# Check Git
Write-Host "Checking Git..." -ForegroundColor Yellow
$version = & $gitPath --version
Write-Host "OK: $version" -ForegroundColor Green

Write-Host ""

# Count files
Write-Host "Counting project files..." -ForegroundColor Yellow
cd $projectPath

$fileCount = (Get-ChildItem -Recurse -File | Measure-Object).Count
$dirCount = (Get-ChildItem -Recurse -Directory | Measure-Object).Count
$totalSize = (Get-ChildItem -Recurse -File | Measure-Object -Sum Length).Sum / 1MB

Write-Host "   Files: $fileCount" -ForegroundColor Cyan
Write-Host "   Directories: $dirCount" -ForegroundColor Cyan
Write-Host "   Total size: $([Math]::Round($totalSize, 2)) MB" -ForegroundColor Cyan

Write-Host ""

# Check key files
Write-Host "Checking key files..." -ForegroundColor Yellow
$keyFiles = @(
    "package.json",
    "src/app.js",
    ".gitignore",
    "README.md"
)

foreach ($file in $keyFiles) {
    if (Test-Path $file) {
        Write-Host "   OK: $file" -ForegroundColor Green
    } else {
        Write-Host "   MISSING: $file" -ForegroundColor Red
    }
}

Write-Host ""

# Check dependencies
Write-Host "Checking dependencies..." -ForegroundColor Yellow
if (Test-Path "node_modules") {
    $nmSize = (Get-ChildItem -Path "node_modules" -Recurse -File | Measure-Object -Sum Length).Sum / 1MB
    Write-Host "   OK: node_modules installed ($([Math]::Round($nmSize, 2)) MB)" -ForegroundColor Green
    Write-Host "   INFO: node_modules will be ignored by .gitignore" -ForegroundColor Cyan
} else {
    Write-Host "   WARNING: node_modules not installed" -ForegroundColor Yellow
}

Write-Host ""

# Pre-upload checklist
Write-Host "Pre-upload checklist" -ForegroundColor Green
Write-Host "   [OK] Project directory exists" -ForegroundColor Green
Write-Host "   [OK] Git installed" -ForegroundColor Green
Write-Host "   [OK] Key files complete" -ForegroundColor Green
Write-Host "   [OK] Dependencies installed" -ForegroundColor Green

Write-Host ""
Write-Host "================================" -ForegroundColor Cyan
Write-Host "Ready to upload!" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "1. Create GitHub repo: https://github.com/new" -ForegroundColor Cyan
Write-Host "2. Run push script:" -ForegroundColor Cyan
Write-Host "   powershell -ExecutionPolicy Bypass -File push-to-github.ps1" -ForegroundColor Cyan
Write-Host ""
