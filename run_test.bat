@echo off
REM Test suite for the landing page (Windows)
REM Validates file structure, HTML content, and server availability

setlocal enabledelayedexpansion
cd /d "%~dp0"

echo.
echo =========================================
echo Landing Page Test Suite
echo =========================================
echo.

REM Test 1: Check if index.html exists
echo [Test 1] Checking if index.html exists...
if exist "index.html" (
    echo ^✓ index.html found
) else (
    echo ^✗ index.html NOT found
    exit /b 1
)

REM Test 2: Check HTML content for required keywords
echo [Test 2] Checking for required sections in HTML...
set "REQUIRED_SECTIONS=Welcome to the Future Why Choose Us Start Your Free Trial footer"

for %%S in (%REQUIRED_SECTIONS%) do (
    findstr /M "%%S" index.html >nul
    if !errorlevel! equ 0 (
        echo ^✓ Found section: %%S
    ) else (
        echo ^✗ Missing section: %%S
        exit /b 1
    )
)

REM Test 3: Check for hero banner
echo [Test 3] Checking for hero banner elements...
findstr /M "class=\"hero\"" index.html >nul
if !errorlevel! equ 0 (
    echo ^✓ Hero banner found
) else (
    echo ^✗ Hero banner incomplete
    exit /b 1
)

REM Test 4: Check for feature cards
echo [Test 4] Checking for feature cards...
findstr /C:"feature-card" index.html >nul
if !errorlevel! equ 0 (
    echo ^✓ Feature cards found
) else (
    echo ^✗ Feature cards not found
    exit /b 1
)

REM Test 5: Check for CTA button
echo [Test 5] Checking for CTA button...
findstr /M "class=\"cta-button\"" index.html >nul
if !errorlevel! equ 0 (
    echo ^✓ CTA button found
) else (
    echo ^✗ CTA button not found
    exit /b 1
)

REM Test 6: Check for CSS styling
echo [Test 6] Checking for CSS styling...
findstr /M "<style>" index.html >nul
if !errorlevel! equ 0 (
    echo ^✓ CSS styling included
) else (
    echo ^✗ CSS styling missing
    exit /b 1
)

REM Test 7: Check for JavaScript
echo [Test 7] Checking for JavaScript...
findstr /M "function handleCTA" index.html >nul
if !errorlevel! equ 0 (
    echo ^✓ JavaScript code included
) else (
    echo ^✗ JavaScript missing
    exit /b 1
)

REM Test 8: Check for responsive design
echo [Test 8] Checking for responsive design...
findstr /M "@media" index.html >nul
if !errorlevel! equ 0 (
    echo ^✓ Responsive design found
) else (
    echo ^✗ Responsive design missing
    exit /b 1
)

REM Test 9: Check for accessibility
echo [Test 9] Checking for accessibility features...
findstr /M "prefers-reduced-motion" index.html >nul
if !errorlevel! equ 0 (
    echo ^✓ Accessibility features found
) else (
    echo ^✗ Accessibility features missing
    exit /b 1
)

REM Test 10: Check for server.py
echo [Test 10] Checking if server.py exists...
if exist "server.py" (
    echo ^✓ server.py found
) else (
    echo ^✗ server.py NOT found
    exit /b 1
)

echo.
echo =========================================
echo All tests passed! ^✓
echo =========================================
echo.
echo To start the server, run: python server.py
echo Then visit: http://localhost:3000
echo.
