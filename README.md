# Agricultural Insurance GIS Platform

A comprehensive platform for managing agricultural insurance policies with GIS visualization and analytics.

## 🚀 Quick Start (5 minutes)

### Prerequisites
- Go 1.18+
- Node.js 18+
- SQLite3
- Windows PowerShell

### Start Everything

```powershell
# From project root
# Make sure you are in the project root: cd E:\Tech Mahindra\AgriSompu

# Initialize database and start all services in ONE command
powershell -ExecutionPolicy Bypass -File start-services.ps1 -InitDb
```

**Frontend**: http://localhost:3000  
**Login**: `admin@test.com` / `admin123` or `farmer@test.com` / `farmer123`

## 📚 Documentation

Choose what you need:

- **[QUICK-REFERENCE.md](QUICK-REFERENCE.md)** - Common commands at a glance
- **[SETUP.md](SETUP.md)** - Complete setup guide with troubleshooting
- **[CONFIGURATION-CLEANUP-REPORT.md](CONFIGURATION-CLEANUP-REPORT.md)** - What was fixed in recent cleanup

## 🏗️ Architecture

```
┌─────────────┐
│  Frontend   │ React 18 + TypeScript + Vite (Port 3000)
│ (Leaflet)   │
└──────┬──────┘
       │
┌──────┴─────────────────────────────────────┐
│         API Gateway / Load Balance          │
└──────┬──────────────┬──────────────┬────────┘
       │              │              │
┌──────▼────┐  ┌──────▼────┐  ┌────▼────────┐
│ Auth Srv  │  │  GIS Srv  │  │ Analytics   │
│ (8001)    │  │ (8083)    │  │ (8082)      │
└──────┬────┘  └──────┬────┘  └────┬────────┘
       │              │              │
       └──────────┬───┴──────────────┘
                  │
              ┌───▼──────────┐
              │   SQLite DB  │
              │ (agri-*.db)  │
              └──────────────┘
```

## 🔧 Service Ports

| Service | Port | Purpose |
|---------|------|---------|
| Frontend | 3000 | React application |
| Auth | 8001 | Authentication & Authorization |
| Analytics | 8082 | Dashboards & Reporting |
| GIS | 8083 | Field boundaries & GIS data |

## 📋 Available Commands

### Database
```powershell
# Initialize database (first time)
powershell -ExecutionPolicy Bypass -File init-db.ps1

# Clean database and reinitialize
powershell -ExecutionPolicy Bypass -File init-db.ps1 -Clean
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

### View Running Services
```powershell
Get-Job          # List all services
Stop-Job -Id <id> # Stop a service
Receive-Job -Id <id> # View service output
```

## 👤 Test Users

```
Email: admin@test.com
Password: admin123
```

```
Email: farmer@test.com
Password: farmer123
```

## 🗂️ Project Structure

```
AgriSompo/
├── .env                          # ⭐ Configuration (edit here)
├── start-services.ps1            # ⭐ Start everything
├── init-db.ps1                   # Initialize database
├── SETUP.md                      # Full setup guide
├── QUICK-REFERENCE.md            # Command cheat sheet
├── CONFIGURATION-CLEANUP-REPORT.md # Recent fixes
│
├── backend/
│   ├── auth-service/             # Authentication service (port 8001)
│   ├── analytics-service/        # Analytics service (port 8082)
│   ├── gis-report-service/       # GIS service (port 8083)
│   └── shared/                   # Shared utilities & config
│
├── frontend/                     # React app (port 3000)
│   ├── src/
│   │   ├── components/dashboard/GISDashboard.tsx  # Map visualization
│   │   ├── services/
│   │   │   ├── apiClient.ts      # API communication
│   │   │   ├── authService.ts    # Auth API calls
│   │   │   └── gisService.ts     # GIS API calls
│   │   └── ...
│   └── package.json
│
└── database/
    ├── migrations/               # SQL schema files
    ├── seeds/                    # Test data
    └── init.ps1                  # Initialize script
```

## ⚙️ Configuration

All configuration is in `.env` file:

```env
# Database
DB_PATH=agri-insurance.db

# Service Ports
AUTH_SERVICE_PORT=8001
ANALYTICS_SERVICE_PORT=8082
GIS_SERVICE_PORT=8083
FRONTEND_PORT=3000

# Security
JWT_SECRET=agrisompo-platform-secret-key-minimum-256-bits-length-required

# Development
GIN_MODE=debug
LOG_LEVEL=info
```

No need to modify or set environment variables manually - they're all loaded from `.env`.

## 🐛 Troubleshooting

### Database Error: "no such table: users"
```powershell
powershell -ExecutionPolicy Bypass -File init-db.ps1
```

### Port Already in Use
```powershell
netstat -ano | findstr :8001    # Find process
taskkill /PID <PID> /F          # Kill it
```

### SQLite3 Not Found
Download from [sqlite.org](https://www.sqlite.org/download.html) and add to PATH

See [SETUP.md](SETUP.md) for more solutions.

## 📊 Features

✅ **Authentication**
- Email/password login with OTP verification
- JWT token management
- Admin role support

✅ **GIS Visualization**
- Leaflet map with farmer field boundaries
- Interactive polygon visualization
- Real-time coordinate data

✅ **Analytics**
- Policy dashboards
- Performance reports
- Filter and search capabilities

✅ **Database**
- SQLite with full schema
- 11 test farmers with land plots
- Sample policy data
- Seed coordinates for map visualization

## 🚀 Recent Improvements

✅ **Configuration Cleanup**
- Centralized all config in `.env`
- Fixed service port defaults (Auth: 8089→8001, GIS: 8090→8083)
- Absolute database path resolution
- Shared config package for all services

✅ **Map Visualization**
- Fixed polygon rendering on Leaflet map
- All 11 fields now visible with colors
- Interactive field selection

✅ **Database**
- All migrations included (1-9)
- Test data seeded
- Coordinates loaded for map display

## 📞 Support

- **Configuration Issues**: See [CONFIGURATION-CLEANUP-REPORT.md](CONFIGURATION-CLEANUP-REPORT.md)
- **Setup Issues**: See [SETUP.md](SETUP.md)
- **Quick Commands**: See [QUICK-REFERENCE.md](QUICK-REFERENCE.md)
- **Database Schema**: See `database/migrations/`
- **Requirements**: See `docs/requirements.md`

## 🎯 Next Steps

1. ✅ Read [QUICK-REFERENCE.md](QUICK-REFERENCE.md) for command overview
2. ? Run: `init-db.ps1` then `start-services.ps1`
3. ✅ Access http://localhost:3000
4. ✅ Login with admin@test.com / admin123 or farmer@test.com / farmer123
5. ✅ Explore GIS dashboard and analytics

---

**Status**: ✅ Ready to deploy  
**Last Updated**: Configuration cleanup complete  
**All Services**: Properly configured and coordinated
