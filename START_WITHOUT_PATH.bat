@echo off
title Exam Guardrail - Start (No PATH Required)
color 0A

echo ========================================
echo   EXAM GUARDRAIL - SMART START
echo ========================================
echo.

echo [1/6] Finding MongoDB...

:: Find MongoDB installation
set MONGOD_PATH=

if exist "C:\Program Files\MongoDB\Server\7.0\bin\mongod.exe" (
    set MONGOD_PATH=C:\Program Files\MongoDB\Server\7.0\bin\mongod.exe
    echo Found MongoDB 7.0
) else if exist "C:\Program Files\MongoDB\Server\6.0\bin\mongod.exe" (
    set MONGOD_PATH=C:\Program Files\MongoDB\Server\6.0\bin\mongod.exe
    echo Found MongoDB 6.0
) else if exist "C:\Program Files\MongoDB\Server\5.0\bin\mongod.exe" (
    set MONGOD_PATH=C:\Program Files\MongoDB\Server\5.0\bin\mongod.exe
    echo Found MongoDB 5.0
) else if exist "C:\Program Files\MongoDB\Server\8.0\bin\mongod.exe" (
    set MONGOD_PATH=C:\Program Files\MongoDB\Server\8.0\bin\mongod.exe
    echo Found MongoDB 8.0
) else (
    echo [91mERROR: MongoDB not found![0m
    echo.
    echo Please check if MongoDB is installed at:
    echo C:\Program Files\MongoDB\Server\
    echo.
    pause
    exit /b 1
)

echo [32m✓ MongoDB found![0m

echo.
echo [2/6] Stopping old services...
taskkill /F /FI "WINDOWTITLE eq MongoDB*" 2>nul
taskkill /F /FI "WINDOWTITLE eq Backend*" 2>nul
taskkill /F /FI "WINDOWTITLE eq Student*" 2>nul
taskkill /F /FI "WINDOWTITLE eq Admin*" 2>nul
echo ✓ Cleanup done

echo.
echo [3/6] Creating data directory...
if not exist "data\db" mkdir data\db
echo ✓ Data directory ready

echo.
echo [4/6] Starting MongoDB...
start "MongoDB Server" "%MONGOD_PATH%" --dbpath data\db
echo ✓ MongoDB starting...
timeout /t 5 /nobreak >nul

echo.
echo [5/6] Starting Backend...
cd backend
start "Backend Server" cmd /k "npm start"
cd ..
echo ✓ Backend starting...
timeout /t 8 /nobreak >nul

echo.
echo [6/6] Starting Frontend...
cd frontend\sentinel-client
start "Student Portal" cmd /k "npm start"
cd ..\admin-dashboard
start "Admin Dashboard" cmd /k "set PORT=3001 && npm start"
cd ..\..
echo ✓ Frontend starting...

echo.
echo ========================================
echo   ALL SERVICES STARTED!
echo ========================================
echo.
echo Waiting for apps to compile (30 seconds)...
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
echo Keep all windows open while using the app.
echo.
pause
