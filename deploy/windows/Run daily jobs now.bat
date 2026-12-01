@echo off
cd /d "%~dp0"
echo Checking the UN sanctions list and running monitoring, guarantor checks and reminders...
docker compose exec web python manage.py runjobs fetch_un_list nightly
pause
