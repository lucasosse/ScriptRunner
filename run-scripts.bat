@echo off
setlocal
echo Starting ScriptRunner...
cd /d "%~dp0"
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "run-scripts.ps1"
echo.
pause
