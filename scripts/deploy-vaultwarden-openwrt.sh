#!/bin/sh
# Install as a root-owned forced command on the router.
set -eu
umask 077
case "${SSH_ORIGINAL_COMMAND:-}" in
  'deploy-vaultwarden '*) version=${SSH_ORIGINAL_COMMAND#deploy-vaultwarden } ;;
  *) exit 2 ;;
esac
printf '%s\n' "$version" | grep -Eq '^[0-9]+\.[0-9]+\.[0-9]+$'
case "$version" in *[!0-9.]*) exit 2 ;; esac

cd /opt/docker-usb/vaultwarden
lock=/tmp/vaultwarden-deploy.lock
mkdir "$lock"
restart_old=no
cleanup() {
  if [ "$restart_old" = yes ]; then docker compose start vaultwarden >&2 || true; fi
  rmdir "$lock"
}
trap cleanup EXIT
trap 'exit 1' HUP INT TERM

mkdir -p /opt/docker-usb/vaultwarden-backups
backup=$(mktemp -d /opt/docker-usb/vaultwarden-backups/deploy.XXXXXX)
cp docker-compose.yml vw.env "$backup/"
sed "s|^    image: vaultwarden/server:.*$|    image: vaultwarden/server:$version|" docker-compose.yml > docker-compose.yml.pending
test "$(grep -Fc "    image: vaultwarden/server:$version" docker-compose.yml.pending)" -eq 1
docker compose -f docker-compose.yml.pending config --quiet
docker pull "vaultwarden/server:$version"
restart_old=yes
docker compose stop vaultwarden
tar -czf "$backup/data.tar.gz" data
tar -tzf "$backup/data.tar.gz" >/dev/null
test "$(sqlite3 -readonly data/db.sqlite3 'PRAGMA integrity_check')" = ok
printf 'Backup: %s\n' "$backup"

# Once the new image starts, the database may have migrated.
mv docker-compose.yml.pending docker-compose.yml
restart_old=no
docker compose up -d --wait --wait-timeout 180 vaultwarden
