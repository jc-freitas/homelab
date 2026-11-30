# 🏠 Homelab

English · [Português (Brasil)](docs/README-PT_BR.md)

I run this homelab on two Linux machines and an OpenWrt router. It keeps
photos, files, media, home automation and monitoring under my control.

## Architecture

| Host | Role |
| --- | --- |
| **Debian server** | Runs the core applications, databases, MQTT and monitoring in Docker. Mounts shared storage over SMB. |
| **CachyOS workstation** | Owns the ZFS storage and exports it over SMB. Runs Jellyfin, the media stack and Frigate with AMD hardware decoding. qBittorrent runs on the desktop. |
| **OpenWrt router** | Handles routing, VLANs, firewall rules and WireGuard. Hosts AdGuard Home, Caddy, Cloudflare Tunnel, Gatus and Vaultwarden. |

```mermaid
flowchart LR
    Internet --> Tunnel["Cloudflare Tunnel"]
    Clients["LAN clients"] --> Proxy["Caddy on OpenWrt"]
    Tunnel --> Proxy
    Proxy --> Server["Debian · apps and databases"]
    Proxy --> Workstation["CachyOS · media, cameras and ZFS"]
    Server -->|SMB| Workstation
```

Management, infrastructure, services, trusted clients and IoT each have their
own VLAN. Caddy routes requests to services on both Linux hosts. Only selected
routes are published through Cloudflare Tunnel. The router's own services can
keep running when either Linux host is offline. Services on Debian that need SMB
depend on the workstation and its storage.

## Services

| Host | Services in this repository |
| --- | --- |
| **Debian · web and automation** | [Gitea](services/gitea/), [Home Assistant, Mosquitto, Node-RED and Matter Hub](services/homeassistant/), [Homebox](services/homebox/), [Homepage](services/homepage/), [n8n](services/n8n/) |
| **Debian · files and media libraries** | [Immich](services/immich/) for photos, [Nextcloud](services/nextcloud/) for files and [Paperless-ngx](services/paperless-ngx/) for scanned documents |
| **Debian · APIs and monitoring** | [9Router and Headroom](services/9router/), [Evolution API](services/evolution-api/), [RSSHub](services/rsshub/), [SearXNG](services/searxng/), [shared Redis](services/redis-shared/), [Prometheus, Grafana and Alertmanager](services/monitoring/) |
| **CachyOS · media and cameras** | [Jellyfin](services/jellyfin/), [Radarr, Sonarr, Prowlarr, Bazarr and Jellyseerr](services/media-stack/), [Frigate](services/frigate-remote/) |
| **OpenWrt · network and access** | [Caddy](services/caddy/), [Cloudflare Tunnel](services/cloudflared/), [Gatus](services/gatus/), [Vaultwarden](services/vaultwarden/), [router RGB control through Home Assistant](services/router-rgb/) |

[Immich ML](services/immich-ml-remote/) is an optional AMD ROCm worker for the
workstation. Match its version to the Immich server. [Pocket ID](services/pocket-id/)
is an optional OIDC provider for the router.

On the workstation, Radarr, Sonarr and desktop qBittorrent use the same ZFS media
tree so imports can use hard links. Jellyfin joins the media stack's Docker
network. Start the [media stack](services/media-stack/) before
[Jellyfin](services/jellyfin/) and make any external library mounts available
before starting the player.

## Deployment

1. Pick the service for the intended host. Copy its `.env.example` to `.env` if
   provided, fill in local values, and create the required bind-mount directories.
2. Adapt the example configurations for Caddy, Gatus, Homepage and Prometheus.
   Set `media-host.home.arpa` to resolve to the workstation or replace it in both
   the Caddy and Homepage examples.
3. From the service directory, run `docker compose config --quiet` to check the
   configuration. Use the appropriate `-f` option for a router file such as
   `docker-compose.router.yml`.

The [deploy workflow](.github/workflows/deploy.yml) runs on a self-hosted Linux
runner when service files change on `main`. The runner updates its Debian checkout
and starts the affected server stacks. It also accepts a service list through
manual dispatch. OpenWrt and workstation services are managed on their own hosts.

This public repository holds reusable Compose definitions, examples and setup
notes. The live network inventory, credentials, host-specific recovery units
and persistent state are managed separately.

## License

[MIT](LICENSE)
