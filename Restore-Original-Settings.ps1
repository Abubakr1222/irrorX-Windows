# Restore the latest MirrorX backup of UxPlay Desktop settings.
$ErrorActionPreference = 'Stop'
$settingsPath = Join-Path $env:APPDATA 'UxPlayDesktop\settings.json'
$folder = Split-Path -Parent $settingsPath
$backups = Get-ChildItem -LiteralPath $folder -Filter 'settings.json.mirrorx-backup-*' -File -ErrorAction SilentlyContinue |
    Sort-Object LastWriteTime -Descending

if (-not $backups) {
    Write-Host 'MirrorX backup topilmadi.' -ForegroundColor Red
    Read-Host 'Enter bosing' | Out-Null
    exit 1
}

$running = Get-Process -Name 'UxPlayDesktop' -ErrorAction SilentlyContinue
if ($running) {
    $answer = Read-Host 'UxPlay Desktop ochiq. Yopilsinmi? (Y/N)'
    if ($answer -notin @('Y','y','YES','yes','Ha','ha')) { exit 0 }
    $running | Stop-Process -Force
    Start-Sleep -Seconds 2
}

Copy-Item -LiteralPath $backups[0].FullName -Destination $settingsPath -Force
Write-Host 'Asl sozlamalar tiklandi:' -ForegroundColor Green
Write-Host $backups[0].FullName
Write-Host 'Endi UxPlay Desktopni qayta oching.'
Read-Host 'Chiqish uchun Enter bosing' | Out-Null
