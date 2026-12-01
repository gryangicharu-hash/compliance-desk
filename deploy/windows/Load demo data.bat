@echo off
cd /d "%~dp0"
echo This loads about 150 FICTITIOUS members with loans and transactions, and demo
echo staff accounts for every role. It only works on an empty installation.
echo.
choice /m "Load demo data now"
if errorlevel 2 exit /b 0
docker compose exec web python manage.py seed_demo --yes-this-is-a-demo --with-users
echo.
echo Write down the one-time passwords above. Each person changes theirs at first login.
pause
