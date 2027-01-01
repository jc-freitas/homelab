# 🏠 Homelab

Seja bem-vindo ao projeto do meu homelab!
Aqui é onde organizo toda a infraestrutura, serviços e automações que rodam localmente com foco em **controle, privacidade e independência**.

> 💡 A ideia é simples: **parar de depender das Big Techs e rodar tudo em casa.**

---

## 🧭 Arquitetura

![Diagrama da rede](../diagram.png)

[Editar o diagrama no diagrams.net](../diagram.drawio)

Minha rede é segmentada em VLANs para isolamento e segurança:

| Rede | Subnet | Função |
| --- | --- | --- |
| Management | 10.0.1.0/24 | Acesso administrativo |
| Infrastructure | 10.0.10.0/24 | DNS, proxy, storage |
| Services | 10.0.20.0/24 | Aplicações |
| Trusted | 10.0.30.0/24 | Dispositivos pessoais |
| IoT | 10.0.40.0/24 | Dispositivos IoT |

---

## 🧱 Stack Principal

### 🖥️ Hosts

* **Debian** - bare metal, Docker direto no host, sem hypervisor
* **CachyOS** - estação Linux para tarefas com GPU e serviços locais
* **ZFS por SMB** - storage central na estação, compartilhado com o servidor

### 🌐 Rede

* **OpenWrt** - roteador + firewall
* **AdGuard Home** - DNS + bloqueio de anúncios
* **WireGuard** - roteia o tráfego da VLAN Trusted para uma VPN

---

## 🐳 Serviços

Os serviços ficam distribuídos entre o servidor, o roteador e a estação de trabalho. Os contêineres são gerenciados com Docker Compose.

Caddy, Gatus, Homepage e Prometheus incluem configurações `.example` para adaptar antes do deploy.

### 🖥️ Servidor (Debian)

| Serviço | Função |
| --- | --- |
| `9router` | Roteamento de APIs de modelos de IA e gerenciamento de provedores |
| `headroom` | Proxy de compressão de prompts no Compose do 9router |
| `evolution-api` | API de código aberto para o WhatsApp |
| `gitea` | Git auto-hospedado |
| `homeassistant` | Automação residencial |
| `node-red` | Fluxos visuais de automação |
| `mosquitto` | Broker MQTT |
| `matter-hub` | Integração Matter |
| [MiboMQTT](https://github.com/jc-freitas/MiboMQTT) | Conecta a iluminação Intelbras MLS 4100 ao Home Assistant pela nuvem do fabricante e pelo MQTT local. Permite controlar liga/desliga, brilho e cor. |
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

O serviço MiboMQTT é construído a partir do repositório público. As credenciais da conta e a configuração local do MQTT ficam fora deste repositório.

### 🌐 Roteador (OpenWrt)

| Serviço | Função |
| --- | --- |
| `caddy` | Proxy reverso (`docker-compose.router.yml`) |
| `cloudflared` | Tunnel para acesso externo (`docker-compose.router.yml`) |
| `gatus` | Monitoramento de disponibilidade (`docker-compose.router.yml`) |
| `vaultwarden` | Gerenciador de senhas |
| [openwrt-rgb-mqtt](https://github.com/jc-freitas/openwrt-rgb-mqtt) | Controle do LED RGB do OpenWrt pelo Home Assistant |

Os serviços do roteador ficam separados para que o acesso externo e o cofre sobrevivam a um reboot do servidor.

### 🖥️ Estação de trabalho (CachyOS)

| Serviço | Função |
| --- | --- |
| `jellyfin` | Servidor de mídia |
| `frigate-remote` | NVR da câmera, fora do servidor |
| `immich-ml-remote` | Machine learning do Immich, executado na estação |
| ZFS + SMB | Storage compartilhado com o servidor |

### 🚀 Deploy

O workflow do servidor publica apenas os serviços aprovados para esse host. Os serviços da estação e do roteador são gerenciados separadamente. Adapte os exemplos localmente e mantenha as credenciais fora do repositório.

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
