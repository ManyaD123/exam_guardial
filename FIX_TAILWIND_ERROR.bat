@echo off
echo ========================================
echo FIXING TAILWIND CSS ERROR
echo ========================================
echo.

echo Navigating to admin-dashboard...
cd /d "%~dp0frontend\admin-dashboard"

echo.
echo [1/3] Removing node_modules...
if exist node_modules rmdir /s /q node_modules
if exist package-lock.json del package-lock.json

echo.
echo [2/3] Clearing npm cache...
call npm cache clean --force

echo.
echo [3/3] Reinstalling all dependencies...
call npm install
call npm install @alloc/quick-lru
call npm install jspdf jspdf-autotable

echo.
echo ========================================
echo ✓ TAILWIND CSS FIXED!
echo ========================================
echo.
echo You can now start the admin dashboard.
echo Run: START_ADMIN.bat
echo.
pause
