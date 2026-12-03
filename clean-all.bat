@echo off
setlocal
chcp 65001 >nul
title SSTPA — Workspace Maintenance ^& Cleanup

echo ========================================================
echo   Shaankara Tattva Prasara Abhiyana (SSTPA)
echo   Maintenance ^& Cache Optimization
echo ========================================================
echo.

echo [1/3] Cleaning orphaned uploads and temporary images...
cd /d "%~dp0"
node scripts\clean-orphaned-uploads.js
if errorlevel 1 (
    echo [WARN] Upload cleanup reported an issue. Continuing...
)
echo.

echo [2/3] Cleaning mobile app build cache (Flutter clean)...
cd /d "%~dp0backend"
call npm run clean:mobile
if errorlevel 1 (
    echo [WARN] Flutter clean skipped or failed. Continuing...
)
echo.

echo [3/3] Cleaning temporary Gradle and Kotlin caches...
if exist "%~dp0mobile_app\android\.gradle" rd /s /q "%~dp0mobile_app\android\.gradle"
if exist "%~dp0mobile_app\android\.kotlin" rd /s /q "%~dp0mobile_app\android\.kotlin"
echo.

echo ========================================================
echo   Workspace cleaned and optimized successfully!
echo ========================================================
echo.
pause
endlocal
