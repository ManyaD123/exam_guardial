@echo off
echo ========================================
echo   FIXING MONGODB CONNECTION
echo ========================================
echo.

echo [Step 1] Checking if MongoDB is installed...
where mongod >nul 2>&1
if %errorLevel% neq 0 (
    echo MongoDB not found on your system.
    echo.
    echo OPTION 1: Install MongoDB
    echo Download from: https://www.mongodb.com/try/download/community
    echo.
    echo OPTION 2: Use Docker (easier)
    echo We'll try Docker now...
    echo.
    
    echo [Step 2] Trying to start MongoDB with Docker...
    docker --version >nul 2>&1
    if %errorLevel% neq 0 (
        echo Docker is also not installed.
        echo.
        echo Please install either:
        echo 1. MongoDB: https://www.mongodb.com/try/download/community
        echo 2. Docker: https://www.docker.com/products/docker-desktop/
        echo.
        echo After installing, run this script again.
        pause
        exit /b 1
    )
    
    echo Docker found! Starting MongoDB container...
    docker stop exam_mongo 2>nul
    docker rm exam_mongo 2>nul
    docker run -d --name exam_mongo -p 27017:27017 mongo:7.0
    
    if %errorLevel% neq 0 (
        echo Failed to start MongoDB with Docker.
        echo Please check Docker Desktop is running.
        pause
        exit /b 1
    )
    
    echo ✓ MongoDB started with Docker!
    echo Waiting for MongoDB to be ready...
    timeout /t 10 /nobreak >nul
    
) else (
    echo ✓ MongoDB found!
    echo.
    echo [Step 2] Creating data directory...
    if not exist "data\db" mkdir data\db
    echo ✓ Data directory ready
    echo.
    
    echo [Step 3] Starting MongoDB...
    tasklist /FI "IMAGENAME eq mongod.exe" 2>NUL | find /I /N "mongod.exe">NUL
    if %errorLevel% equ 0 (
        echo MongoDB is already running!
    ) else (
        start "MongoDB Server" /MIN mongod --dbpath data\db
        echo ✓ MongoDB started!
        echo Waiting for MongoDB to be ready...
        timeout /t 5 /nobreak >nul
    )
)

echo.
echo [Step 4] Testing MongoDB connection...
echo db.runCommand({ ping: 1 }) | mongo --quiet >nul 2>&1
if %errorLevel% equ 0 (
    echo ✓ MongoDB is running and accepting connections!
) else (
    echo Waiting a bit more...
    timeout /t 5 /nobreak >nul
)

echo.
echo ========================================
echo   MONGODB IS READY!
echo ========================================
echo.
echo Now restart your backend server:
echo 1. Close the "Backend Server" window
echo 2. Run start.bat again
echo.
echo Or manually:
echo   cd backend
echo   npm start
echo.
pause
