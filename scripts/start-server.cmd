@echo off
setlocal
title Project Zomboid Dedicated Server
set "ROOT=%~dp0.."
set "SERVER_DIR=%ROOT%\server"
set "SERVER_NAME=servertest"
set "HEAP_ARGS=-Xms4g -Xmx8g"
if exist "%ROOT%\server-name.txt" set /p SERVER_NAME=<"%ROOT%\server-name.txt"
if exist "%ROOT%\memory-args.txt" set /p HEAP_ARGS=<"%ROOT%\memory-args.txt"
if not exist "%SERVER_DIR%\jre64\bin\java.exe" (
    echo [ERROR] Dedicated server not found. Run scripts\install-server.cmd first.
    pause
    exit /b 1
)
echo Starting Project Zomboid server: %SERVER_NAME%
echo Java memory: %HEAP_ARGS%
echo To stop safely, type: quit
echo Config: %USERPROFILE%\Zomboid\Server\%SERVER_NAME%.ini
cd /d "%SERVER_DIR%"
"%SERVER_DIR%\jre64\bin\java.exe" %HEAP_ARGS% -Djava.awt.headless=true -Dzomboid.steam=1 -Dzomboid.znetlog=1 -XX:+UseZGC -XX:-CreateCoredumpOnCrash -XX:-OmitStackTraceInFastThrow -Djava.library.path=natives/ -cp "java/;java/projectzomboid.jar" zombie.network.GameServer -servername "%SERVER_NAME%"
pause
