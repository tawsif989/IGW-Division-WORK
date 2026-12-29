#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
echo "Open http://127.0.0.1:8000/ in your browser. Press Ctrl+C to stop."
exec python3 -m http.server 8000 --bind 127.0.0.1 --directory dist
