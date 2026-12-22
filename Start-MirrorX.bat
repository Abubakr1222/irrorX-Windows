@echo off
setlocal
powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -STA -File "%~dp0MirrorX.ps1"
if errorlevel 1 (
  echo.
  echo MirrorX ishga tushmadi. Windows PowerShell 5.1 mavjudligini tekshiring.
  pause
)
endlocal
