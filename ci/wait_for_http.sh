#!/bin/sh
set -eu

URL="${1:?missing url}"
TIMEOUT_SECONDS="${2:-180}"
START_TIME="$(date +%s)"

while true; do
  if curl -fsS "$URL" >/dev/null 2>&1; then
    echo "Service is ready: $URL"
    exit 0
  fi

  NOW="$(date +%s)"
  ELAPSED=$((NOW - START_TIME))
  if [ "$ELAPSED" -ge "$TIMEOUT_SECONDS" ]; then
    echo "Timed out waiting for $URL" >&2
    exit 1
  fi

  sleep 3
done
