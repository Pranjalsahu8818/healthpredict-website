@echo off
cls
echo ========================================
echo   HealthPredict Website Startup
echo ========================================
echo.

REM Kill any existing instances
echo [1/5] Stopping any existing servers...
taskkill /F /IM python.exe 2>nul
taskkill /F /IM node.exe 2>nul
timeout /t 3 /nobreak >nul

REM Start Backend
echo [2/5] Starting Backend Server (Port 8000)...
cd /d "%~dp0backend"
start "HealthPredict Backend - DO NOT CLOSE" cmd /k "venv\Scripts\activate && python main.py"
echo     Waiting for backend to start...
timeout /t 8 /nobreak >nul

REM Test Backend
echo [3/5] Testing backend connection...
powershell -Command "try { $response = Invoke-WebRequest -Uri 'http://127.0.0.1:8000/health' -UseBasicParsing; if ($response.StatusCode -eq 200) { Write-Host '     Backend is RUNNING!' -ForegroundColor Green } } catch { Write-Host '     Backend failed to start!' -ForegroundColor Red }"
timeout /t 2 /nobreak >nul

REM Start Frontend
echo [4/5] Starting Frontend Server (Port 3000)...
cd /d "%~dp0frontend"
start "HealthPredict Frontend - DO NOT CLOSE" cmd /k "npm run dev"
echo     Waiting for frontend to start...
timeout /t 10 /nobreak >nul

echo [5/5] Opening website in browser...
timeout /t 3 /nobreak >nul
start http://localhost:3000

echo.
echo ========================================
echo   Website Started Successfully!
echo ========================================
echo   Backend:  http://127.0.0.1:8000
echo   Frontend: http://localhost:3000
echo   API Docs: http://127.0.0.1:8000/docs
echo ========================================
echo.
echo IMPORTANT: Keep the two CMD windows open!
echo Close them to stop the servers.
echo.
echo Press any key to close this window...
pause >nul
