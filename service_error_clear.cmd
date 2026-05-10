# اجرا به عنوان Administrator

# 1. توقف همه processهای پایتون
taskkill /F /IM python.exe
taskkill /F /IM pythonw.exe
taskkill /F /IM py.exe

# 2. یا با PowerShell
Get-Process python, pythonw, py | Stop-Process -Force

# یا خالی کنید
Set-Content "C:\cmd\service_error.log" $null -Force