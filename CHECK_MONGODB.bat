@echo off
title MongoDB Installation Check
color 0A

echo ========================================
echo   MONGODB INSTALLATION CHECKER
echo ========================================
echo.

echo [Test 1/5] Checking if mongod command exists...
where mongod >nul 2>&1
if %errorLevel% equ 0 (
    echo [32m✓ PASS: mongod found[0m
    mongod --version | findstr "db version"
) else (
    echo [91m✗ FAIL: mongod not found[0m
    echo MongoDB may not be installed or not in PATH
)

echo.
echo [Test 2/5] Checking if mongo/mongosh command exists...
where mongosh >nul 2>&1
if %errorLevel% equ 0 (
    echo [32m✓ PASS: mongosh found[0m
    mongosh --version
) else (
    where mongo >nul 2>&1
    if %errorLevel% equ 0 (
        echo [32m✓ PASS: mongo found[0m
        mongo --version
    ) else (
        echo [93m⚠ WARNING: mongo/mongosh not found[0m
        echo This is OK if you have MongoDB 6.0+
    )
)

echo.
echo [Test 3/5] Checking MongoDB service...
sc query MongoDB >nul 2>&1
if %errorLevel% equ 0 (
    echo [32m✓ PASS: MongoDB service exists[0m
    sc query MongoDB | findstr "STATE"
    sc query MongoDB | findstr "RUNNING" >nul 2>&1
    if %errorLevel% equ 0 (
        echo [32m✓ MongoDB service is RUNNING[0m
    ) else (
        echo [93m⚠ MongoDB service is STOPPED[0m
        echo.
        echo Would you like to start it? (Y/N)
        set /p start_service=
        if /i "%start_service%"=="Y" (
            echo Starting MongoDB service...
            net start MongoDB
            if %errorLevel% equ 0 (
                echo [32m✓ MongoDB service started successfully[0m
            ) else (
                echo [91m✗ Failed to start MongoDB service[0m
                echo Try running this script as Administrator
            )
        )
    )
) else (
    echo [93m⚠ WARNING: MongoDB service not found[0m
    echo MongoDB might not be installed as a service
)

echo.
echo [Test 4/5] Checking MongoDB installation directory...
if exist "C:\Program Files\MongoDB" (
    echo [32m✓ PASS: MongoDB directory found at C:\Program Files\MongoDB[0m
    dir "C:\Program Files\MongoDB" /B
) else (
    echo [93m⚠ MongoDB directory not found at default location[0m
)

echo.
echo [Test 5/5] Testing MongoDB connection...
echo Attempting to connect to MongoDB on localhost:27017...

:: Create a temporary test script
echo db.runCommand({ ping: 1 }) > test_mongo.js

:: Try to connect
mongosh --quiet --eval "db.runCommand({ ping: 1 })" 2>nul
if %errorLevel% equ 0 (
    echo [32m✓ PASS: Successfully connected to MongoDB![0m
) else (
    mongo --quiet --eval "db.runCommand({ ping: 1 })" 2>nul
    if %errorLevel% equ 0 (
        echo [32m✓ PASS: Successfully connected to MongoDB![0m
    ) else (
        echo [91m✗ FAIL: Cannot connect to MongoDB[0m
        echo MongoDB might not be running
    )
)

del test_mongo.js 2>nul

echo.
echo ========================================
echo   SUMMARY
echo ========================================
echo.

where mongod >nul 2>&1
if %errorLevel% equ 0 (
    sc query MongoDB | findstr "RUNNING" >nul 2>&1
    if %errorLevel% equ 0 (
        echo [32m✓✓✓ MongoDB is CORRECTLY INSTALLED and RUNNING![0m
        echo.
        echo You can now run your Exam Guardrail project:
        echo   1. Go to: C:\Users\Shree\Desktop\exam_guard
        echo   2. Double-click: RESTART_ALL.bat
        echo   3. Wait 60 seconds
        echo   4. Start using the app!
    ) else (
        echo [93m⚠ MongoDB is installed but NOT RUNNING[0m
        echo.
        echo To start MongoDB:
        echo   Option 1: Run this script as Administrator and choose Y to start
        echo   Option 2: Open services.msc and start MongoDB service
        echo   Option 3: Restart your computer
    )
) else (
    echo [91m✗ MongoDB is NOT properly installed[0m
    echo.
    echo Please install MongoDB:
    echo   1. Download from: https://www.mongodb.com/try/download/community
    echo   2. Run the installer
    echo   3. Make sure "Install MongoDB as a Service" is checked
    echo   4. Restart your computer
)

echo.
echo ========================================
pause
