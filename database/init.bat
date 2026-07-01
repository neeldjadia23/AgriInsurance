@echo off
REM ============================================================================
REM Database Initialization Script
REM ============================================================================
REM Initializes the SQLite database, applies all migrations, and seeds test data

setlocal enabledelayedexpansion

set "DBPath=agri-insurance.db"
set "migrationdir=database\migrations"

echo.
echo ============================================================================
echo Agricultural Insurance GIS Platform - Database Initialization
echo ============================================================================
echo.

REM Check if sqlite3 is available
where sqlite3 >nul 2>&1
if errorlevel 1 (
    echo [ERROR] sqlite3 command not found. Please install SQLite3.
    echo Download from: https://www.sqlite.org/download.html
    exit /b 1
)
echo [OK] sqlite3 found

REM Create database file if doesn't exist
if not exist "%DBPath%" (
    echo Creating new database file at %DBPath%...
    type nul > "%DBPath%"
)

echo Applying migrations...

REM Apply migrations in sequence
for %%f in (
    001_create_users.sql
    002_create_otps.sql
    003_create_refresh_tokens.sql
    004_create_farmers.sql
    005_create_land_plots.sql
    006_create_policies.sql
    007_create_reports.sql
) do (
    echo   - Applying %%f
    sqlite3 "%DBPath%" < "%migrationdir%\%%f" >nul 2>&1
    if errorlevel 1 (
        echo [ERROR] Failed to apply %%f
        exit /b 1
    )
)

echo [OK] All migrations applied

REM Load seed data
echo Loading seed data...
sqlite3 "%DBPath%" < "database\seeds\test_data.sql" >nul 2>&1
if errorlevel 1 (
    echo [WARNING] Seed data loading had issues - database may still be valid
)
sqlite3 "%DBPath%" < "database\seeds\pune_extended_data.sql" >nul 2>&1
if errorlevel 1 (
    echo [WARNING] Extended seed data loading had issues - database may still be valid
)
sqlite3 "%DBPath%" < "database\seeds\customer_module_seed.sql" >nul 2>&1
if errorlevel 1 (
    echo [WARNING] Customer seed loading had issues - database may still be valid
)
echo [OK] Seed data processed

REM Verify database
echo.
echo Verifying database...

for /f %%i in ('sqlite3 "%DBPath%" "SELECT COUNT(*) FROM users"') do set "users=%%i"
for /f %%i in ('sqlite3 "%DBPath%" "SELECT COUNT(*) FROM farmers"') do set "farmers=%%i"
for /f %%i in ('sqlite3 "%DBPath%" "SELECT COUNT(*) FROM land_plots"') do set "plots=%%i"
for /f %%i in ('sqlite3 "%DBPath%" "SELECT COUNT(*) FROM policies"') do set "policies=%%i"
for /f %%i in ('sqlite3 "%DBPath%" "SELECT email FROM users WHERE role='admin' LIMIT 1"') do set "adminuser=%%i"

echo   Users: %users%
echo   Farmers: %farmers%
echo   Land Plots: %plots%
echo   Policies: %policies%
echo   Admin User: %adminuser%

echo.
echo ============================================================================
echo Database initialization complete!
echo ============================================================================
echo.
echo Test Administrator Credentials:
echo   Email: admin@test.com
echo   Password: admin123
echo   Email: farmer@test.com
echo   Password: farmer123
echo.
echo Database Location: %DBPath%
echo.
echo Database Summary:
echo   - 1 admin user
echo   - 10 farmers across 5 districts
echo   - 11 land plots (5 insured, 6 uninsured)
echo   - 10 insurance policies (5 active, 3 expired, 2 cancelled)
echo   - Ready for microservice testing
echo.

exit /b 0
