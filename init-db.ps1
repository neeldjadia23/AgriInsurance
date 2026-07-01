# ============================================================================
# Quick Database Initialization Script
# ============================================================================
# Quickly initializes the database without starting services
# Usage: powershell -ExecutionPolicy Bypass -File init-db.ps1
# Options: -Clean   : Remove existing database before initializing

param(
    [switch]$Clean = $false,
    [switch]$Verbose = $false
)

Write-Host "============================================================================" -ForegroundColor Cyan
Write-Host "Initializing Database..." -ForegroundColor Cyan
Write-Host "============================================================================" -ForegroundColor Cyan

# Run the main init script
$initScriptPath = Join-Path (Join-Path $PSScriptRoot "database") "init.ps1"

$initArgs = @("-ExecutionPolicy", "Bypass", "-File", $initScriptPath)

if ($Clean) {
    Write-Host "Using -Clean flag to remove existing database" -ForegroundColor Yellow
    $initArgs += "-Clean"
}

if ($Verbose) {
    $initArgs += "-Verbose"
}

# Execute
& powershell @initArgs

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "============================================================================" -ForegroundColor Cyan
    Write-Host "Database initialized successfully!" -ForegroundColor Green
    Write-Host "============================================================================" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "You can now start the services with:" -ForegroundColor Cyan
    Write-Host "  powershell -ExecutionPolicy Bypass -File start-services.ps1" -ForegroundColor Yellow
}
else {
    Write-Host ""
    Write-Host "============================================================================" -ForegroundColor Cyan
    Write-Host "Database initialization failed!" -ForegroundColor Red
    Write-Host "============================================================================" -ForegroundColor Cyan
    exit 1
}
