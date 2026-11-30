# Immich ML on the Linux workstation

The workstation uses an AMD GPU via ROCm. Keep the machine-learning image version
aligned with `services/immich/docker-compose.yml`.

Copy `.env.example` to `.env`. Set a trusted workstation LAN address and the
host's GPU details. Find the `render` and `video` GIDs with
`getent group render video`. Create the cache directory before starting Compose.

From this directory, run `docker compose config --quiet` and
`docker compose up -d`. Verify `http://WORKSTATION_IP:3003/ping` from the Immich
server, then set the remote URL under Administration → Settings → Machine Learning.
Keep port 3003 on the LAN. The photo library and database stay on the server.
