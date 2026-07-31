#!/bin/bash
# Open Bharat Tripathi executive portfolio locally
cd "$(dirname "$0")"
PORT=8765
URL="http://127.0.0.1:${PORT}/index.html"

if lsof -ti :$PORT >/dev/null 2>&1; then
  kill "$(lsof -ti :$PORT)" 2>/dev/null || true
  sleep 0.5
fi

python3 -m http.server "$PORT" --bind 127.0.0.1 >/dev/null 2>&1 &
SERVER_PID=$!
sleep 1

if ! curl -sf "$URL" >/dev/null 2>&1; then
  echo "Server failed to start. Opening file directly instead..."
  kill "$SERVER_PID" 2>/dev/null || true
  open "$(dirname "$0")/index.html"
  exit 0
fi

echo "Portfolio running at: $URL"
echo "Press Ctrl+C in this terminal to stop the server when done."
open "$URL"
wait $SERVER_PID
