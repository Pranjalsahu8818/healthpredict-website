# HealthPredict Startup Script
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  HealthPredict Website Startup" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Kill existing instances
Write-Host "[1/4] Stopping existing servers..." -ForegroundColor Yellow
Get-Process python -ErrorAction SilentlyContinue | Stop-Process -Force
Get-Process node -ErrorAction SilentlyContinue | Stop-Process -Force
Start-Sleep -Seconds 2

# Start Backend
Write-Host "[2/4] Starting Backend Server..." -ForegroundColor Yellow
$backendPath = "$PSScriptRoot\backend"
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$backendPath'; .\venv\Scripts\Activate.ps1; python main.py" -WindowStyle Normal
Write-Host "    Waiting for backend to initialize..." -ForegroundColor Gray
Start-Sleep -Seconds 10

# Test Backend
Write-Host "[3/4] Testing backend connection..." -ForegroundColor Yellow
try {
    $response = Invoke-WebRequest -Uri "http://127.0.0.1:8000/health" -UseBasicParsing -TimeoutSec 5
    if ($response.StatusCode -eq 200) {
        Write-Host "    ✓ Backend is RUNNING!" -ForegroundColor Green
    }
}
catch {
    Write-Host "    ✗ Backend failed to start!" -ForegroundColor Red
    Write-Host "    Please check the backend window for errors" -ForegroundColor Red
    pause
    exit
}

# Start Frontend
Write-Host "[4/4] Starting Frontend Server..." -ForegroundColor Yellow
$frontendPath = "$PSScriptRoot\frontend"
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$frontendPath'; npm run dev" -WindowStyle Normal
Write-Host "    Waiting for frontend to initialize..." -ForegroundColor Gray
Start-Sleep -Seconds 12

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "  ✓ Website Started Successfully!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "  Backend:  http://127.0.0.1:8000" -ForegroundColor White
Write-Host "  Frontend: http://localhost:3000" -ForegroundColor White
Write-Host "  API Docs: http://127.0.0.1:8000/docs" -ForegroundColor White
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Opening browser..." -ForegroundColor Yellow
Start-Sleep -Seconds 3
Start-Process "http://localhost:3000"

Write-Host ""
Write-Host "IMPORTANT: Keep the PowerShell windows open!" -ForegroundColor Yellow
Write-Host "Press any key to exit..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
