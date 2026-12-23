# MirrorX Smooth Mode - Windows PowerShell 5.1+
# Requests a lighter AirPlay stream: 1280x720, 30 FPS, H.265 disabled.
$ErrorActionPreference = 'Stop'

Write-Host ''
Write-Host '=== MIRRORX: SILLIQ ISHLASH REJIMI ===' -ForegroundColor Cyan
Write-Host '1280x720 | 30 FPS | H.265 OFF | Audio ON' -ForegroundColor White
Write-Host 'Tasvir sifati pasayadi, lekin kompyuter va tarmoq yukini kamaytiradi.' -ForegroundColor Yellow

$settingsPath = Join-Path $env:APPDATA 'UxPlayDesktop\settings.json'
if (-not (Test-Path -LiteralPath $settingsPath)) {
    Write-Host 'UxPlay settings.json topilmadi. UxPlay Desktopni bir marta ochib yoping, keyin qayta urinib koring.' -ForegroundColor Red
    Read-Host 'Enter bosing' | Out-Null
    exit 1
}

$running = Get-Process -Name 'UxPlayDesktop' -ErrorAction SilentlyContinue
if ($running) {
    $answer = Read-Host 'UxPlay Desktop ochiq. Uni yopib sozlamani almashtiraymi? (Y/N)'
    if ($answer -notin @('Y','y','YES','yes','Ha','ha')) {
        Write-Host 'Bekor qilindi. UxPlay Desktopni yoping va qayta ishga tushiring.' -ForegroundColor Yellow
        Read-Host 'Enter bosing' | Out-Null
        exit 0
    }
    $running | Stop-Process -Force
    Start-Sleep -Seconds 2
}

$backupPath = $settingsPath + '.mirrorx-backup-' + (Get-Date -Format 'yyyyMMdd-HHmmss')
Copy-Item -LiteralPath $settingsPath -Destination $backupPath -Force

try {
    $settings = Get-Content -LiteralPath $settingsPath -Raw -Encoding UTF8 | ConvertFrom-Json
    if ($null -eq $settings) { throw 'settings.json bo''sh yoki JSON noto''g''ri.' }

    $settings.Preset = 'Custom'
    $settings.DisplayWidth = 1280
    $settings.DisplayHeight = 720
    $settings.TargetFps = 30
    $settings.EnableH265 = $false
    $settings.VideoSink = 'd3d11videosink'
    $settings.EnableAudio = $true
    $settings.AudioDelayMs = 0

    $settings | ConvertTo-Json -Depth 20 | Set-Content -LiteralPath $settingsPath -Encoding UTF8

    $check = Get-Content -LiteralPath $settingsPath -Raw -Encoding UTF8 | ConvertFrom-Json
    if (($check.Preset -ne 'Custom') -or ($check.DisplayWidth -ne 1280) -or ($check.DisplayHeight -ne 720) -or ($check.TargetFps -ne 30) -or ($check.EnableH265 -ne $false)) {
        throw 'Saqlangan sozlamalar tekshiruvdan otmadi.'
    }
}
catch {
    Copy-Item -LiteralPath $backupPath -Destination $settingsPath -Force
    Write-Host 'Xatolik: eski sozlamalar qaytarildi.' -ForegroundColor Red
    Write-Host $_.Exception.Message -ForegroundColor Red
    Read-Host 'Enter bosing' | Out-Null
    exit 1
}

Write-Host ''
Write-Host 'SILLIQ REJIM YOQILDI!' -ForegroundColor Green
Write-Host 'Eski sozlamalar zaxirasi:' -ForegroundColor DarkGray
Write-Host $backupPath -ForegroundColor DarkGray

# Read-only Wi-Fi and router latency diagnostics.
Write-Host ''
Write-Host '=== TARMOQ TEKSHIRUVI ===' -ForegroundColor Cyan
$wifiText = (& netsh wlan show interfaces 2>&1 | Out-String)
$wifiLines = $wifiText -split "\r?\n" | Where-Object {
    $_ -match '(?i)SSID|BSSID|Signal|Сигнал|Channel|Канал|Radio type|Тип радиосвязи|Receive rate|Transmit rate|Имя|Name'
}
if ($wifiLines) {
    $wifiLines | ForEach-Object { Write-Host $_.Trim() }
} else {
    Write-Host 'Wi-Fi tafsilotlari olinmadi yoki PC Wi-Fi orqali ulanmagan.' -ForegroundColor Yellow
}

try {
    $route = Get-NetRoute -DestinationPrefix '0.0.0.0/0' -ErrorAction Stop |
        Where-Object { $_.NextHop -and $_.NextHop -ne '0.0.0.0' } |
        Sort-Object RouteMetric | Select-Object -First 1

    if ($route) {
        $gateway = $route.NextHop
        $pinger = New-Object System.Net.NetworkInformation.Ping
        $times = @()
        $lost = 0
        for ($i = 0; $i -lt 10; $i++) {
            try {
                $reply = $pinger.Send($gateway, 900)
                if ($reply.Status -eq [System.Net.NetworkInformation.IPStatus]::Success) {
                    $times += [double]$reply.RoundtripTime
                } else { $lost++ }
            } catch { $lost++ }
        }
        $pinger.Dispose()
        if ($times.Count -gt 0) {
            $avg = [math]::Round(($times | Measure-Object -Average).Average, 1)
            $loss = [math]::Round(($lost / 10.0) * 100, 0)
            Write-Host ('Router: ' + $gateway + ' | O''rtacha ping: ' + $avg + ' ms | Paket yo''qolishi: ' + $loss + '%')
            if (($loss -gt 0) -or ($avg -gt 20)) {
                Write-Host 'Tarmoqda kechikish bor. PCni LAN kabel bilan ulash yoki 5 GHz Wi-Fi ishlatish yordam berishi mumkin.' -ForegroundColor Yellow
            }
        } else {
            Write-Host 'Router pingiga javob kelmadi.' -ForegroundColor Yellow
        }
    }
} catch {
    Write-Host 'Router pingini tekshirib bolmadi.' -ForegroundColor Yellow
}

$receiverCandidates = @()
if ($env:ProgramFiles) { $receiverCandidates += (Join-Path $env:ProgramFiles 'UxPlayDesktop\UxPlayDesktop.exe') }
$pf86 = [Environment]::GetEnvironmentVariable('ProgramFiles(x86)')
if ($pf86) { $receiverCandidates += (Join-Path $pf86 'UxPlayDesktop\UxPlayDesktop.exe') }
if ($env:LOCALAPPDATA) { $receiverCandidates += (Join-Path $env:LOCALAPPDATA 'Programs\UxPlayDesktop\UxPlayDesktop.exe') }

$receiverPath = $receiverCandidates | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1
if ($receiverPath) {
    Start-Process -FilePath $receiverPath
    Write-Host 'UxPlay Desktop qayta ochildi. Start AirPlay Server tugmasini bosing, keyin iPhone dan qayta ulang.' -ForegroundColor Green
} else {
    Write-Host 'UxPlay Desktop topilmadi. Uni Start menyusidan oching.' -ForegroundColor Yellow
}

Write-Host ''
Write-Host 'Eslatma: bu profil yukni kamaytiradi, lekin Wi-Fi muammosini toliq bartaraf eta olmaydi.' -ForegroundColor Yellow
Read-Host 'Yakunlash uchun Enter bosing' | Out-Null
