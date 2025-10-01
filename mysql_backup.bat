@echo off
REM MySQL credentials
set USER=root
set PASSWORD=
set BACKUP_DIR=C:\mysql_backups

REM Create backup directory if it doesn't exist
if not exist "%BACKUP_DIR%" mkdir "%BACKUP_DIR%"

REM Get current timestamp
for /f "tokens=1-4 delims=/ " %%a in ('date /t') do set DATE=%%d%%b%%c
for /f "tokens=1-2 delims=: " %%x in ('time /t') do set TIME=%%x%%y
set TIMESTAMP=%DATE%_%TIME%

REM Get list of all databases
for /f "skip=1" %%i in ('mysql -u %USER% -p%PASSWORD% -e "SHOW DATABASES;"') do (
    REM Skip system databases
    if NOT "%%i"=="information_schema" if NOT "%%i"=="performance_schema" if NOT "%%i"=="mysql" if NOT "%%i"=="sys" (
        REM Backup each database
        mysqldump -u %USER% -p%PASSWORD% "%%i" > "%BACKUP_DIR%\%%i_%TIMESTAMP%.sql"
        echo Backed up database: %%i
    )
)

echo All databases backed up!
pause
