@echo off
REM Start All Services - Batch Script
REM This script starts all AgriSompo services in individual terminal windows

setlocal enabledelayedexpansion

set PROJECT_ROOT=E:\AgriSompo

cls
echo ========================================
echo AgriSompo - Multi-Service Launcher
echo ========================================
echo.

REM Start Auth Service
echo Starting Auth Service (Port 8001)...
start "Auth Service - 8001" cmd /k "cd /d "%PROJECT_ROOT%\backend\auth-service" && go run cmd/main.go"
timeout /t 2 /nobreak

REM Start Analytics Service
echo Starting Analytics Service (Port 8082)...
start "Analytics Service - 8082" cmd /k "cd /d "%PROJECT_ROOT%\backend\analytics-service" && go run cmd/main.go"
timeout /t 2 /nobreak

REM Start GIS Service
echo Starting GIS Service (Port 8083)...
start "GIS Service - 8083" cmd /k "cd /d "%PROJECT_ROOT%\backend\gis-report-service" && go run cmd/main.go"
timeout /t 2 /nobreak

REM Start Frontend
echo Starting Frontend (Port 3001)...
start "Frontend - 3001" cmd /k "cd /d "%PROJECT_ROOT%\frontend" && npm run dev"

echo.
echo ========================================
echo All services started!
echo ========================================
echo.
echo Service URLs:
echo   Auth Service:      http://localhost:8001/health
echo   Analytics Service: http://localhost:8082/health
echo   GIS Service:       http://localhost:8083/health
 echo   Customer Service:  http://localhost:8004
 echo   Frontend:          http://localhost:3001
 echo.
 echo Default Logins: admin@test.com / admin123, farmer@test.com / farmer123
pause
