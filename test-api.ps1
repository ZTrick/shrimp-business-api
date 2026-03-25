$apis = @(
  @("health",          "http://localhost:3001/api/health"),
  @("data/today",      "http://localhost:3001/api/data/today"),
  @("shop/reminders",  "http://localhost:3001/api/shop/reminders"),
  @("shop/ai-suggest", "http://localhost:3001/api/shop/ai-suggestion"),
  @("members",         "http://localhost:3001/api/members"),
  @("members/stats",   "http://localhost:3001/api/members/stats"),
  @("members/1",       "http://localhost:3001/api/members/1"),
  @("data/dashboard",  "http://localhost:3001/api/data/dashboard"),
  @("activities",      "http://localhost:3001/api/activities")
)

$pass = 0
$fail = 0

Write-Host "--- API Test Start ---"

foreach ($item in $apis) {
  $name = $item[0]
  $url  = $item[1]
  try {
    $res = Invoke-RestMethod -Uri $url -Method Get -TimeoutSec 3
    $code = $res.code
    if ($code -eq 0 -or $name -eq "health") {
      Write-Host "PASS  $name"
      $pass++
    } else {
      Write-Host "FAIL  $name  code=$code"
      $fail++
    }
  } catch {
    Write-Host "ERR   $name  $($_.Exception.Message)"
    $fail++
  }
}

Write-Host "--- Result: $pass passed, $fail failed ---"
