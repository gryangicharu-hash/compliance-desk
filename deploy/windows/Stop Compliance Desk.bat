@echo off
cd /d "%~dp0"
docker compose stop
echo Compliance Desk stopped. Your data is kept; start it again any time.
timeout /t 5 >nul
