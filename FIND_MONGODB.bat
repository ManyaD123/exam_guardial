@echo off
title Find MongoDB Installation
color 0A

echo ========================================
echo   SEARCHING FOR MONGODB
echo ========================================
echo.
echo This may take 1-2 minutes...
echo.

echo Searching in common locations...
echo.

:: Check Program Files
if exist "C:\Program Files\MongoDB" (
    echo [32mFound: C:\Program Files\MongoDB[0m
    dir "C:\Program Files\MongoDB" /S /B | findstr "mongod.exe"
    echo.
)

:: Check Program Files (x86)
if exist "C:\Program Files (x86)\MongoDB" (
    echo [32mFound: C:\Program Files (x86)\MongoDB[0m
    dir "C:\Program Files (x86)\MongoDB" /S /B | findstr "mongod.exe"
    echo.
)

:: Check User AppData
if exist "%USERPROFILE%\AppData\Local\MongoDB" (
    echo [32mFound: %USERPROFILE%\AppData\Local\MongoDB[0m
    dir "%USERPROFILE%\AppData\Local\MongoDB" /S /B | findstr "mongod.exe"
    echo.
)

:: Check C:\ root
if exist "C:\MongoDB" (
    echo [32mFound: C:\MongoDB[0m
    dir "C:\MongoDB" /S /B | findstr "mongod.exe"
    echo.
)

echo.
echo Searching entire C:\ drive for mongod.exe...
echo (This takes 2-3 minutes - please wait)
echo.

dir C:\mongod.exe /S /B 2>nul

echo.
echo ========================================
echo   SEARCH COMPLETE
echo ========================================
echo.
echo If you see a path above ending with "mongod.exe",
echo that's where MongoDB is installed!
echo.
echo Copy that path and tell me, or:
echo.
echo If NO paths were found, MongoDB might not be
echo installed correctly. You may need to reinstall.
echo.
pause
