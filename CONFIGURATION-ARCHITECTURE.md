# Configuration Architecture Diagram

## Before: Scattered Configuration ❌

```
backend/auth-service/internal/config/config.go
    ├─ PORT: "8089" (WRONG, should be 8001)
    ├─ DB_PATH: "../../../agri-insurance.db" (fragile)
    └─ JWT_SECRET: hardcoded in code

backend/gis-report-service/cmd/main.go
    ├─ PORT: "8090" (WRONG, should be 8083)
    └─ DB_PATH: "../../../agri-insurance.db" (fragile)

backend/analytics-service/cmd/main.go
    ├─ PORT: "8082" (correct)
    └─ DB_PATH: "../../agri-insurance.db" (different path, fragile)

database/init.ps1
    └─ DB_PATH: "agri-insurance.db" (different from services!)

Result: 🔴 Services can't find database, wrong ports, inconsistent paths
```

## After: Centralized Configuration ✅

```
                          ┌─────────────┐
                          │   .env      │
                          │   file      │
                          └──────┬──────┘
                                 │
                   ┌─────────────┼─────────────┐
                   │             │             │
         ┌─────────▼──────┐ ┌───▼─────────┐ ┌▼──────────────┐
         │ DB_PATH=...    │ │ AUTH_PORT   │ │ GIS_PORT      │
         │ JWT_SECRET     │ │ ANALYTICS   │ │ ANALYTICS_P   │
         │ GIN_MODE=debug │ │ _PORT       │ │ Frontend_PORT │
         └─────────┬──────┘ └──────┬──────┘ └────────┬──────┘
                   │               │                 │
        ┌──────────┴───────────────┴─────────────────┴────────┐
        │                                                      │
    backend/shared/config/env.go                        start-services.ps1
        │                                                      │
        ├─ LoadEnvFile()                                  ├─ Loads .env
        ├─ GetDbPath()                    ────────────────┤─ Runs init-db.ps1
        ├─ GetEnv()                                       ├─ Starts services
        └─ GetEnvOrError()                                └─ Monitors status
                   ▲                                          │
                   │                                          │
        ┌──────────┴──────────────────┬──────────────────────┴──────┐
        │          │                  │                             │
   ┌────▼──┐  ┌───▼─────┐  ┌────▼────┐  ┌────────────────┐  ┌─────▼────┐
   │ Auth  │  │ Analytics│  │ GIS     │  │ database/      │  │ frontend │
   │ 8001  │  │ 8082     │  │ 8083    │  │ init.ps1       │  │ 3000     │
   └────┬──┘  └──────────┘  └────┬────┘  └────────────────┘  └──────────┘
        │                        │
        └────────────┬───────────┘
                     │
              ┌──────▼──────┐
              │   SQLite    │
              │   Database  │
              │ (agri-*.db) │
              └─────────────┘

Result: 🟢 All services use consistent config, correct ports, reliable paths
```

## Configuration Flow

```
User runs: powershell -ExecutionPolicy Bypass -File start-services.ps1
                              │
                              ▼
                      ┌──────────────────┐
                      │ Load .env file   │
                      │ env vars set ✓   │
                      └────────┬─────────┘
                               │
                    ┌──────────┴──────────┐
                    │                     │
                    ▼                     ▼
            ┌──────────────────┐  ┌──────────────────┐
            │ Initialize DB    │  │ Start Services   │
            │ (if -InitDb)     │  │ In Background    │
            │                  │  │                  │
            │ Uses GetDbPath() │  │ Each service:    │
            │ (absolute path)  │  │ ├─ Loads .env    │
            │                  │  │ ├─ Gets config   │
            │ Applies all 9    │  │ ├─ Connects DB   │
            │ migrations ✓     │  │ ├─ Starts server │
            │                  │  │ └─ Listens port  │
            └──────────────────┘  └──────────────────┘
                     │                      │
                     └──────────┬───────────┘
                                ▼
                        ┌──────────────────┐
                        │ All Running ✓    │
                        │ Frontend: 3000   │
                        │ Auth: 8001       │
                        │ Analytics: 8082  │
                        │ GIS: 8083        │
                        │ Database: Ready  │
                        └──────────────────┘
```

## Service Configuration Details

### Auth Service
```
File: backend/auth-service/internal/config/config.go

BEFORE:
├─ Port: getEnv("AUTH_PORT", "8089")           ❌ Wrong port
└─ DBPath: getEnv("DB_PATH", "../../../...")   ❌ Fragile path

AFTER:
├─ Port: sharedConfig.GetEnv("AUTH_SERVICE_PORT", "8001")  ✅ Correct
├─ DBPath: sharedConfig.GetDbPath()                        ✅ Absolute
└─ Uses: shared/config/env.go package                       ✅ Centralized
```

### GIS Service
```
File: backend/gis-report-service/cmd/main.go

BEFORE:
├─ Port: os.Getenv("PORT") default "8090"              ❌ Wrong port & var name
└─ DBPath: os.Getenv("DB_PATH") default "../../../..." ❌ Fragile path

AFTER:
├─ Port: sharedConfig.GetEnv("GIS_SERVICE_PORT", "8083")  ✅ Correct & named
├─ DBPath: sharedConfig.GetDbPath()                        ✅ Absolute
└─ Uses: shared/config/env.go package                       ✅ Centralized
```

### Analytics Service
```
File: backend/analytics-service/cmd/main.go

BEFORE:
├─ Port: os.Getenv("PORT") default "8082"          ✅ Correct, but...
└─ DBPath: os.Getenv("DB_PATH") default "../../..." ❌ Fragile path

AFTER:
├─ Port: sharedConfig.GetEnv("ANALYTICS_SERVICE_PORT", "8082") ✅ Correct & named
├─ DBPath: sharedConfig.GetDbPath()                           ✅ Absolute
└─ Uses: shared/config/env.go package                          ✅ Centralized
```

### Database Init Script
```
File: database/init.ps1

BEFORE:
├─ DBPath param: "agri-insurance.db"              ❌ Relative only
├─ No .env loading                                 ❌ Hardcoded
└─ Migrations: Only 007 (missing 008, 009)        ❌ Incomplete

AFTER:
├─ Loads .env file                                ✅ Centralized config
├─ Uses DB_PATH from .env                         ✅ Consistent
├─ Resolves to absolute path                      ✅ Reliable
└─ Migrations: 001-009 all included               ✅ Complete
```

## Go Module Dependencies

### Shared Module (github.com/agrisompo/shared)
```
New File: backend/shared/config/env.go

Exports:
├─ LoadEnvFile() error
├─ GetDbPath() string
├─ GetEnv(key, default) string
└─ GetEnvOrError(key) (string, error)

Go Modules Updated:
├─ backend/auth-service/go.mod
│   └─ require github.com/agrisompo/shared v0.0.0
│       replace github.com/agrisompo/shared => ../shared
│
├─ backend/gis-report-service/go.mod
│   └─ ✅ Added shared module dependency (NEW)
│
└─ backend/analytics-service/go.mod
    └─ ✅ Added shared module dependency (NEW)
```

## Environment Variables Resolution

```
┌─ Start Application ─┐
│                     │
│ 1. LoadEnvFile()    │
│    ├─ Search for    │  Example: Working Directory = e:\AgriSompo\backend\auth-service
│    │   .env upward  │
│    │   from cwd     │  Search Path:
│    │                │  ✓ e:\AgriSompo\backend\auth-service\.env      (not found)
│    │ 2. Parse lines │  ✓ e:\AgriSompo\backend\.env                    (not found)
│    │ 3. Set env     │  ✓ e:\AgriSompo\.env                            (FOUND! ✓)
│    │    vars        │  
│    └─ Stop at       │  Loaded Variables:
│       project root  │  ├─ AUTH_SERVICE_PORT=8001
│                     │  ├─ GIS_SERVICE_PORT=8083
│ 4. GetDbPath()      │  ├─ DB_PATH=agri-insurance.db
│    ├─ Read DB_PATH  │  ├─ JWT_SECRET=...
│    │   env var      │  └─ (others)
│    ├─ Make absolute │  
│    │ 5. Use find    │  DB_PATH Resolution:
│    │   ProjectRoot()│  ├─ Read: DB_PATH=agri-insurance.db (relative)
│    │   to get base  │  ├─ Find project root: e:\AgriSompo
│    │ 6. Join paths  │  ├─ Join: e:\AgriSompo + agri-insurance.db
│    └─ Return        │  └─ Return: e:\AgriSompo\agri-insurance.db (absolute)
│       absolute path │
│                     │
└─────────────────────┘
        │
        ▼
   Connected! ✓
   Database accessible from any working directory
   Services use consistent configuration
```

## Port Mapping

```
┌─────────────────────────────────────────────────────┐
│              Local Network (localhost)               │
├─────────────────────────────────────────────────────┤
│                                                     │
│  Port 3000    ┬─ Frontend React App                │
│               │  URL: http://localhost:3000         │
│               │  Process: npm run dev               │
│               │  Requests go to → Port 8001         │
│               │                                     │
│  Port 8001    ┬─ Auth Service (Go)                 │
│               │  URL: http://localhost:8001         │
│               │  Database: agri-insurance.db        │
│               │  Endpoints: /auth/login, /verify... │
│               │                                     │
│  Port 8082    ┬─ Analytics Service (Go)            │
│               │  URL: http://localhost:8082         │
│               │  Database: agri-insurance.db        │
│               │  Endpoints: /api/dashboard...       │
│               │                                     │
│  Port 8083    ┬─ GIS Service (Go)                  │
│               │  URL: http://localhost:8083         │
│               │  Database: agri-insurance.db        │
│               │  Endpoints: /api/fields...          │
│               │                                     │
│             All services share ──→ agri-insurance.db│
│                                                     │
└─────────────────────────────────────────────────────┘
```

---

**Configuration Status**: ✅ Centralized, Reliable, Production-Ready
