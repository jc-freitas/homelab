# 🏠 Homelab

[English](../README.md) · Português (Brasil)

Mantenho este homelab em duas máquinas Linux e um roteador OpenWrt. Aqui rodam
minhas fotos, arquivos, mídia, automação residencial e monitoramento.

## Arquitetura

| Host | Função |
| --- | --- |
| **Servidor Debian** | Roda as aplicações principais, os bancos de dados, o MQTT e o monitoramento em Docker. Monta o armazenamento compartilhado via SMB. |
| **Estação CachyOS** | Hospeda o armazenamento ZFS e compartilha os arquivos via SMB. Roda Jellyfin, a stack de mídia e Frigate com decodificação por hardware AMD. O qBittorrent roda no desktop. |
| **Roteador OpenWrt** | Cuida do roteamento, das VLANs, do firewall e do WireGuard. Hospeda AdGuard Home, Caddy, Cloudflare Tunnel, Gatus e Vaultwarden. |

```mermaid
flowchart LR
    Internet --> Tunnel["Cloudflare Tunnel"]
    Clients["Clientes da rede local"] --> Proxy["Caddy no OpenWrt"]
    Tunnel --> Proxy
    Proxy --> Server["Debian · aplicações e bancos"]
    Proxy --> Workstation["CachyOS · mídia, câmeras e ZFS"]
    Server -->|SMB| Workstation
```

A rede é dividida em VLANs de gerenciamento, infraestrutura, serviços,
dispositivos confiáveis e IoT. O Caddy encaminha requisições aos dois hosts Linux.
Apenas as rotas selecionadas são publicadas pelo Cloudflare Tunnel. Os serviços
do roteador podem continuar rodando com qualquer um dos hosts Linux desligado.
Os serviços do Debian que usam SMB dependem da estação e do armazenamento dela.

## Serviços

| Host | Serviços neste repositório |
| --- | --- |
| **Debian · web e automação** | [Gitea](../services/gitea/), [Home Assistant, Mosquitto, Node-RED e Matter Hub](../services/homeassistant/), [Homebox](../services/homebox/), [Homepage](../services/homepage/), [n8n](../services/n8n/) |
| **Debian · arquivos e bibliotecas** | [Immich](../services/immich/) para fotos, [Nextcloud](../services/nextcloud/) para arquivos e [Paperless-ngx](../services/paperless-ngx/) para documentos digitalizados |
| **Debian · APIs e monitoramento** | [9Router e Headroom](../services/9router/), [Evolution API](../services/evolution-api/), [RSSHub](../services/rsshub/), [SearXNG](../services/searxng/), [Redis compartilhado](../services/redis-shared/), [Prometheus, Grafana e Alertmanager](../services/monitoring/) |
| **CachyOS · mídia e câmeras** | [Jellyfin](../services/jellyfin/), [Radarr, Sonarr, Prowlarr, Bazarr e Jellyseerr](../services/media-stack/), [Frigate](../services/frigate-remote/) |
| **OpenWrt · rede e acesso** | [Caddy](../services/caddy/), [Cloudflare Tunnel](../services/cloudflared/), [Gatus](../services/gatus/), [Vaultwarden](../services/vaultwarden/), [controle do LED RGB via Home Assistant](../services/router-rgb/) |

O [Immich ML](../services/immich-ml-remote/) é um worker opcional na estação,
com AMD ROCm. Use a mesma versão que o servidor Immich. O
[Pocket ID](../services/pocket-id/) é um provedor OIDC opcional no roteador.

Na estação, Radarr, Sonarr e qBittorrent usam a mesma árvore de mídia no ZFS,
o que permite importar por hard link. O Jellyfin usa a rede Docker da stack
de mídia. Suba a [stack de mídia](../services/media-stack/) primeiro e deixe as
montagens externas disponíveis antes de iniciar o
[Jellyfin](../services/jellyfin/).

## Deploy

1. Escolha o serviço para o host certo. Quando houver `.env.example`, copie
   para `.env`, preencha os valores locais e crie os diretórios usados nas
   montagens.
2. Adapte os exemplos de Caddy, Gatus, Homepage e Prometheus. Configure
   `media-host.home.arpa` para resolver para a estação ou substitua o nome
   nos exemplos do Caddy e do Homepage.
3. Na pasta do serviço, valide com `docker compose config --quiet`. Para os
   serviços do roteador, passe o arquivo correspondente com `-f`, como
   `docker-compose.router.yml`.

O [workflow de deploy](../.github/workflows/deploy.yml) roda em um runner Linux
próprio quando os arquivos dos serviços mudam na `main`. Ele sincroniza o
checkout do Debian e sobe os serviços afetados. Também aceita uma lista de
serviços no disparo manual. Os serviços do OpenWrt e da estação são gerenciados
nos próprios hosts.

Este repositório público reúne definições Compose, exemplos e instruções.
O inventário real da rede, as credenciais, as unidades de recuperação e os dados
persistentes são gerenciados à parte.

## Licença

[MIT](../LICENSE)
