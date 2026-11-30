# 🏠 Homelab
🇺🇸 English | [🇧🇷 Português (BR)](./docs/README-PT_BR.md)

![Status](https://img.shields.io/badge/status-active-success)
![Self-Hosted](https://img.shields.io/badge/self--hosted-yes-blue)
![Docker](https://img.shields.io/badge/dockerized-yes-2496ED?logo=docker&logoColor=white)
![License](https://img.shields.io/badge/license-MIT-green)

![Debian](https://img.shields.io/badge/Debian-host-A81D33?logo=debian&logoColor=white)
![OpenWrt](https://img.shields.io/badge/OpenWrt-router-00B5E2?logo=openwrt&logoColor=white)
![WireGuard](https://img.shields.io/badge/WireGuard-VPN-88171A?logo=wireguard&logoColor=white)
![Cloudflare](https://img.shields.io/badge/Cloudflare-Tunnel-F38020?logo=cloudflare&logoColor=white)


Welcome to my homelab project!
This is where I organize all the infrastructure, services, and automations that run locally with a focus on **control, privacy, and independence**.

> 💡 The idea is simple: **stop relying on Big Tech and run everything at home.**

---

## 🧭 Architecture

![Network Diagram](./diagram.png)

My network is segmented into VLANs for isolation and security:

| Network        | Subnet       | Function                    |
| -------------- | ------------ | --------------------------- |
| Management     | 10.0.1.0/24  | Administrative access       |
| Infrastructure | 10.0.10.0/24 | DNS, proxy, storage         |
| Services       | 10.0.20.0/24 | Applications                |
| Trusted        | 10.0.30.0/24 | Personal devices            |
| IoT            | 10.0.40.0/24 | IoT devices                 |

---

## 🧱 Core Stack

### 🖥️ Host

* **Debian server** - Docker host for core applications and monitoring
* **Linux workstation** - Docker host for media and cameras, with local ZFS storage shared over SMB

### 🌐 Network

* **OpenWrt** - Router + Firewall
* **AdGuard Home** - DNS + Ad blocking
* **WireGuard** - Routes all traffic from the Trusted VLAN to a VPN

---

## 🐳 Services

Core applications run on the Debian server, media services run on the Linux
workstation, and edge services run on the OpenWrt router.

Caddy, Gatus, Homepage and Prometheus include `.example` configurations to adapt before deployment. In the Caddy and Homepage examples, resolve `media-host.home.arpa` to the workstation or replace it with your own media hostname.

### Server — `10.0.10.3`

| Service | Purpose |
| --- | --- |
| `evolution-api` | Open source WhatsApp API |
| `gitea` | Self-hosted git |
| `homeassistant` | Home automation |
| `homebox` | Inventory tracker |
| `homepage` | Dashboard |
| `immich` | Photos (Google Photos replacement) |
| `monitoring` | Prometheus + Grafana |
| `n8n` | Automation |
| `nextcloud` | Personal cloud |
| `paperless-ngx` | Document scanning and OCR |
| `redis-shared` | Shared Redis instance |
| `rsshub` | RSS feed generator |
| `searxng` | Metasearch engine |

### Router — `10.0.10.1` (OpenWrt)

| Service | Purpose |
| --- | --- |
| `caddy` | Reverse proxy — `docker-compose.router.yml` |
| `cloudflared` | Tunnel for external access — `docker-compose.router.yml` |
| `gatus` | Uptime monitoring — `docker-compose.router.yml` |
| `vaultwarden` | Password manager |
| [router-rgb](services/router-rgb/) | Native OpenWrt RGB LED control through Home Assistant |

Kept on the router so external access and the vault survive a server reboot.

### Linux workstation

| Service | Purpose |
| --- | --- |
| [Jellyfin](services/jellyfin/) | Media server with AMD VA-API |
| [Media stack](services/media-stack/) | Radarr, Sonarr, Prowlarr, Bazarr and Jellyseerr with desktop qBittorrent |
| [Frigate](services/frigate-remote/) | NVR for the camera, kept off the server |
| [Immich ML](services/immich-ml-remote/) | Optional AMD ROCm worker for Immich |

GitHub Actions deploys the Debian server services. Workstation stacks are
managed locally. [Pocket ID](services/pocket-id/) is an optional router stack
with its own setup instructions.

---

## 🚀 Goals

* [x] Complete local infrastructure
* [x] Replace cloud services
* [x] Deployment automation
* [ ] Improve observability (Prometheus/Grafana)

---

> "If you aren't paying for the product, you are the product."

---

## 📜 License

This project is licensed under the MIT License.
Feel free to use this repository as a foundation for your own homelab.
