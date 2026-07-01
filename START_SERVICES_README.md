# AgriSompo Services Launcher

Quick start scripts to launch all AgriSompo services in individual terminal windows.

## Available Scripts

### 1. PowerShell Script (Windows)
```powershell
.\start-all-services.ps1
```

**Features:**
- Launches 4 services in separate PowerShell windows
- Color-coded output for easy monitoring
- Automatic 2-second stagger between startups to prevent conflicts
- Displays service URLs and login credentials

**Prerequisites:**
- PowerShell execution policy must allow script execution
- If blocked, run: `Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser`

---

### 2. Batch Script (Windows CMD)
```cmd
start-all-services.bat
```

**Features:**
- Launches 4 services in separate CMD windows
- Window titles show service name and port
- Displays service URLs and login credentials
- Simple, lightweight alternative to PowerShell

**Run:**
- Double-click `start-all-services.bat` from File Explorer, or
- Open CMD and run: `start-all-services.bat`

---

## Services Started

| Service | Port | URL | Language |
|---------|------|-----|----------|
| **Auth Service** | 8001 | http://localhost:8001 | Go |
| **Analytics Service** | 8082 | http://localhost:8082 | Go |
| **GIS Service** | 8083 | http://localhost:8083 | Go |
| **Frontend** | 3001 | http://localhost:3001 | React/Vite |

---

## Health Checks

Verify all services are running:

```powershell
# PowerShell
(Invoke-WebRequest http://localhost:8001/health -UseBasicParsing).StatusCode
(Invoke-WebRequest http://localhost:8082/health -UseBasicParsing).StatusCode
(Invoke-WebRequest http://localhost:8083/health -UseBasicParsing).StatusCode
```

Expected output: `200` for each service

---

## Default Credentials

| Field | Value |
|-------|-------|
| Email | admin@test.com |
| Password | admin123 |
| Email | farmer@test.com |
| Password | farmer123 |

---

## Manual Startup (Alternative)

If you prefer to start services manually in separate terminals:

```bash
# Terminal 1: Auth Service
cd backend/auth-service
go run cmd/main.go

# Terminal 2: Analytics Service
cd backend/analytics-service
go run cmd/main.go

# Terminal 3: GIS Service
cd backend/gis-report-service
go run cmd/main.go

# Terminal 4: Frontend
cd frontend
npm run dev
```

---

## Troubleshooting

### Services won't start
- Ensure you're in the project root: `E:\AgriSompo`
- Check that port 3000-3001, 8001, 8082, 8083 are not in use
- Verify Go and Node.js are installed

### Can't connect to services
- Check that all services completed startup (look for listening messages)
- Verify services in Task Manager or check with `netstat -ano | findstr :8001`
- Try health endpoint: `http://localhost:8001/health`

### Database errors
- Ensure database file exists: `E:\AgriSompo\agri-insurance.db`
- Check database is initialized with migrations
- Verify `.env` file has correct `DB_PATH` setting

---

## Stop All Services

Click the X button on each terminal window, or:

```powershell
# PowerShell - Kill all services
Get-Process | Where-Object {$_.ProcessName -like "*go*" -or $_.ProcessName -eq "node"} | Stop-Process -Force
```

---

## Notes

- Services run in **debug mode** by default (verbose output)
- For production, set `GIN_MODE=release` in `.env`
- Frontend auto-detects available ports (fallback to 3001 if 3000 is busy)
- Database file is shared across all backend services
