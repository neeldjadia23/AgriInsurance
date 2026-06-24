# ============================================================================
# Services Startup Script
# ============================================================================
# Starts all services for the Agricultural Insurance GIS Platform
# Usage: powershell -ExecutionPolicy Bypass -File start-services.ps1
# 
# This script:
# 1. Loads configuration from .env
# 2. Initializes the database (if needed)
# 3. Starts all backend services
# 4. Starts the frontend dev server

param(
    [switch]$InitDb = $false,
    [switch]$CleanDb = $false
)

# Import environment variables from .env
function Load-EnvFile {
    $envPath = ".env"
    if (Test-Path $envPath) {
        Write-Host "Loading configuration from .env..." -ForegroundColor Cyan
        $envContent = Get-Content $envPath -Raw
        $envContent -split '\n' | ForEach-Object {
            $line = $_.Trim()
            if ($line -and -not $line.StartsWith("#")) {
                $parts = $line -split "=", 2
                if ($parts.Count -eq 2) {
                    $key = $parts[0].Trim()
                    $value = $parts[1].Trim()
                    [Environment]::SetEnvironmentVariable($key, $value)
                    Write-Host "  $key=$value" -ForegroundColor Gray
                }
            }
        }
        Write-Host "✓ Configuration loaded" -ForegroundColor Green
    }
}

# Initialize database
function Init-Database {
    param(
        [bool]$Clean = $false
    )
    
    Write-Host "`nInitializing database..." -ForegroundColor Cyan
    $args = @("-ExecutionPolicy", "Bypass", "-File", "database/init.ps1")
    
    if ($Clean) {
        $args += "-Clean"
    }
    
    & powershell @args
    if ($LASTEXITCODE -ne 0) {
        Write-Host "✗ Database initialization failed" -ForegroundColor Red
        return $false
    }
    return $true
}

# Start a service
function Start-Service {
    param(
        [string]$Name,
        [string]$Path,
        [string]$Port
    )
    
    Write-Host "`nStarting $Name on port $Port..." -ForegroundColor Cyan
    
    Push-Location $Path
    try {
        # Run go run main.go in background
        $job = Start-Job -ScriptBlock {
            Set-Location $using:Path
            & go run cmd/main.go
        } -Name $Name
        
        Write-Host "✓ $Name started (Job ID: $($job.Id))" -ForegroundColor Green
        Start-Sleep -Seconds 2 # Give service time to start
        
        return $job.Id
    }
    finally {
        Pop-Location
    }
}

# Main script
Write-Host "============================================================================" -ForegroundColor Cyan
Write-Host "Agricultural Insurance GIS Platform - Service Startup" -ForegroundColor Cyan
Write-Host "============================================================================" -ForegroundColor Cyan

# Load environment
Load-EnvFile

# Get configuration
$AUTH_PORT = [Environment]::GetEnvironmentVariable("AUTH_SERVICE_PORT")
$ANALYTICS_PORT = [Environment]::GetEnvironmentVariable("ANALYTICS_SERVICE_PORT")
$GIS_PORT = [Environment]::GetEnvironmentVariable("GIS_SERVICE_PORT")
$FRONTEND_PORT = [Environment]::GetEnvironmentVariable("FRONTEND_PORT")
$DB_PATH = [Environment]::GetEnvironmentVariable("DB_PATH")

Write-Host "`nService Ports:" -ForegroundColor Cyan
Write-Host "  Auth Service: $AUTH_PORT" -ForegroundColor Gray
Write-Host "  Analytics Service: $ANALYTICS_PORT" -ForegroundColor Gray
Write-Host "  GIS Service: $GIS_PORT" -ForegroundColor Gray
Write-Host "  Frontend: $FRONTEND_PORT" -ForegroundColor Gray
Write-Host "  Database: $DB_PATH" -ForegroundColor Gray

# Initialize database if requested
if ($InitDb -or $CleanDb) {
    if (-not (Init-Database -Clean $CleanDb)) {
        Write-Host "`nExiting due to database initialization failure" -ForegroundColor Red
        exit 1
    }
}

# Start services
$jobs = @()

# Auth Service
$jobs += Start-Service -Name "Auth Service" -Path "backend/auth-service" -Port $AUTH_PORT

# Analytics Service
$jobs += Start-Service -Name "Analytics Service" -Path "backend/analytics-service" -Port $ANALYTICS_PORT

# GIS Service
$jobs += Start-Service -Name "GIS Service" -Path "backend/gis-report-service" -Port $GIS_PORT

Write-Host "`nStarting Frontend Dev Server on port $FRONTEND_PORT..." -ForegroundColor Cyan
Push-Location frontend
try {
    $npmJob = Start-Job -ScriptBlock {
        Set-Location $using:PSScriptRoot\frontend
        & npm run dev
    } -Name "Frontend"
    $jobs += $npmJob.Id
    Write-Host "✓ Frontend dev server started (Job ID: $($npmJob.Id))" -ForegroundColor Green
}
finally {
    Pop-Location
}

Write-Host "`n============================================================================" -ForegroundColor Cyan
Write-Host "All services started!" -ForegroundColor Green
Write-Host "============================================================================" -ForegroundColor Cyan

Write-Host "`nService URLs:" -ForegroundColor Cyan
Write-Host "  Frontend: http://localhost:$FRONTEND_PORT" -ForegroundColor Gray
Write-Host "  Auth API: http://localhost:$AUTH_PORT" -ForegroundColor Gray
Write-Host "  Analytics API: http://localhost:$ANALYTICS_PORT" -ForegroundColor Gray
Write-Host "  GIS API: http://localhost:$GIS_PORT" -ForegroundColor Gray

Write-Host "`nTo view service logs, use: Get-Job | Select Name, State, Id" -ForegroundColor Yellow
Write-Host "To stop a service, use: Stop-Job -Id [JobId]" -ForegroundColor Yellow
Write-Host "To receive all job output, use: Receive-Job -Id [JobId]" -ForegroundColor Yellow

# Keep script running
Write-Host "`nPress Ctrl+C to stop all services..." -ForegroundColor Yellow

try {
    while ($true) {
        Start-Sleep -Seconds 10
        # Check if any jobs have failed
        $failedJobs = Get-Job | Where-Object { $_.State -eq "Failed" }
        if ($failedJobs) {
            foreach ($job in $failedJobs) {
                Write-Host "Job $($job.Name) (ID: $($job.Id)) has failed!" -ForegroundColor Red
            }
        }
    }
}
catch {
    Write-Host "`nShutting down services..." -ForegroundColor Yellow
    Get-Job | Stop-Job
    Get-Job | Remove-Job
    Write-Host "All services stopped" -ForegroundColor Green
    exit 0
}
