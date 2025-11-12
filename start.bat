@echo off
echo ========================================
echo   Starting HealthPredict Application
echo ========================================
echo.

REM Start Backend
echo [1/2] Starting Backend Server...
start "HealthPredict Backend" cmd /k "cd backend && venv\Scripts\activate && python main.py"
timeout /t 3 /nobreak >nul

REM Start Frontend
echo [2/2] Starting Frontend Server...
start "HealthPredict Frontend" cmd /k "cd frontend && npm run dev"
timeout /t 3 /nobreak >nul

echo.
echo ========================================
echo   HealthPredict is Starting!
echo ========================================
echo.
echo Backend:  http://localhost:8000
echo Frontend: http://localhost:3000
echo.
echo Press any key to open the website...
pause >nul

REM Open browser
start http://localhost:3000

echo.
echo Website opened in browser!
echo.
echo To stop servers, close the terminal windows.
echo.
pause
