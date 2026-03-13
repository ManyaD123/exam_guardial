@echo off
echo ========================================
echo EXAM GUARDRAIL SYSTEM - AUTO FIX SCRIPT
echo ========================================
echo.

echo [1/6] Checking Node.js installation...
node --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Node.js is not installed!
    echo Please install Node.js from https://nodejs.org/
    pause
    exit /b 1
)
echo ✓ Node.js is installed
echo.

echo [2/6] Cleaning old installations...
echo Cleaning backend...
cd backend
if exist node_modules rmdir /s /q node_modules
if exist package-lock.json del package-lock.json
cd ..

echo Cleaning sentinel-client...
cd frontend\sentinel-client
if exist node_modules rmdir /s /q node_modules
if exist package-lock.json del package-lock.json
cd ..\..

echo Cleaning admin-dashboard...
cd frontend\admin-dashboard
if exist node_modules rmdir /s /q node_modules
if exist package-lock.json del package-lock.json
cd ..\..
echo ✓ Cleanup complete
echo.

echo [3/6] Installing backend dependencies...
cd backend
call npm install
if errorlevel 1 (
    echo ERROR: Backend installation failed!
    pause
    exit /b 1
)
echo ✓ Backend dependencies installed
cd ..
echo.

echo [4/6] Installing sentinel-client dependencies...
cd frontend\sentinel-client
call npm install
if errorlevel 1 (
    echo ERROR: Sentinel client installation failed!
    pause
    exit /b 1
)
echo ✓ Sentinel client dependencies installed
cd ..\..
echo.

echo [5/6] Installing admin-dashboard dependencies...
cd frontend\admin-dashboard
call npm install
call npm install jspdf jspdf-autotable
if errorlevel 1 (
    echo ERROR: Admin dashboard installation failed!
    pause
    exit /b 1
)
echo ✓ Admin dashboard dependencies installed
cd ..\..
echo.

echo [6/6] Verifying environment files...
if not exist backend\.env (
    echo Creating backend\.env...
    copy backend\.env.example backend\.env
)
if not exist frontend\sentinel-client\.env (
    echo Creating sentinel-client\.env...
    echo REACT_APP_BACKEND_URL=http://localhost:5000 > frontend\sentinel-client\.env
)
if not exist frontend\admin-dashboard\.env (
    echo Creating admin-dashboard\.env...
    echo REACT_APP_BACKEND_URL=http://localhost:5000 > frontend\admin-dashboard\.env
    echo PORT=3001 >> frontend\admin-dashboard\.env
)
echo ✓ Environment files ready
echo.

echo ========================================
echo ✓ SETUP COMPLETE!
echo ========================================
echo.
echo To start the system, run these commands in 3 separate terminals:
echo.
echo Terminal 1: cd backend ^&^& npm start
echo Terminal 2: cd frontend\sentinel-client ^&^& npm start
echo Terminal 3: cd frontend\admin-dashboard ^&^& npm start
echo.
echo Or simply run: START_ALL.bat
echo.
pause
