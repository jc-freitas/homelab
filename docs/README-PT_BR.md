# 🏠 Homelab

Seja bem-vindo ao projeto do meu homelab!
Aqui é onde organizo toda a infraestrutura, serviços e automações que rodam localmente com foco em **controle, privacidade e independência**.

> 💡 A ideia é simples: **parar de depender das Big Techs e rodar tudo em casa.**

---

## 🧭 Arquitetura

![Network Diagram](../diagram.png)

Minha rede é segmentada em VLANs para isolamento e segurança:

| Rede           | Subnet       | Função                      |
| -------------- | ------------ | --------------------------- |
| Management     | 10.0.1.0/24  | Acesso administrativo       |
| Infrastructure | 10.0.10.0/24 | DNS, proxy, storage         |
| Services       | 10.0.20.0/24 | Aplicações                  |
| Trusted        | 10.0.30.0/24 | Dispositivos pessoais       |
| IoT            | 10.0.40.0/24 | Dispositivos IOT            |

---

## 🧱 Stack Principal

### 🖥️ Host

* **Servidor Debian** - Docker para as aplicações principais e o monitoramento
* **Estação Linux** - Docker para mídia e câmeras, com armazenamento local ZFS compartilhado por SMB

### 🌐 Rede

* **OpenWrt** - roteador + firewall
* **AdGuard Home** - DNS + bloqueio de anúncios
* **WireGuard** - roteia todo o tráfego da VLAN Trusted para uma VPN

---

## 🐳 Serviços

O servidor Debian hospeda as aplicações principais, a estação Linux roda
os serviços de mídia, e o roteador OpenWrt cuida dos serviços de borda.

Nos exemplos de Caddy e Homepage, resolva `media-host.home.arpa` para a estação ou use o hostname local de mídia.

### Servidor — `10.0.10.3`

| Serviço | Função |
| --- | --- |
| `evolution-api` | API Código Aberto para o WhatsApp |
| `gitea` | Git auto-hospedado |
| `homeassistant` | Automação residencial |
| `homebox` | Controle de inventário |
| `homepage` | Dashboard |
| `immich` | Fotos (substituto do Google Photos) |
| `monitoring` | Prometheus + Grafana |
| `n8n` | Automação |
| `nextcloud` | Cloud pessoal |
| `paperless-ngx` | Digitalização e OCR de documentos |
| `redis-shared` | Instância Redis compartilhada |
| `rsshub` | Gerador de feeds RSS |
| `searxng` | Metabuscador |

### Roteador — `10.0.10.1` (OpenWrt)

| Serviço | Função |
| --- | --- |
| `caddy` | Proxy reverso — `docker-compose.router.yml` |
| `cloudflared` | Tunnel para acesso externo — `docker-compose.router.yml` |
| `gatus` | Monitoramento de disponibilidade — `docker-compose.router.yml` |
| `vaultwarden` | Gerenciador de senhas |

Ficam no roteador para que o acesso externo e o cofre sobrevivam a um reboot
do servidor.

### Estação de trabalho Linux

| Serviço | Função |
| --- | --- |
| [Jellyfin](../services/jellyfin/) | Servidor de mídia com AMD VA-API |
| [Stack de mídia](../services/media-stack/) | Radarr, Sonarr, Prowlarr, Bazarr e Jellyseerr com qBittorrent nativo |
| [Frigate](../services/frigate-remote/) | NVR da câmera, fora do servidor |
| [Immich ML](../services/immich-ml-remote/) | Worker opcional do Immich com AMD ROCm |

O GitHub Actions faz o deploy dos serviços do servidor Debian. Os serviços da
estação são gerenciados localmente. O [Pocket ID](../services/pocket-id/) é uma
opção de instalação manual no roteador.

---

## 🚀 Objetivos

* [x] Infraestrutura local completa
* [x] Substituir serviços cloud
* [x] Automação de deploy
* [ ] Melhorar observabilidade (Prometheus/Grafana)

---

> "Se você não está pagando pelo produto, você é o produto."

---

## 📜 Licença

Este projeto está licenciado sob a Licença MIT.
Sinta-se à vontade para utilizar este repositório como base para o seu próprio homelab.
