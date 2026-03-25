$oldPath = [Environment]::GetEnvironmentVariable('Path', 'Machine')

# Remove old Git path
$newPath = $oldPath -replace 'C:\\Program Files\\Git\\cmd;', '' -replace 'C:\\Program Files\\Git\\cmd', ''

# Set new PATH
[Environment]::SetEnvironmentVariable('Path', $newPath, 'Machine')

Write-Host "Environment variable cleaned" -ForegroundColor Green
Write-Host "Removed: C:\Program Files\Git\cmd" -ForegroundColor Cyan
