#!/usr/bin/env bash
set -e
python3 -m http.server 3000 > html_server.log 2>&1 &
PID=$!
echo "Server started with PID $PID; logs: html_server.log"
wait $PID
