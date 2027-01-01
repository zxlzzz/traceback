@echo off
setlocal
echo Both research workers share your daily Chrome profile.
powershell.exe -NoProfile -File "%~dp0open-login.ps1" -Account 1
if errorlevel 1 pause
