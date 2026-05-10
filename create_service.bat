@echo off
echo ===============================
echo   Create Windows Service
echo ===============================
echo.

:: Check admin rights
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo ERROR: Please run as Administrator!
    pause
    exit /b 1
)

:: Download NSSM if not exists
if not exist nssm.exe (
    echo Downloading NSSM...
    powershell -Command "Invoke-WebRequest -Uri 'https://nssm.cc/release/nssm-2.24.zip' -OutFile 'nssm.zip'"
    powershell -Command "Expand-Archive -Path nssm.zip -DestinationPath ."
    move "nssm-2.24\win64\nssm.exe" "nssm.exe" >nul 2>&1
    rmdir /s /q "nssm-2.24" >nul 2>&1
    del "nssm.zip" >nul 2>&1
)

:: Install service
echo Installing MEXCPriceMonitor service...
nssm install MEXCPriceMonitor "C:\Users\Administrator\AppData\Local\Programs\Python\Python314\python.exe" "C:\cmd\price_monitor.py"
nssm set MEXCPriceMonitor DisplayName "MEXC Price Monitor"
nssm set MEXCPriceMonitor Description "Monitors MEXC futures prices and stores in MySQL database"
nssm set MEXCPriceMonitor AppDirectory "C:\cmd"
nssm set MEXCPriceMonitor AppStdout "C:\cmd\service.log"
nssm set MEXCPriceMonitor AppStderr "C:\cmd\service_error.log"
nssm set MEXCPriceMonitor Start SERVICE_AUTO_START
nssm set MEXCPriceMonitor AppNoConsole 1

echo.
echo ✅ Service created successfully!
echo.
echo Service commands:
echo   net start MEXCPriceMonitor
echo   net stop MEXCPriceMonitor
echo   sc query MEXCPriceMonitor
echo.
pause