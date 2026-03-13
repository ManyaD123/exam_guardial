@echo off
echo ========================================
echo   EXAM GUARDRAIL - FAST SETUP
echo ========================================
echo.

echo [1/3] Installing dependencies (this takes 2-3 minutes first time)...
cd backend && call npm install --silent
cd ..\frontend\sentinel-client && call npm install --silent
cd ..\admin-dashboard && call npm install --silent
cd ..\..

echo.
echo [2/3] Creating config files...
if not exist "backend\.env" (
    echo PORT=5000> backend\.env
    echo MONGODB_URI=mongodb://localhost:27017/exam_guardrail>> backend\.env
    echo FRONTEND_URL=http://localhost:3000>> backend\.env
)
if not exist "frontend\sentinel-client\.env" echo REACT_APP_BACKEND_URL=http://localhost:5000> frontend\sentinel-client\.env
if not exist "frontend\admin-dashboard\.env" (
    echo REACT_APP_BACKEND_URL=http://localhost:5000> frontend\admin-dashboard\.env
    echo PORT=3001>> frontend\admin-dashboard\.env
)
if not exist "data\db" mkdir data\db

echo.
echo [3/3] Starting services...
start "MongoDB" /MIN mongod --dbpath data\db 2>nul || docker run -d --name exam_mongo -p 27017:27017 mongo:7.0 2>nul
timeout /t 3 /nobreak >nul
start "Backend" /MIN cmd /c "cd backend && npm start"
timeout /t 5 /nobreak >nul
start "Student" /MIN cmd /c "cd frontend\sentinel-client && npm start"
timeout /t 2 /nobreak >nul
start "Admin" /MIN cmd /c "cd frontend\admin-dashboard && set PORT=3001 && npm start"

echo.
echo ✓ Done! Opening in 20 seconds...
timeout /t 20 /nobreak >nul
start http://localhost:3000
start http://localhost:3001

echo.
echo Student Portal: http://localhost:3000
echo Admin Dashboard: http://localhost:3001
echo.
pause
