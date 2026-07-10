@echo off
title TeamPulse - Database Setup
echo ============================================
echo   TeamPulse - Database Setup
echo   Using XAMPP MySQL
echo ============================================
echo.

set MYSQL=C:\xampp\mysql\bin\mysql.exe

if not exist "%MYSQL%" (
    echo ERROR: MySQL not found at %MYSQL%
    echo Please update this script with your MySQL path.
    pause
    exit /b 1
)

echo Step 1: Creating database and tables...
"%MYSQL%" -u root < backend\database\schema.sql
if %errorlevel% neq 0 (
    echo ERROR: Schema failed. Make sure XAMPP MySQL is STARTED.
    echo Open XAMPP Control Panel and click Start next to MySQL.
    pause
    exit /b 1
)
echo [OK] Schema created.

echo Step 2: Loading demo seed data...
"%MYSQL%" -u root < backend\database\seed.sql
if %errorlevel% neq 0 (
    echo ERROR: Seed data failed.
    pause
    exit /b 1
)
echo [OK] Seed data loaded.
echo.
echo ============================================
echo   Database ready! 
echo.
echo   Demo credentials:
echo     MANAGER: manager@demo.com / password123
echo     MEMBER:  alex@demo.com    / password123
echo     MEMBER:  jordan@demo.com  / password123
echo     MEMBER:  maya@demo.com    / password123
echo ============================================
pause
