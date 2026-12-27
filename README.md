# 🏠 Homelab

[🇧🇷 Português (BR)](./docs/README-PT_BR.md)

Infrastructure, services, and automation for my self-hosted home network. The project focuses on local control, privacy, and maintainable deployments.

![Logical network diagram](./diagram.png)

[Edit the network diagram in diagrams.net](./diagram.drawio)

## Architecture

The network is segmented into VLANs to separate administrative access, infrastructure, applications, personal devices, and IoT.

| VLAN | Network | Purpose |
| --- | --- | --- |
| 1 | Management | Administrative access |
| 10 | Infrastructure | Network infrastructure |
| 20 | Services | Applications |
| 30 | Trusted | Personal devices |
| 40 | IoT | Connected devices |

OpenWrt provides routing and firewall rules. AdGuard Home handles DNS filtering, and WireGuard routes the Trusted network through a VPN. A Debian server runs application containers. A Linux workstation provides ZFS storage over SMB and hosts GPU-dependent workloads.

## Services

| Host | Services |
| --- | --- |
| Debian server | Gitea, Home Assistant, Homebox, Homepage, Immich, Evolution API, n8n, Nextcloud, Paperless-ngx, Prometheus, Grafana, Redis, RSSHub, SearXNG |
| OpenWrt router | Caddy, Cloudflare Tunnel, Gatus, Vaultwarden |
| Linux workstation | Jellyfin, Frigate, Immich machine learning, ZFS and SMB |

The diagram describes service placement. Individual service availability depends on the host and its configuration. Router services are kept separate from the server so they can continue operating during server maintenance.

## Deployment

The server deployment workflow selects only approved server services. Workstation and router workloads are managed separately. Example configuration files must be adapted locally before deployment. Keep credentials and host-specific configuration outside the repository.

## License

This project is licensed under the MIT License. You can use it as a foundation for your own homelab.
