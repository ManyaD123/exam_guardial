@echo off
echo Starting Backend...
start cmd /k "cd /d %~dp0backend && npm start"

timeout /t 2 /nobreak >nul

echo Starting Student Interface...
start cmd /k "cd /d %~dp0frontend\sentinel-client && npm start"

timeout /t 2 /nobreak >nul

echo Starting Admin Dashboard...
start cmd /k "cd /d %~dp0frontend\admin-dashboard && npm start"

echo.
echo All services are starting...
echo Wait 30 seconds, then open:
echo http://localhost:3000 (Student)
echo http://localhost:3001 (Admin)
pause
