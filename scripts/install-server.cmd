@echo off
setlocal
title Project Zomboid Dedicated Server - Install / Update
set "ROOT=%~dp0.."
set "STEAMCMD_DIR=%ROOT%\steamcmd"
set "STEAMCMD=%STEAMCMD_DIR%\steamcmd.exe"
set "SERVER_DIR=%ROOT%\server"

if not exist "%STEAMCMD%" (
    echo Downloading SteamCMD...
    if not exist "%STEAMCMD_DIR%" mkdir "%STEAMCMD_DIR%"
    powershell -NoProfile -ExecutionPolicy Bypass -Command "$ProgressPreference='SilentlyContinue'; Invoke-WebRequest 'https://steamcdn-a.akamaihd.net/client/installer/steamcmd.zip' -OutFile '%STEAMCMD_DIR%\steamcmd.zip'; Expand-Archive -LiteralPath '%STEAMCMD_DIR%\steamcmd.zip' -DestinationPath '%STEAMCMD_DIR%' -Force; Remove-Item -LiteralPath '%STEAMCMD_DIR%\steamcmd.zip' -Force"
    if errorlevel 1 (
        echo [ERROR] SteamCMD download/extract failed.
        pause
        exit /b 1
    )
)

if not exist "%SERVER_DIR%" mkdir "%SERVER_DIR%"
echo Installing or updating Project Zomboid Dedicated Server (App 380870)...
"%STEAMCMD%" +force_install_dir "%SERVER_DIR%" +login anonymous +app_update 380870 validate +quit
if errorlevel 1 (
    echo [ERROR] SteamCMD reported an install failure. Check the output above.
    pause
    exit /b 1
)
echo.
echo [OK] Server files are ready in: %SERVER_DIR%
echo Next, run start-server.cmd once to generate the default server config.
pause
