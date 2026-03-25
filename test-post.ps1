$body = '{"name":"TestUser","phone":"188-0000","status":"new","icon":"X","tag":"new","tagType":"new","totalSpent":0,"lastVisit":"today","tags":"new"}'
$res = Invoke-RestMethod -Uri 'http://localhost:3001/api/members' -Method Post -Body $body -ContentType 'application/json' -TimeoutSec 3
Write-Host "POST members: code=$($res.code) id=$($res.data.id) name=$($res.data.name)"
