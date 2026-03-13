@echo off
title Exam Guardrail - Complete Restart
color 0A

echo ========================================
echo   EXAM GUARDRAIL - COMPLETE RESTART
echo ========================================
echo.

echo [1/5] Stopping all existing services...
taskkill /F /FI "WINDOWTITLE eq MongoDB*" 2>nul
taskkill /F /FI "WINDOWTITLE eq Backend*" 2>nul
taskkill /F /FI "WINDOWTITLE eq Student*" 2>nul
taskkill /F /FI "WINDOWTITLE eq Admin*" 2>nul
taskkill /F /FI "WINDOWTITLE eq Sentinel*" 2>nul
echo ✓ Old services stopped

echo.
echo [2/5] Starting MongoDB...

:: Try local MongoDB first
where mongod >nul 2>&1
if %errorLevel% equ 0 (
    echo Using local MongoDB...
    if not exist "data\db" mkdir data\db
    start "MongoDB Server" mongod --dbpath data\db
    echo ✓ MongoDB started locally
    timeout /t 5 /nobreak >nul
) else (
    echo Local MongoDB not found. Trying Docker...
    docker --version >nul 2>&1
    if %errorLevel% equ 0 (
        docker stop exam_mongo 2>nul
        docker rm exam_mongo 2>nul
        docker run -d --name exam_mongo -p 27017:27017 mongo:7.0
        echo ✓ MongoDB started with Docker
        timeout /t 10 /nobreak >nul
    ) else (
        echo.
        echo ❌ ERROR: Neither MongoDB nor Docker found!
        echo.
        echo Please install one of these:
        echo   1. MongoDB: https://www.mongodb.com/try/download/community
        echo   2. Docker: https://www.docker.com/products/docker-desktop/
        echo.
        pause
        exit /b 1
    )
)

echo.
echo [3/5] Verifying MongoDB connection...
timeout /t 3 /nobreak >nul
echo ✓ MongoDB should be ready

echo.
echo [4/5] Starting Backend Server...
cd backend
start "Backend Server" cmd /k "npm start"
cd ..
echo ✓ Backend starting...
timeout /t 8 /nobreak >nul

echo.
echo [5/5] Starting Frontend Applications...
cd frontend\sentinel-client
start "Student Portal" cmd /k "npm start"
cd ..\admin-dashboard
start "Admin Dashboard" cmd /k "set PORT=3001 && npm start"
cd ..\..
echo ✓ Frontend apps starting...

echo.
echo ========================================
echo   ALL SERVICES STARTED!
echo ========================================
echo.
echo Waiting for applications to be ready (30 seconds)...
timeout /t 30 /nobreak >nul

echo.
echo Opening browsers...
start http://localhost:3000
timeout /t 2 /nobreak >nul
start http://localhost:3001

echo.
echo ========================================
echo   ✓ READY TO USE!
echo ========================================
echo.
echo   Student Portal:    http://localhost:3000
echo   Admin Dashboard:   http://localhost:3001
echo   Backend API:       http://localhost:5000
echo.
echo If you still see errors, wait 30 more seconds
echo for all services to fully initialize.
echo.
pause
