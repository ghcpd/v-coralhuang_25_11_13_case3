@echo off
REM Setup script for the landing page project (Windows)

echo.
echo =========================================
echo Landing Page Project Setup (Windows)
echo =========================================
echo.

REM Check if Python is available
python --version >nul 2>&1
if errorlevel 1 (
    echo Error: Python is required but not installed.
    exit /b 1
)

echo Python found: 
python --version

REM Create necessary directories
if not exist logs mkdir logs

echo.
echo Setup complete! Run 'run_test.bat' to test or 'python server.py' to start the server.
echo.
