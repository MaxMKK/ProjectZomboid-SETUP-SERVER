@echo off
setlocal
set "ROOT=%~dp0.."
set "SERVER_NAME=servertest"
if exist "%ROOT%\server-name.txt" set /p SERVER_NAME=<"%ROOT%\server-name.txt"
set "INI=%USERPROFILE%\Zomboid\Server\%SERVER_NAME%.ini"
if not exist "%INI%" (
    echo [ERROR] Config not found: %INI%
    echo Run start-server.cmd once, then stop the server and try again.
    pause
    exit /b 1
)
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0apply-mods.ps1" -IniPath "%INI%" -ModListPath "%ROOT%\mods.txt"
if errorlevel 1 (
    echo [ERROR] Could not apply mods. See message above.
    pause
    exit /b 1
)
echo Mods are configured. Restart the server to download and load them.
pause
