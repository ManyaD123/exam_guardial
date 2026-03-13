@echo off
title Exam Guardrail System - One Click Setup
color 0A

echo.
echo  ███████╗██╗  ██╗ █████╗ ███╗   ███╗     ██████╗ ██╗   ██╗ █████╗ ██████╗ ██████╗ 
echo  ██╔════╝╚██╗██╔╝██╔══██╗████╗ ████║    ██╔════╝ ██║   ██║██╔══██╗██╔══██╗██╔══██╗
echo  █████╗   ╚███╔╝ ███████║██╔████╔██║    ██║  ███╗██║   ██║███████║██████╔╝██║  ██║
echo  ██╔══╝   ██╔██╗ ██╔══██║██║╚██╔╝██║    ██║   ██║██║   ██║██╔══██║██╔══██╗██║  ██║
echo  ███████╗██╔╝ ██╗██║  ██║██║ ╚═╝ ██║    ╚██████╔╝╚██████╔╝██║  ██║██║  ██║██████╔╝
echo  ╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝╚═╝     ╚═╝     ╚═════╝  ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝╚═════╝ 
echo.
echo  ═══════════════════════════════════════════════════════════════════════════════
echo                        ONE-CLICK AUTOMATED INSTALLER
echo  ═══════════════════════════════════════════════════════════════════════════════
echo.

:: Check prerequisites
echo [1/5] Checking system requirements...
where node >nul 2>&1 || (echo ERROR: Node.js not installed! && pause && exit)
where npm >nul 2>&1 || (echo ERROR: npm not installed! && pause && exit)
echo ✓ Node.js and npm found

:: Setup backend
echo.
echo [2/5] Installing backend dependencies...
cd backend
if not exist ".env" (
    echo PORT=5000> .env
    echo MONGODB_URI=mongodb://localhost:27017/exam_guardrail>> .env
    echo FRONTEND_URL=http://localhost:3000>> .env
)
call npm install >nul 2>&1
echo ✓ Backend ready

:: Setup sentinel client
echo.
echo [3/5] Installing student portal...
cd ..\frontend\sentinel-client
if not exist ".env" echo REACT_APP_BACKEND_URL=http://localhost:5000> .env
call npm install >nul 2>&1
echo ✓ Student portal ready

:: Setup admin dashboard
echo.
echo [4/5] Installing admin dashboard...
cd ..\admin-dashboard
if not exist ".env" (
    echo REACT_APP_BACKEND_URL=http://localhost:5000> .env
    echo PORT=3001>> .env
)
call npm install >nul 2>&1
echo ✓ Admin dashboard ready

cd ..\..

:: Start services
echo.
echo [5/5] Starting all services...
if not exist "data\db" mkdir data\db

:: Check for MongoDB
where mongod >nul 2>&1
if %errorLevel% equ 0 (
    start "MongoDB" /MIN mongod --dbpath data\db
    timeout /t 3 /nobreak >nul
) else (
    echo WARNING: MongoDB not found. Trying Docker...
    docker run -d --name exam_mongo -p 27017:27017 mongo:7.0 >nul 2>&1
    timeout /t 5 /nobreak >nul
)

start "Backend" /MIN cmd /c "cd backend && npm start"
timeout /t 5 /nobreak >nul

start "Student Portal" /MIN cmd /c "cd frontend\sentinel-client && npm start"
timeout /t 3 /nobreak >nul

start "Admin Dashboard" /MIN cmd /c "cd frontend\admin-dashboard && set PORT=3001 && npm start"

echo.
echo ✓ All services starting...
echo.
echo  ═══════════════════════════════════════════════════════════════════════════════
echo                              🎉 SETUP COMPLETE! 🎉
echo  ═══════════════════════════════════════════════════════════════════════════════
echo.
echo  Waiting for services to initialize (30 seconds)...
timeout /t 30 /nobreak >nul

echo.
echo  Opening applications in your browser...
start http://localhost:3000
timeout /t 2 /nobreak >nul
start http://localhost:3001

echo.
echo  ═══════════════════════════════════════════════════════════════════════════════
echo                                YOUR APPLICATIONS
echo  ═══════════════════════════════════════════════════════════════════════════════
echo.
echo    🎓 Student Portal:     http://localhost:3000
echo    👨‍💼 Admin Dashboard:    http://localhost:3001
echo    🔧 Backend API:        http://localhost:5000
echo.
echo  ═══════════════════════════════════════════════════════════════════════════════
echo.
echo  Press any key to exit (services will continue running in background)
pause >nul
