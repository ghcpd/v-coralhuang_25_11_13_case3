@echo off
REM Start server and run tests on Windows
set LOG=html_server.log
start /B python -m http.server 3000 > %LOG% 2>&1
REM sleep 1 is not available in pure batch; use timeout
timeout /t 1 /nobreak >nul
pytest -q tests\test_webapp.py
REM Taskkill to ensure the background server stops
for /f "tokens=2" %%a in ('netstat -ano ^| findstr ":3000" ^| findstr LISTENING') do taskkill /PID %%a /F
