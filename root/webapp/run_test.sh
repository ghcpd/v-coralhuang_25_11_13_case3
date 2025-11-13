#!/usr/bin/env bash
set -e
# Start a static server in the background and run pytest
LOG=html_server.log
python3 -m http.server 3000 > $LOG 2>&1 &
PID=$!
echo "Server started with PID $PID (log $LOG)"
# give it time
sleep 1
pytest -q tests/test_webapp.py -q
RET=$?
# bring down server
kill $PID || true
exit $RET
