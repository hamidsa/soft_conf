@echo off
echo ===============================
echo   Remove Windows Service
echo ===============================
echo.

:: Check admin rights
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo ERROR: Please run as Administrator!
    pause
    exit /b 1
)

echo Stopping MEXCPriceMonitor service...
net stop MEXCPriceMonitor >nul 2>&1

echo Deleting service...
sc delete MEXCPriceMonitor >nul 2>&1

echo Killing any remaining Python processes...
taskkill /f /im python.exe >nul 2>&1
taskkill /f /im pythonw.exe >nul 2>&1

echo.
echo ✅ Service removed successfully!
echo.
pause