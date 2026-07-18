@echo off
setlocal
cd /d "%~dp0"
echo Installing Denia Bubble Vision theme...
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\install-dream-skin.ps1"
echo.
pause
