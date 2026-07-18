@echo off
setlocal
cd /d "%~dp0"
echo Restoring the official Codex appearance...
if exist "%LOCALAPPDATA%\CodexDreamSkin\config.before-dream-skin.toml" (
  if not exist "%LOCALAPPDATA%\CodexDreamSkin\config-base-theme-skipped" goto restore_with_theme
)
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\restore-dream-skin.ps1" -PromptRestart
goto restore_done

:restore_with_theme
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\restore-dream-skin.ps1" -RestoreBaseTheme -PromptRestart

:restore_done
echo.
pause
