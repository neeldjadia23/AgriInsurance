#!/bin/bash

# Start All Services - Bash Script
# This script starts all AgriSompo services in separate terminal windows

PROJECT_ROOT="$HOME/Documents/intern/AGRISOMPO/AgriSompu"
echo "========================================"
echo "AgriSompo - Multi-Service Launcher"
echo "========================================"
echo

start_service() {
    local name="$1"
    local path="$2"
    local command="$3"
    local port="$4"

    echo "Starting: $name (Port: $port)..."

    gnome-terminal -- bash -c "
        cd \"$path\"
        echo 'Starting $name on port $port...'
        echo '========================================'
        $command
        echo
        read -p 'Press Enter to exit...'
    " &

    sleep 2
}

# Start services
start_service "Auth Service" \
    "$PROJECT_ROOT/backend/auth-service" \
    "go run cmd/main.go" \
    "8001"

start_service "Analytics Service" \
    "$PROJECT_ROOT/backend/analytics-service" \
    "go run cmd/main.go" \
    "8082"

start_service "GIS Service" \
    "$PROJECT_ROOT/backend/gis-report-service" \
    "go run cmd/main.go" \
    "8083"
start_service "Customer Service" \
    "$PROJECT_ROOT/backend/customer-service" \
    "go run cmd/main.go" \
    "8004"

start_service "Frontend" \
    "$PROJECT_ROOT/frontend" \
    "npm run dev" \
    "3001"

echo
echo "========================================"
echo "All services started!"
echo "========================================"
echo
echo "Service URLs:"
echo "  Auth Service:      http://localhost:8001/health"
echo "  Analytics Service: http://localhost:8082/health"
echo "  GIS Service:       http://localhost:8083/health"
echo "  Customer Service:  http://localhost:8004"
echo "  Frontend:          http://localhost:3001"
echo
echo "Default Logins: admin@test.com / admin123, farmer@test.com / farmer123"