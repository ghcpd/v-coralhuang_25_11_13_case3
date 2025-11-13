@echo off
REM Start server in background and run pytest
start /B python -m http.server 3000 > html_server.log 2>&1
timeout /t 1 > nul
pytest -q
