@echo off
:: ==========================================
:: Windows Icon Repair Tool
:: ==========================================

:: Check for Administrator privileges
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Requesting Administrator privileges...
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)

title Windows Icon Repair Tool
color 0A

echo ==========================================
echo        Windows Icon Repair Tool
echo ==========================================
echo.

echo [1/6] Closing Explorer...
taskkill /f /im explorer.exe >nul 2>&1

echo [2/6] Deleting Icon Cache...
del /a /f /q "%localappdata%\IconCache.db" >nul 2>&1
del /a /f /q "%localappdata%\Microsoft\Windows\Explorer\iconcache*" >nul 2>&1
del /a /f /q "%localappdata%\Microsoft\Windows\Explorer\thumbcache*" >nul 2>&1

echo [3/6] Restarting Explorer...
start explorer.exe

echo.
echo [4/6] Running System File Checker...
sfc /scannow

echo.
echo [5/6] Repairing Windows Image...
DISM /Online /Cleanup-Image /RestoreHealth

echo.
echo [6/6] Restarting Explorer...
taskkill /f /im explorer.exe >nul 2>&1
start explorer.exe

echo.
echo ==========================================
echo           Repair Finished
echo ==========================================
echo.
echo Your computer will restart in 10 seconds...
timeout /t 10 /nobreak >nul

shutdown /r /f /t 0