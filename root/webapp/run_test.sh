#!/usr/bin/env bash
set -e
# Start server in the background and capture PID
python3 -m http.server 3000 > html_server.log 2>&1 &
PID=$!
# Wait a little for server to start
sleep 1
pytest -q
# Kill server
kill $PID || true
