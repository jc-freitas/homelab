# Media stack on the Linux storage workstation

Radarr, Sonarr, Prowlarr, Bazarr and Jellyseerr share the `media-stack_default`
Docker network. Jellyfin joins that network from its own Compose project.

Copy `.env.example` to `.env`, set the local paths and bind address, and run
`docker compose config --quiet` followed by `docker compose up -d` here before
starting Jellyfin. Use a trusted LAN IP if accessing these services remotely.

The native qBittorrent client's Web UI is reachable by Radarr and Sonarr through
`host.docker.internal:8082`. Allow access from the Docker bridge and keep the Web
UI authenticated. Radarr and Sonarr mount the entire media tree as `/data` so
downloads and libraries can share a filesystem. If the download client reports
host paths, map its media root to `/data` in Radarr and Sonarr.
