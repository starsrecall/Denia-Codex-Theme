@echo off
setlocal
cd /d "%~dp0"
echo Verifying Denia Bubble Vision theme...
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\verify-dream-skin.ps1" -ScreenshotPath "%TEMP%\denia-codex-skin.png"
if errorlevel 1 goto verify_failed
echo.
echo Screenshot: %TEMP%\denia-codex-skin.png
pause
exit /b 0

:verify_failed
echo.
echo Verification failed: the Dream Skin CDP session is not active.
echo 1. Fully close the normal ChatGPT/Codex app.
echo 2. Launch the desktop shortcut named "Codex Dream Skin".
echo 3. Wait for the app to finish loading, then run this verifier again.
echo.
echo If the shortcut does not exist, run Install-Denia-Theme.cmd first.
pause
exit /b 1
