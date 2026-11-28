#!/usr/bin/env bash
set -euo pipefail
PORT="${WEBUI_PORT:-8080}"
CODE="$(curl -s -o /dev/null -w '%{http_code}' --max-time 5 "http://127.0.0.1:${PORT}/" || true)"
case "${CODE}" in
  200|302|401|403) exit 0 ;;
  *) exit 1 ;;
esac
