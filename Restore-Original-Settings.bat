@echo off
setlocal
powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0Restore-Original-Settings.ps1"
if errorlevel 1 pause
endlocal
