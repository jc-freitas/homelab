#!/bin/sh
# Optional deploy hook: the workflow runs this after `docker compose up -d` if
# the file exists.
#
# Reload mounted configs because Compose does not recreate containers for file changes.
set -u

for c in prometheus alertmanager; do
  if docker kill -s HUP "$c" >/dev/null 2>&1; then
    echo "reloaded $c"
  else
    echo "$c not running -- it started with the new config"
  fi
done
exit 0
