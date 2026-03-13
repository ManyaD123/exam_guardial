@echo off
title Exam Guardrail - Simple Start (No MongoDB)
color 0A

echo ========================================
echo   EXAM GUARDRAIL SYSTEM
echo   No MongoDB Required!
echo ========================================
echo.

echo [1/4] Stopping old services...
taskkill /F /FI "WINDOWTITLE eq Backend*" 2>nul
taskkill /F /FI "WINDOWTITLE eq Student*" 2>nul
taskkill /F /FI "WINDOWTITLE eq Admin*" 2>nul
echo Done

echo.
echo [2/4] Starting Backend...
cd backend
start "Backend Server" cmd /k "npm start"
cd ..
echo Backend starting...
timeout /t 8 /nobreak >nul

echo.
echo [3/4] Starting Student Portal...
cd frontend\sentinel-client
start "Student Portal" cmd /k "npm start"
cd ..\..
echo Student Portal starting...
timeout /t 3 /nobreak >nul

echo.
echo [4/4] Starting Admin Dashboard...
cd frontend\admin-dashboard
start "Admin Dashboard" cmd /k "set PORT=3001 && npm start"
cd ..\..
echo Admin Dashboard starting...

echo.
echo ========================================
echo   SERVICES STARTING!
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
echo   READY TO USE!
echo ========================================
echo.
echo   Student Portal:    http://localhost:3000
echo   Admin Dashboard:   http://localhost:3001
echo   Backend API:       http://localhost:5000
echo.
echo   Database: File-based (JSON files)
echo   Location: backend\database\data\
echo.
echo Keep all windows open while using the app.
echo.
pause
