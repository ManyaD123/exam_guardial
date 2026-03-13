@echo off
setlocal enabledelayedexpansion

echo ========================================
echo   EXAM GUARDRAIL SYSTEM - AUTO SETUP
echo ========================================
echo.

:: Check if running as administrator
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [WARNING] Not running as administrator. Some features may not work.
    echo.
)

:: Color codes
set "GREEN=[92m"
set "RED=[91m"
set "YELLOW=[93m"
set "RESET=[0m"

echo %GREEN%[STEP 1/8] Checking Prerequisites...%RESET%
echo.

:: Check Node.js
where node >nul 2>&1
if %errorLevel% neq 0 (
    echo %RED%[ERROR] Node.js not found!%RESET%
    echo Please install Node.js from: https://nodejs.org/
    pause
    exit /b 1
)
node --version
echo %GREEN%✓ Node.js found%RESET%

:: Check npm
where npm >nul 2>&1
if %errorLevel% neq 0 (
    echo %RED%[ERROR] npm not found!%RESET%
    pause
    exit /b 1
)
npm --version
echo %GREEN%✓ npm found%RESET%

:: Check MongoDB
where mongod >nul 2>&1
if %errorLevel% neq 0 (
    echo %YELLOW%[WARNING] MongoDB not found. Will try Docker...%RESET%
    set USE_DOCKER_MONGO=1
) else (
    mongod --version | findstr "db version"
    echo %GREEN%✓ MongoDB found%RESET%
    set USE_DOCKER_MONGO=0
)

:: Check Python (optional)
where python >nul 2>&1
if %errorLevel% neq 0 (
    echo %YELLOW%[WARNING] Python not found. AI Proctor will not be available.%RESET%
    set HAS_PYTHON=0
) else (
    python --version
    echo %GREEN%✓ Python found%RESET%
    set HAS_PYTHON=1
)

echo.
echo %GREEN%[STEP 2/8] Creating Data Directories...%RESET%
if not exist "data\db" mkdir data\db
echo %GREEN%✓ Data directories created%RESET%

echo.
echo %GREEN%[STEP 3/8] Setting up Backend...%RESET%
cd backend

:: Create .env if not exists
if not exist ".env" (
    echo PORT=5000> .env
    echo MONGODB_URI=mongodb://localhost:27017/exam_guardrail>> .env
    echo FRONTEND_URL=http://localhost:3000>> .env
    echo JWT_SECRET=exam_guardrail_secret_key_2024>> .env
    echo NODE_ENV=development>> .env
    echo %GREEN%✓ Backend .env created%RESET%
)

:: Install backend dependencies
echo Installing backend dependencies...
call npm install --silent
if %errorLevel% neq 0 (
    echo %RED%[ERROR] Backend npm install failed!%RESET%
    pause
    exit /b 1
)
echo %GREEN%✓ Backend dependencies installed%RESET%

cd ..

echo.
echo %GREEN%[STEP 4/8] Setting up Sentinel Client...%RESET%
cd frontend\sentinel-client

:: Create .env if not exists
if not exist ".env" (
    echo REACT_APP_BACKEND_URL=http://localhost:5000> .env
    echo %GREEN%✓ Sentinel Client .env created%RESET%
)

:: Install sentinel dependencies
echo Installing Sentinel Client dependencies...
call npm install --silent
if %errorLevel% neq 0 (
    echo %RED%[ERROR] Sentinel Client npm install failed!%RESET%
    pause
    exit /b 1
)
echo %GREEN%✓ Sentinel Client dependencies installed%RESET%

cd ..\..

echo.
echo %GREEN%[STEP 5/8] Setting up Admin Dashboard...%RESET%
cd frontend\admin-dashboard

:: Create .env if not exists
if not exist ".env" (
    echo REACT_APP_BACKEND_URL=http://localhost:5000> .env
    echo PORT=3001>> .env
    echo %GREEN%✓ Admin Dashboard .env created%RESET%
)

:: Install admin dependencies
echo Installing Admin Dashboard dependencies...
call npm install --silent
if %errorLevel% neq 0 (
    echo %RED%[ERROR] Admin Dashboard npm install failed!%RESET%
    pause
    exit /b 1
)
echo %GREEN%✓ Admin Dashboard dependencies installed%RESET%

cd ..\..

echo.
echo %GREEN%[STEP 6/8] Setting up AI Proctor (Optional)...%RESET%
if %HAS_PYTHON%==1 (
    cd ai-proctor
    
    :: Create virtual environment
    if not exist "venv" (
        echo Creating Python virtual environment...
        python -m venv venv
        echo %GREEN%✓ Virtual environment created%RESET%
    )
    
    :: Install Python dependencies
    echo Installing AI Proctor dependencies...
    call venv\Scripts\activate.bat
    pip install --quiet -r requirements.txt
    if %errorLevel% neq 0 (
        echo %YELLOW%[WARNING] AI Proctor setup failed. Continuing...%RESET%
    ) else (
        echo %GREEN%✓ AI Proctor dependencies installed%RESET%
    )
    call deactivate
    
    cd ..
) else (
    echo %YELLOW%Skipping AI Proctor setup (Python not found)%RESET%
)

echo.
echo %GREEN%[STEP 7/8] Starting Services...%RESET%
echo.

:: Start MongoDB
if %USE_DOCKER_MONGO%==1 (
    echo Starting MongoDB with Docker...
    docker run -d --name exam_guardrail_mongo -p 27017:27017 mongo:7.0
    if %errorLevel% neq 0 (
        echo %RED%[ERROR] Failed to start MongoDB with Docker!%RESET%
        echo Please install Docker or MongoDB manually.
        pause
        exit /b 1
    )
    echo %GREEN%✓ MongoDB started with Docker%RESET%
    timeout /t 5 /nobreak >nul
) else (
    echo Starting MongoDB...
    start "MongoDB" /MIN mongod --dbpath data\db
    echo %GREEN%✓ MongoDB started%RESET%
    timeout /t 3 /nobreak >nul
)

:: Start Backend
echo Starting Backend Server...
cd backend
start "Backend Server" cmd /k "npm start"
cd ..
echo %GREEN%✓ Backend server starting...%RESET%
timeout /t 5 /nobreak >nul

:: Start Sentinel Client
echo Starting Sentinel Client...
cd frontend\sentinel-client
start "Sentinel Client" cmd /k "npm start"
cd ..\..
echo %GREEN%✓ Sentinel Client starting...%RESET%
timeout /t 3 /nobreak >nul

:: Start Admin Dashboard
echo Starting Admin Dashboard...
cd frontend\admin-dashboard
start "Admin Dashboard" cmd /k "set PORT=3001 && npm start"
cd ..\..
echo %GREEN%✓ Admin Dashboard starting...%RESET%

echo.
echo %GREEN%[STEP 8/8] Waiting for services to be ready...%RESET%
echo This may take 30-60 seconds...
timeout /t 30 /nobreak >nul

echo.
echo ========================================
echo   🎉 SETUP COMPLETE!
echo ========================================
echo.
echo %GREEN%All services are starting up!%RESET%
echo.
echo 📍 Access your applications:
echo.
echo   Student Portal:    http://localhost:3000
echo   Admin Dashboard:   http://localhost:3001
echo   Backend API:       http://localhost:5000
echo.
echo ========================================
echo.
echo %YELLOW%Opening applications in your browser...%RESET%
timeout /t 5 /nobreak >nul

:: Open browsers
start http://localhost:3000
timeout /t 2 /nobreak >nul
start http://localhost:3001

echo.
echo %GREEN%✓ Browsers opened!%RESET%
echo.
echo ========================================
echo   QUICK START GUIDE
echo ========================================
echo.
echo 1. Student Portal (http://localhost:3000)
echo    - Enter your name, email, and exam ID
echo    - Click "Start Exam"
echo    - Grant webcam permissions
echo.
echo 2. Admin Dashboard (http://localhost:3001)
echo    - View all students in real-time
echo    - Monitor violations as they happen
echo    - Click "View Report" for detailed analysis
echo.
echo 3. Test Violations:
echo    - Press Ctrl+C (copy attempt)
echo    - Switch tabs
echo    - Resize window
echo    - Right-click
echo.
echo ========================================
echo.
echo %YELLOW%To stop all services, close all terminal windows%RESET%
echo %YELLOW%or press Ctrl+C in each window.%RESET%
echo.
echo Press any key to exit this setup window...
pause >nul
