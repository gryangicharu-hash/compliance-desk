# Creates .env with new random keys on first start. Run by "Start Compliance Desk.bat".
$ErrorActionPreference = "Stop"
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$envFile = Join-Path $here ".env"
if (Test-Path $envFile) { exit 0 }
$rng = [System.Security.Cryptography.RandomNumberGenerator]::Create()
function RandomBytes([int]$n) { $b = New-Object byte[] $n; $rng.GetBytes($b); return ,$b }
function UrlB64([byte[]]$b) { return [Convert]::ToBase64String($b).Replace('+', '-').Replace('/', '_') }
$fernet = UrlB64 (RandomBytes 32)                       # Fernet key: url-safe base64 of 32 bytes
$secret = (UrlB64 (RandomBytes 48)).TrimEnd('=')
$blind = (UrlB64 (RandomBytes 32)).TrimEnd('=')
$pgSuper = (UrlB64 (RandomBytes 24)).TrimEnd('=')
$pgApp = (UrlB64 (RandomBytes 24)).TrimEnd('=')
$lines = @(
  "# Compliance Desk settings for this computer. Created $(Get-Date -Format 'yyyy-MM-dd HH:mm').",
  "# KEEP A COPY OF THIS FILE SOMEWHERE SAFE. Without these keys, stored ID numbers and",
  "# documents (and any backup of them) can never be read again.",
  "DJANGO_SECRET_KEY=$secret",
  "FIELD_ENCRYPTION_KEYS=$fernet",
  "BLIND_INDEX_KEY=$blind",
  "POSTGRES_PASSWORD=$pgSuper",
  "PGPASSWORD=$pgApp",
  "INSTITUTION_NAME=Demo SACCO",
  "RISK_SETTINGS_VERSION=default-not-yet-approved",
  "USD_KES_RATE=129.00",
  "EMAIL_BACKEND=django.core.mail.backends.console.EmailBackend"
)
[System.IO.File]::WriteAllLines($envFile, $lines, (New-Object System.Text.UTF8Encoding $false))
foreach ($d in "backups", "inbox", "outbox") { New-Item -ItemType Directory -Force -Path (Join-Path $here $d) | Out-Null }
Write-Host "Settings created with new keys in .env"
