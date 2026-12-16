# Avvia Claude Code su Windows con le chiavi di .env.local caricate nell'ambiente.
Set-Location $PSScriptRoot
if (-not (Test-Path .env.local)) {
  Write-Error "Manca .env.local: copiare .env.example in .env.local e inserire i valori."
  exit 1
}
Get-Content .env.local | ForEach-Object {
  if ($_ -match '^\s*([A-Za-z_][A-Za-z0-9_]*)\s*=\s*(.*)$') {
    [Environment]::SetEnvironmentVariable($Matches[1], $Matches[2], 'Process')
  }
}
claude @args
