# Quick Reference Guide

## One-Command Setup

```powershell
# First time: Initialize DB and start all services
powershell -ExecutionPolicy Bypass -File start-services.ps1 -InitDb

# Frontend: http://localhost:3000
# Login: admin@test.com / admin123
```

## Service Configuration

| Component | Port | Status | Config |
|-----------|------|--------|--------|
| Frontend | 3000 | ✓ Configured | VITE_API_URL in .env |
| Auth Service | 8001 | ✓ Configured | AUTH_SERVICE_PORT |
| Analytics | 8082 | ✓ Configured | ANALYTICS_SERVICE_PORT |
| GIS Service | 8083 | ✓ Configured | GIS_SERVICE_PORT |
| Database | - | ✓ Configured | DB_PATH |

## Key Commands

### Database
```powershell
# Initialize database
powershell -ExecutionPolicy Bypass -File init-db.ps1

# Initialize and clean (remove old data)
powershell -ExecutionPolicy Bypass -File init-db.ps1 -Clean

# View database
sqlite3 agri-insurance.db
```

### Services
```powershell
# Start all services
powershell -ExecutionPolicy Bypass -File start-services.ps1

# Start with fresh database
powershell -ExecutionPolicy Bypass -File start-services.ps1 -InitDb -CleanDb

# Start individual service
cd backend/auth-service
go run cmd/main.go
```

### Management
```powershell
# View running services
Get-Job

# Stop a service
Stop-Job -Id <JobId>

# View service output
Receive-Job -Id <JobId> -NoWait

# Kill all services
Get-Job | Stop-Job
```

## File Locations

| Component | File |
|-----------|------|
| Configuration | `.env` |
| Database | `agri-insurance.db` |
| Database Schemas | `database/migrations/` |
| Seed Data | `database/seeds/test_data.sql` |
| Setup Guide | `SETUP.md` |
| Startup Script | `start-services.ps1` |

## Test Credentials

```
Email: admin@test.com
Password: admin123
```

## Troubleshooting Quick Links

See **SETUP.md** for:
- ✓ "no such table: users" → Run init-db.ps1
- ✓ Port already in use → Kill process with taskkill
- ✓ sqlite3 command not found → Install SQLite3
- ✓ Polygon coordinates not showing → Already fixed in GISDashboard.tsx

## API Endpoints

### Auth (Port 8001)
- `POST /auth/login`
- `POST /auth/verify-otp`
- `POST /auth/refresh`

### GIS (Port 8083)
- `GET /api/fields`
- `GET /api/fields/farmer/:id`
- `GET /api/fields/geojson`

### Analytics (Port 8082)
- `GET /api/dashboard`
- `GET /api/policies`
- `GET /api/overview`

## Browser Access

| App | URL |
|-----|-----|
| Frontend | http://localhost:3000 |
| GIS API | http://localhost:8083/api/fields |
| Auth Health | http://localhost:8001/health |

## Environment Variables

All in `.env` file - no need to set manually:
- `DB_PATH` - Database file path
- `AUTH_SERVICE_PORT` - Auth service port
- `ANALYTICS_SERVICE_PORT` - Analytics port
- `GIS_SERVICE_PORT` - GIS service port
- `JWT_SECRET` - Authentication secret
- `GIN_MODE` - Debug/Release mode
- `LOG_LEVEL` - Logging verbosity
