@echo off
echo ========================================
echo STARTING EXAM GUARDRAIL SYSTEM
echo ========================================
echo.

echo Checking if Node.js is installed...
node --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Node.js is not installed!
    echo Please install Node.js from https://nodejs.org/
    echo.
    pause
    exit /b 1
)
echo ✓ Node.js is installed
echo.

echo Checking if dependencies are installed...
if not exist "backend\node_modules" (
    echo ERROR: Backend dependencies not installed!
    echo Please run AUTO_FIX.bat first
    echo.
    pause
    exit /b 1
)
if not exist "frontend\sentinel-client\node_modules" (
    echo ERROR: Sentinel client dependencies not installed!
    echo Please run AUTO_FIX.bat first
    echo.
    pause
    exit /b 1
)
if not exist "frontend\admin-dashboard\node_modules" (
    echo ERROR: Admin dashboard dependencies not installed!
    echo Please run AUTO_FIX.bat first
    echo.
    pause
    exit /b 1
)
echo ✓ All dependencies are installed
echo.

echo Starting Backend (Port 5000)...
start "Backend Server" cmd /k "cd /d "%~dp0backend" && npm start"
timeout /t 3 /nobreak >nul

echo Starting Student Interface (Port 3000)...
start "Student Interface" cmd /k "cd /d "%~dp0frontend\sentinel-client" && npm start"
timeout /t 3 /nobreak >nul

echo Starting Admin Dashboard (Port 3001)...
start "Admin Dashboard" cmd /k "cd /d "%~dp0frontend\admin-dashboard" && npm start"

echo.
echo ========================================
echo ✓ ALL SERVICES STARTING...
echo ========================================
echo.
echo 3 terminal windows have been opened:
echo 1. Backend Server (Port 5000)
echo 2. Student Interface (Port 3000)
echo 3. Admin Dashboard (Port 3001)
echo.
echo Wait 30-60 seconds for all services to start, then:
echo - Student Interface: http://localhost:3000
echo - Admin Dashboard: http://localhost:3001
echo.
echo To stop all services, close the 3 terminal windows.
echo.
echo If you see errors in any terminal:
echo 1. Close all 3 terminal windows
echo 2. Run AUTO_FIX.bat
echo 3. Run START_ALL.bat again
echo.
pause
