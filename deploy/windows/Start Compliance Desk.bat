@echo off
setlocal
cd /d "%~dp0"
title Compliance Desk
docker info >nul 2>&1
if errorlevel 1 goto nodocker
if not exist ".env" powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0setup-env.ps1"
if not exist ".env" goto nosettings
echo Starting Compliance Desk...
echo The first start builds the app and can take 5 to 15 minutes. Later starts take seconds.
docker compose up -d --build
if errorlevel 1 goto failed
echo Waiting for the app to answer...
powershell -NoProfile -Command "$ok=$false; for($i=0;$i -lt 300;$i++){ try { if((Invoke-WebRequest -UseBasicParsing http://localhost:8000/healthz -TimeoutSec 3).StatusCode -eq 200){$ok=$true;break} } catch {}; Start-Sleep 2 }; if(-not $ok){exit 1}"
if errorlevel 1 goto noanswer
echo Compliance Desk is running at http://localhost:8000/
start "" http://localhost:8000/
timeout /t 5 >nul
exit /b 0

:nodocker
echo Docker Desktop is not running.
echo Open Docker Desktop, wait until it shows "Engine running", then run this again.
pause
exit /b 1
:nosettings
echo Could not create the settings file .env in this folder.
pause
exit /b 1
:failed
echo Compliance Desk could not start. The messages above say why.
pause
exit /b 1
:noanswer
echo The app did not answer within 10 minutes. Showing its last messages:
docker compose logs --tail 60 web
pause
exit /b 1
