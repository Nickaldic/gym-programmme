#!/bin/sh
set -eu

ROOT_DIR="$(CDPATH= cd -- "$(dirname "$0")/.." && pwd)"
APP_DIR="$ROOT_DIR/code/springboot2y6s2"
LOG_FILE="${BACKEND_LOG_FILE:-$ROOT_DIR/.ci-backend.log}"
PID_FILE="${BACKEND_PID_FILE:-$ROOT_DIR/.ci-backend.pid}"

if ! command -v java >/dev/null 2>&1 && [ -f "$HOME/.zshrc" ]; then
  # Reuse the local Java setup when the script is launched outside an interactive shell.
  . "$HOME/.zshrc"
fi

cd "$APP_DIR"
if command -v zsh >/dev/null 2>&1; then
  nohup zsh -lc "cd \"$APP_DIR\" && ./mvnw spring-boot:run" >"$LOG_FILE" 2>&1 &
else
  nohup ./mvnw spring-boot:run >"$LOG_FILE" 2>&1 &
fi
echo $! > "$PID_FILE"
echo "Backend started with PID $(cat "$PID_FILE")"
