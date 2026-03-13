@echo off
echo ========================================
echo Exam Guardrail System - Quick Start
echo ========================================
echo.

echo [1/4] Starting MongoDB...
start "MongoDB" mongod --dbpath data\db
timeout /t 3 /nobreak > nul

echo [2/4] Starting Backend Server...
cd backend
start "Backend" cmd /k "npm install && npm start"
cd ..
timeout /t 5 /nobreak > nul

echo [3/4] Starting Sentinel Client...
cd frontend\sentinel-client
start "Sentinel Client" cmd /k "npm install && npm start"
cd ..\..
timeout /t 3 /nobreak > nul

echo [4/4] Starting Admin Dashboard...
cd frontend\admin-dashboard
start "Admin Dashboard" cmd /k "npm install && set PORT=3001 && npm start"
cd ..\..

echo.
echo ========================================
echo All services started!
echo ========================================
echo.
echo Backend:          http://localhost:5000
echo Sentinel Client:  http://localhost:3000
echo Admin Dashboard:  http://localhost:3001
echo.
echo Press any key to exit...
pause > nul
