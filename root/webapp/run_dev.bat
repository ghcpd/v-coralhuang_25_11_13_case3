@echo off
REM Start Python server on port 3000 and log to html_server.log
start /B python -m http.server 3000 > html_server.log 2>&1

echo Server started; logs: html_server.log
