@echo off
echo ========================================
echo   Stopping HealthPredict Application
echo ========================================
echo.

echo Stopping Backend Server...
taskkill /F /IM python.exe >nul 2>&1

echo Stopping Frontend Server...
taskkill /F /IM node.exe >nul 2>&1

echo.
echo ========================================
echo   All servers stopped!
echo ========================================
echo.
pause
