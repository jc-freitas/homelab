#!/bin/sh
# Reload config-only changes in already-ready containers.
set -u

for c in prometheus alertmanager; do
  case "$c" in
    prometheus) port=9090 ;;
    alertmanager) port=9093 ;;
  esac
  # Wait for the process to install its SIGHUP handler.
  if ! docker exec "$c" wget -q -T 5 -O /dev/null \
      "http://127.0.0.1:$port/-/ready" >/dev/null 2>&1; then
    echo "skip reload of $c: not ready; startup reads the current config"
    continue
  fi
  if docker kill -s HUP "$c" >/dev/null 2>&1; then
    echo "reloaded $c"
  else
    echo "skip reload of $c: signal could not be sent"
  fi
done
exit 0
