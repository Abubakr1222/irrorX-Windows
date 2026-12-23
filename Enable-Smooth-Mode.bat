@echo off
setlocal
powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0Enable-Smooth-Mode.ps1"
if errorlevel 1 pause
endlocal
