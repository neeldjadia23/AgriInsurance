#!/bin/bash

# ============================================================================
# Database Initialization Script
# ============================================================================

set -e

DB_PATH=""
CLEAN=false
VERBOSE=false

while [[ $# -gt 0 ]]; do
    case $1 in
        --db-path)
            DB_PATH="$2"
            shift 2
            ;;
        --clean)
            CLEAN=true
            shift
            ;;
        --verbose)
            VERBOSE=true
            shift
            ;;
        *)
            echo "Unknown option: $1"
            exit 1
            ;;
    esac
done

GREEN='\033[0;32m'
RED='\033[0;31m'
CYAN='\033[0;36m'
YELLOW='\033[1;33m'
WHITE='\033[1;37m'
NC='\033[0m'

print_color() {
    echo -e "${2}${1}${NC}"
}

info() {
    print_color "[INFO] $1" "$CYAN"
}

error() {
    print_color "[ERROR] $1" "$RED"
}

echo -e "${CYAN}============================================================================${NC}"
echo -e "${CYAN}Agricultural Insurance GIS Platform - Database Initialization${NC}"
echo -e "${CYAN}============================================================================${NC}"

PROJECT_ROOT="$(cd "$(dirname "$0")/.." && pwd)"

# Load .env
if [ -f "$PROJECT_ROOT/.env" ]; then
    info "Loading environment variables from .env..."

    while IFS='=' read -r key value; do
        [[ "$key" =~ ^#.*$ || -z "$key" ]] && continue

        value=$(echo "$value" | sed 's/^"//;s/"$//')
        export "$key=$value"
    done < "$PROJECT_ROOT/.env"

    print_color "✓ Environment variables loaded" "$GREEN"
fi

# Determine DB path
if [ -z "$DB_PATH" ]; then
    DB_PATH="${DB_PATH:-$DB_PATH}"
fi

if [ -z "$DB_PATH" ]; then
    DB_PATH="${DB_PATH:-agri-insurance.db}"
fi

# Relative → absolute
if [[ "$DB_PATH" != /* ]]; then
    DB_PATH="$PROJECT_ROOT/$DB_PATH"
fi

DB_PATH=$(realpath -m "$DB_PATH")

info "Database path: $DB_PATH"

# Clean
if [ "$CLEAN" = true ] && [ -f "$DB_PATH" ]; then
    print_color "Removing existing database..." "$YELLOW"
    rm -f "$DB_PATH"
    print_color "✓ Existing database removed" "$GREEN"
fi

# Create DB
if [ ! -f "$DB_PATH" ]; then
    info "Creating new database file..."
    touch "$DB_PATH"
    print_color "✓ Database file created" "$GREEN"
fi

# Check sqlite3
if ! command -v sqlite3 >/dev/null 2>&1; then
    error "sqlite3 command not found."
    exit 1
fi

print_color "✓ sqlite3 found" "$GREEN"

MIGRATION_DIR="$PROJECT_ROOT/database/migrations"

MIGRATIONS=(
    "001_create_users.sql"
    "002_create_otps.sql"
    "003_create_refresh_tokens.sql"
    "004_create_farmers.sql"
    "005_create_land_plots.sql"
    "006_create_policies.sql"
    "007_create_reports.sql"
    "008_add_coordinates_to_land_plots.sql"
    "009_populate_coordinates.sql"
)

info "Applying migrations..."

for migration in "${MIGRATIONS[@]}"; do

    migration_path="$MIGRATION_DIR/$migration"

    if [ ! -f "$migration_path" ]; then
        error "Migration not found: $migration_path"
        exit 1
    fi

    echo "  - Applying $migration"

    if [ "$VERBOSE" = true ]; then
        sqlite3 "$DB_PATH" ".read $migration_path"
    else
        sqlite3 "$DB_PATH" ".read $migration_path" >/dev/null
    fi

    print_color "    ✓ Applied" "$GREEN"
done

print_color "✓ All migrations applied successfully" "$GREEN"

# Seed data
SEED_FILES=(
    "$PROJECT_ROOT/database/seeds/test_data.sql"
    "$PROJECT_ROOT/database/seeds/pune_extended_data.sql"
    "$PROJECT_ROOT/database/seeds/customer_module_seed.sql"
)

for SEED_FILE in "${SEED_FILES[@]}"; do
    if [ -f "$SEED_FILE" ]; then
        info "Loading seed data from $(basename "$SEED_FILE")..."

        if [ "$VERBOSE" = true ]; then
            sqlite3 "$DB_PATH" ".read $SEED_FILE"
        else
            sqlite3 "$DB_PATH" ".read $SEED_FILE" >/dev/null
        fi

        print_color "✓ Seed data loaded successfully" "$GREEN"
    fi
done

# Verification
info "Verifying database..."

user_count=$(sqlite3 "$DB_PATH" "SELECT COUNT(*) FROM users;")
farmer_count=$(sqlite3 "$DB_PATH" "SELECT COUNT(*) FROM farmers;")
plot_count=$(sqlite3 "$DB_PATH" "SELECT COUNT(*) FROM land_plots;")
policy_count=$(sqlite3 "$DB_PATH" "SELECT COUNT(*) FROM policies;")
admin_user=$(sqlite3 "$DB_PATH" "SELECT email FROM users WHERE role='admin' LIMIT 1;")

print_color "  Users: $user_count" "$GREEN"
print_color "  Farmers: $farmer_count" "$GREEN"
print_color "  Land Plots: $plot_count" "$GREEN"
print_color "  Policies: $policy_count" "$GREEN"
print_color "  Admin User: $admin_user" "$GREEN"

echo
echo -e "${CYAN}============================================================================${NC}"
echo -e "${GREEN}Database initialization complete!${NC}"
echo -e "${CYAN}============================================================================${NC}"

echo
echo -e "${YELLOW}Test Credentials:${NC}"
echo "  Email: admin@test.com"
echo "  Password: admin123"
echo "  Email: farmer@test.com"
echo "  Password: farmer123"

echo
echo -e "${YELLOW}Database Location:${NC} $DB_PATH"

exit 0