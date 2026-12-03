@echo off
setlocal
chcp 65001 >nul
title SSTPA — Build Mobile Release APK

echo ========================================================
echo   Shaankara Tattva Prasara Abhiyana (SSTPA)
echo   Building Flutter Mobile Release APK
echo ========================================================
echo.

cd /d "%~dp0"
node scripts\build-mobile-release.js
if errorlevel 1 (
    echo.
    echo [ERROR] APK build failed. See details above.
    pause
    exit /b 1
)

echo.
echo Press any key to exit...
pause >nul
endlocal
