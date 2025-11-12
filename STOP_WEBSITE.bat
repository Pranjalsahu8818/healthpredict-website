@echo off
echo ========================================
echo   Stopping HealthPredict Website
echo ========================================
echo.

echo Stopping all backend servers...
taskkill /F /IM python.exe 2>nul

echo Stopping all frontend servers...
taskkill /F /IM node.exe 2>nul

echo.
echo ========================================
echo   All servers stopped!
echo ========================================
echo.
pause
