@echo off
cd /d "%~dp0"
docker compose exec -T -e PGUSER=postgres -e BACKUP_DIR=/backups -e DOCUMENT_DIR=/documents db bash /usr/local/bin/compliance-backup
if errorlevel 1 (
  echo Backup failed.
) else (
  echo Backup saved in the "backups" folder here. Copy it, and the .env file, somewhere safe.
)
pause
