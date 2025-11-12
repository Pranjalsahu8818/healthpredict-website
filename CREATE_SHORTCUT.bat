@echo off
echo ========================================
echo   Creating Desktop Shortcut
echo ========================================
echo.

set SCRIPT_DIR=%~dp0
set DESKTOP=%USERPROFILE%\Desktop

echo Creating shortcut on your desktop...

powershell -Command "$WshShell = New-Object -ComObject WScript.Shell; $Shortcut = $WshShell.CreateShortcut('%DESKTOP%\HealthPredict.lnk'); $Shortcut.TargetPath = '%SCRIPT_DIR%start.bat'; $Shortcut.WorkingDirectory = '%SCRIPT_DIR%'; $Shortcut.IconLocation = 'shell32.dll,23'; $Shortcut.Description = 'Start HealthPredict Application'; $Shortcut.Save()"

echo.
echo ========================================
echo   Shortcut created successfully!
echo ========================================
echo.
echo Look for "HealthPredict" icon on your desktop!
echo Double-click it to start your website.
echo.
pause
