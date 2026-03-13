@echo off
echo ========================================
echo FIXING ALL COMPONENTS
echo ========================================
echo.

echo This will reinstall dependencies for all 3 components
echo This may take 10-15 minutes
echo.
pause

echo.
echo [1/3] Fixing Backend...
echo ========================================
cd /d "%~dp0backend"
if exist node_modules rmdir /s /q node_modules
if exist package-lock.json del package-lock.json
call npm install
if errorlevel 1 (
    echo ❌ Backend installation failed!
    pause
    exit /b 1
)
echo ✓ Backend fixed!
echo.

echo [2/3] Fixing Sentinel Client...
echo ========================================
cd /d "%~dp0frontend\sentinel-client"
if exist node_modules rmdir /s /q node_modules
if exist package-lock.json del package-lock.json
call npm install
if errorlevel 1 (
    echo ❌ Sentinel client installation failed!
    pause
    exit /b 1
)
echo ✓ Sentinel client fixed!
echo.

echo [3/3] Fixing Admin Dashboard...
echo ========================================
cd /d "%~dp0frontend\admin-dashboard"
if exist node_modules rmdir /s /q node_modules
if exist package-lock.json del package-lock.json
call npm install
call npm install jspdf jspdf-autotable
if errorlevel 1 (
    echo ❌ Admin dashboard installation failed!
    pause
    exit /b 1
)
echo ✓ Admin dashboard fixed!
echo.

echo ========================================
echo ✓ ALL COMPONENTS FIXED!
echo ========================================
echo.
echo You can now start the system:
echo 1. Double-click: START_SIMPLE.bat
echo    OR
echo 2. Use individual start files
echo.
pause
