# ============================================================================
# Quick Database Initialization Script
# ============================================================================
# Quickly initializes the database without starting services
# Usage: powershell -ExecutionPolicy Bypass -File init-db.ps1
# Options: -Clean   : Remove existing database before initializing
#          -Verbose : Show detailed output

param(
    [switch]$Clean = $false,
    [switch]$Verbose = $false
)

Write-Host "============================================================================" -ForegroundColor Cyan
Write-Host "Initializing Database..." -ForegroundColor Cyan
Write-Host "============================================================================" -ForegroundColor Cyan

# Run the main init script
$initScriptPath = Join-Path $PSScriptRoot "database" "init.ps1"

$args = @("-ExecutionPolicy", "Bypass", "-File", $initScriptPath)

if ($Clean) {
    Write-Host "Using -Clean flag to remove existing database" -ForegroundColor Yellow
    $args += "-Clean"
}

if ($Verbose) {
    $args += "-Verbose"
}

# Execute
& powershell @args

if ($LASTEXITCODE -eq 0) {
    Write-Host "`n============================================================================" -ForegroundColor Cyan
    Write-Host "✓ Database initialized successfully!" -ForegroundColor Green
    Write-Host "============================================================================" -ForegroundColor Cyan
    Write-Host "`nYou can now start the services with:" -ForegroundColor Cyan
    Write-Host "  powershell -ExecutionPolicy Bypass -File start-services.ps1" -ForegroundColor Yellow
}
else {
    Write-Host "`n============================================================================" -ForegroundColor Cyan
    Write-Host "✗ Database initialization failed!" -ForegroundColor Red
    Write-Host "============================================================================" -ForegroundColor Cyan
    exit 1
}
