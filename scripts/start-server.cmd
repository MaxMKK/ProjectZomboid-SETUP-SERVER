@echo off
setlocal
title Project Zomboid Dedicated Server
set "ROOT=%~dp0.."
set "SERVER_DIR=%ROOT%\server"
set "SERVER_NAME=servertest"
if exist "%ROOT%\server-name.txt" set /p SERVER_NAME=<"%ROOT%\server-name.txt"
if not exist "%SERVER_DIR%\StartServer64.bat" (
    echo [ERROR] Dedicated server not found. Run scripts\install-server.cmd first.
    pause
    exit /b 1
)
echo Starting Project Zomboid server: %SERVER_NAME%
echo To stop safely, type: quit
echo Config: %%USERPROFILE%%\Zomboid\Server\%SERVER_NAME%.ini
cd /d "%SERVER_DIR%"
call StartServer64.bat -servername "%SERVER_NAME%"
pause
