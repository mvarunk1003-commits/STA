@echo off
setlocal
chcp 65001 >nul
title SSTPA — Organization Server ^& Database

echo ========================================================
echo   Shaankara Tattva Prasara Abhiyana (SSTPA)
echo   Starting Express API Server ^& SQLite Database
echo ========================================================
echo.

cd /d "%~dp0backend"
if errorlevel 1 (
    echo [ERROR] Could not locate backend directory.
    pause
    exit /b 1
)

if not exist node_modules (
    echo [INFO] Installing backend dependencies...
    call npm install
    if errorlevel 1 (
        echo [ERROR] npm install failed.
        pause
        exit /b 1
    )
)

echo [INFO] Launching server...
node server.js
if errorlevel 1 (
    echo.
    echo [ERROR] Server exited with an error.
)

pause
endlocal
