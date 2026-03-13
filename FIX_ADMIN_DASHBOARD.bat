@echo off
echo ========================================
echo FIXING ADMIN DASHBOARD ERROR
echo ========================================
echo.

echo This will fix the "react-scripts is not recognized" error
echo.

echo [1/3] Navigating to admin-dashboard folder...
cd /d "%~dp0frontend\admin-dashboard"
echo Current directory: %CD%
echo.

echo [2/3] Cleaning old installation...
if exist node_modules (
    echo Removing old node_modules...
    rmdir /s /q node_modules
)
if exist package-lock.json (
    echo Removing package-lock.json...
    del package-lock.json
)
echo ✓ Cleanup complete
echo.

echo [3/3] Installing dependencies (this may take 3-5 minutes)...
call npm install
if errorlevel 1 (
    echo.
    echo ❌ ERROR: Installation failed!
    echo.
    echo Try these solutions:
    echo 1. Make sure you have internet connection
    echo 2. Run this as Administrator
    echo 3. Clear npm cache: npm cache clean --force
    echo.
    pause
    exit /b 1
)
echo.

echo Installing PDF dependencies...
call npm install jspdf jspdf-autotable
echo.

echo ========================================
echo ✓ ADMIN DASHBOARD FIXED!
echo ========================================
echo.
echo You can now start the admin dashboard.
echo Run: START_ADMIN.bat
echo.
pause
