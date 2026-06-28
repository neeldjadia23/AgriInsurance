#!/bin/bash

# ============================================================================
# Quick Database Initialization Script
# ============================================================================
# Usage:
#   ./init-db.sh
#   ./init-db.sh --clean
#   ./init-db.sh --verbose
#   ./init-db.sh --clean --verbose
# ============================================================================

CLEAN=false
VERBOSE=false

# Parse arguments
for arg in "$@"; do
    case $arg in
        --clean)
            CLEAN=true
            ;;
        --verbose)
            VERBOSE=true
            ;;
    esac
done

echo "============================================================================"
echo "Initializing Database..."
echo "============================================================================"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INIT_SCRIPT="$SCRIPT_DIR/database/init.sh"

if [ ! -f "$INIT_SCRIPT" ]; then
    echo "Error: Cannot find $INIT_SCRIPT"
    exit 1
fi

ARGS=()

if [ "$CLEAN" = true ]; then
    echo "Using --clean flag to remove existing database"
    ARGS+=("--clean")
fi

if [ "$VERBOSE" = true ]; then
    ARGS+=("--verbose")
fi

# Make executable if needed
chmod +x "$INIT_SCRIPT"

# Execute database initialization
"$INIT_SCRIPT" "${ARGS[@]}"
EXIT_CODE=$?

if [ $EXIT_CODE -eq 0 ]; then
    echo
    echo "============================================================================"
    echo "✓ Database initialized successfully!"
    echo "============================================================================"
    echo
    echo "You can now start the services with:"
    echo "  ./start-services.sh"
else
    echo
    echo "============================================================================"
    echo "✗ Database initialization failed!"
    echo "============================================================================"
    exit 1
fi