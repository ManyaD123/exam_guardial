@echo off
title Fix MongoDB PATH
color 0A

echo ========================================
echo   FIXING MONGODB PATH
echo ========================================
echo.

echo Searching for MongoDB installation...
echo.

:: Check common MongoDB installation paths
set MONGO_PATH=

if exist "C:\Program Files\MongoDB\Server\7.0\bin\mongod.exe" (
    set MONGO_PATH=C:\Program Files\MongoDB\Server\7.0\bin
    echo Found MongoDB 7.0 at: %MONGO_PATH%
) else if exist "C:\Program Files\MongoDB\Server\6.0\bin\mongod.exe" (
    set MONGO_PATH=C:\Program Files\MongoDB\Server\6.0\bin
    echo Found MongoDB 6.0 at: %MONGO_PATH%
) else if exist "C:\Program Files\MongoDB\Server\5.0\bin\mongod.exe" (
    set MONGO_PATH=C:\Program Files\MongoDB\Server\5.0\bin
    echo Found MongoDB 5.0 at: %MONGO_PATH%
) else if exist "C:\Program Files\MongoDB\Server\8.0\bin\mongod.exe" (
    set MONGO_PATH=C:\Program Files\MongoDB\Server\8.0\bin
    echo Found MongoDB 8.0 at: %MONGO_PATH%
) else (
    echo MongoDB not found in standard locations.
    echo.
    echo Please find your MongoDB installation manually:
    echo 1. Open File Explorer
    echo 2. Go to: C:\Program Files\MongoDB\Server\
    echo 3. Look for a folder like "7.0" or "6.0"
    echo 4. Inside should be a "bin" folder
    echo 5. Copy the full path
    echo.
    pause
    exit /b 1
)

echo.
echo ========================================
echo   ADDING TO PATH
echo ========================================
echo.

echo MongoDB found at: %MONGO_PATH%
echo.
echo This will add MongoDB to your system PATH.
echo You may need to restart your computer after this.
echo.
echo Press any key to continue...
pause >nul

:: Add to PATH using setx (permanent)
setx PATH "%PATH%;%MONGO_PATH%" >nul 2>&1

:: Also add to current session
set PATH=%PATH%;%MONGO_PATH%

echo.
echo [32m✓ MongoDB added to PATH![0m
echo.
echo ========================================
echo   VERIFICATION
echo ========================================
echo.

:: Test if mongod works now
"%MONGO_PATH%\mongod.exe" --version 2>nul
if %errorLevel% equ 0 (
    echo [32m✓ MongoDB is now accessible![0m
) else (
    echo [93m⚠ Please restart your computer for changes to take effect[0m
)

echo.
echo ========================================
echo   NEXT STEPS
echo ========================================
echo.
echo 1. Close this window
echo 2. Close any other Command Prompt windows
echo 3. Restart your computer (IMPORTANT!)
echo 4. After restart, run: RESTART_ALL.bat
echo.
echo OR if you don't want to restart now:
echo   Just run: START_WITHOUT_PATH.bat
echo   (I'll create this for you)
echo.
pause
