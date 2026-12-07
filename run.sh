#!/usr/bin/env bash
# ============================================================
#  Ubuntu Practice Terminal - Mac/Linux Launcher
#  Run with:  ./run.sh
#  (first time: chmod +x run.sh)
# ============================================================

cd "$(dirname "$0")"

echo ""
echo " Ubuntu Practice Terminal"
echo " ------------------------"

open_browser() {
  URL="$1"
  if command -v xdg-open >/dev/null 2>&1; then xdg-open "$URL" >/dev/null 2>&1 &
  elif command -v open >/dev/null 2>&1; then open "$URL" >/dev/null 2>&1 &
  else echo " Please open $URL manually in your browser."
  fi
}

if command -v python3 >/dev/null 2>&1; then
  echo " Starting local server at http://localhost:8000 ..."
  open_browser "http://localhost:8000/index.html"
  python3 -m http.server 8000
elif command -v python >/dev/null 2>&1; then
  echo " Starting local server at http://localhost:8000 ..."
  open_browser "http://localhost:8000/index.html"
  python -m http.server 8000
else
  echo " Python not found - opening index.html directly instead..."
  open_browser "$(pwd)/index.html"
fi
