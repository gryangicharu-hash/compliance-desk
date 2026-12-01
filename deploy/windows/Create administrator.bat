@echo off
cd /d "%~dp0"
echo Create the first administrator account.
echo Choose a password of at least 12 characters. Email can be left empty.
echo.
docker compose exec web python manage.py createsuperuser
echo.
echo Done. Log in at http://localhost:8000/ and set up two-factor login with an authenticator app.
pause
