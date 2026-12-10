# Registra el subdominio workers.dev de la cuenta Cloudflare usando la sesión de Wrangler ya iniciada.
# Uso: powershell -ExecutionPolicy Bypass -File scripts\registrar-subdominio.ps1 -Subdominio diseno-lab
param([Parameter(Mandatory=$true)][string]$Subdominio)
$ErrorActionPreference = 'Stop'
$cfg = Join-Path $env:APPDATA 'xdg.config\.wrangler\config\default.toml'
$line = Select-String -Path $cfg -Pattern '^oauth_token\s*=\s*"(.+)"' | Select-Object -First 1
if (-not $line) { throw 'No hay sesión de Wrangler. Ejecuta: npx wrangler login' }
$h = @{ Authorization = 'Bearer ' + $line.Matches[0].Groups[1].Value; 'Content-Type' = 'application/json' }
$acc = (Invoke-RestMethod -Uri 'https://api.cloudflare.com/client/v4/accounts' -Headers $h).result | Select-Object -First 1
Write-Host ('Cuenta: ' + $acc.name)
try {
  $cur = (Invoke-RestMethod -Uri ('https://api.cloudflare.com/client/v4/accounts/' + $acc.id + '/workers/subdomain') -Headers $h).result.subdomain
} catch { $cur = $null }
if ($cur) { Write-Host ('Subdominio ya registrado: ' + $cur + '.workers.dev'); exit 0 }
$body = @{ subdomain = $Subdominio } | ConvertTo-Json
$r = Invoke-RestMethod -Method Put -Uri ('https://api.cloudflare.com/client/v4/accounts/' + $acc.id + '/workers/subdomain') -Headers $h -Body $body
Write-Host ('Subdominio registrado: ' + $r.result.subdomain + '.workers.dev')
