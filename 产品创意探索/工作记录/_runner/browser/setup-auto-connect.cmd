@echo off
setlocal
powershell.exe -NoProfile -STA -File "%~dp0setup-auto-connect.ps1"
if errorlevel 1 pause
