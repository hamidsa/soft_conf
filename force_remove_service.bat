@echo off
echo ===============================
echo   Force Remove Windows Service
echo ===============================
echo.

:: Check admin rights
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo ERROR: Please run as Administrator!
    pause
    exit /b 1
)

echo Step 1: Stopping service...
net stop MEXCPriceMonitor >nul 2>&1

echo Step 2: Force deleting service...
sc delete MEXCPriceMonitor >nul 2>&1

echo Step 3: Alternative deletion method...
wmic service where "name='MEXCPriceMonitor'" delete >nul 2>&1

echo Step 4: Killing related processes...
taskkill /f /im python.exe >nul 2>&1
taskkill /f /im pythonw.exe >nul 2>&1
taskkill /f /im nssm.exe >nul 2>&1

echo Step 5: Cleaning registry...
reg delete "HKLM\SYSTEM\CurrentControlSet\Services\MEXCPriceMonitor" /f >nul 2>&1

echo.
echo Step 6: Waiting for system to process...
timeout /t 5 /nobreak >nul

echo Step 7: Final check...
sc query MEXCPriceMonitor >nul 2>&1
if %errorLevel% equ 0 (
    echo ❌ Service still exists! Trying one more method...
    powershell -Command "Remove-Service -Name 'MEXCPriceMonitor' -ErrorAction SilentlyContinue"
) else (
    echo ✅ Service removed successfully!
)

echo.
pause