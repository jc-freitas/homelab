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

[Edit the network diagram in diagrams.net](./diagram.drawio)

My network is segmented into VLANs for isolation and security:

| Network | Subnet | Function |
| --- | --- | --- |
| Management | 10.0.1.0/24 | Administrative access |
| Infrastructure | 10.0.10.0/24 | DNS, proxy, storage |
| Services | 10.0.20.0/24 | Applications |
| Trusted | 10.0.30.0/24 | Personal devices |
| IoT | 10.0.40.0/24 | IoT devices |

---

## 🧱 Core Stack

### 🖥️ Hosts

* **Debian** - bare metal, Docker straight on the host, no hypervisor
* **CachyOS** - Linux workstation for GPU workloads and local services
* **ZFS over SMB** - central storage on the workstation, shared with the server

### 🌐 Network

* **OpenWrt** - Router + Firewall
* **AdGuard Home** - DNS + Ad blocking
* **WireGuard** - Routes traffic from the Trusted VLAN to a VPN

---

## 🐳 Services

Services are split across the server, router, and workstation. Docker Compose manages the containerized services on each host.

Caddy, Gatus, Homepage and Prometheus include `.example` configurations to adapt before deployment.

### 🖥️ Server (Debian)

| Service | Purpose |
| --- | --- |
| `9router` | AI model API routing and provider management |
| `headroom` | Prompt compression proxy in the 9router Compose project |
| `evolution-api` | Open source WhatsApp API |
| `gitea` | Self-hosted Git |
| `homeassistant` | Home automation |
| `node-red` | Visual automation flows |
| `mosquitto` | MQTT broker |
| `matter-hub` | Matter integration |
| [MiboMQTT](https://github.com/jc-freitas/MiboMQTT) | Connects Intelbras MLS 4100 lighting to Home Assistant through the vendor cloud and local MQTT. Supports power, brightness and color controls. |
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

The MiboMQTT service builds from its public repository. Account credentials and local MQTT configuration stay outside this repository.

### 🌐 Router (OpenWrt)

| Service | Purpose |
| --- | --- |
| `caddy` | Reverse proxy (`docker-compose.router.yml`) |
| `cloudflared` | Tunnel for external access (`docker-compose.router.yml`) |
| `gatus` | Uptime monitoring (`docker-compose.router.yml`) |
| `vaultwarden` | Password manager |
| [openwrt-rgb-mqtt](https://github.com/jc-freitas/openwrt-rgb-mqtt) | Native OpenWrt RGB LED control through Home Assistant |

Router services are kept separate so external access and the vault can survive a server reboot.

### 🖥️ Workstation (CachyOS)

| Service | Purpose |
| --- | --- |
| `jellyfin` | Media server |
| `frigate-remote` | NVR for the camera, kept off the server |
| `immich-ml-remote` | Immich machine learning, offloaded from the server |
| ZFS + SMB | Storage shared with the server |

### 🚀 Deployment

The server workflow deploys only approved server services. Workstation and router services are managed separately. Adapt example configurations locally and keep credentials outside the repository.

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
