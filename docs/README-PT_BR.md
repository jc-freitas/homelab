# 🏠 Homelab

[🇺🇸 English](../README.md)

Infraestrutura, serviços e automações da minha rede doméstica auto-hospedada. O projeto prioriza controle local, privacidade e facilidade de manutenção.

![Diagrama lógico da rede](../diagram.png)

[Editar o diagrama no diagrams.net](../diagram.drawio)

## Arquitetura

A rede é segmentada em VLANs para separar acesso administrativo, infraestrutura, aplicações, dispositivos pessoais e IoT.

| VLAN | Rede | Finalidade |
| --- | --- | --- |
| 1 | Gerenciamento | Acesso administrativo |
| 10 | Infraestrutura | Infraestrutura de rede |
| 20 | Serviços | Aplicações |
| 30 | Confiável | Dispositivos pessoais |
| 40 | IoT | Dispositivos conectados |

O OpenWrt fornece roteamento e firewall. O AdGuard Home faz a filtragem de DNS, e o WireGuard encaminha a rede confiável pela VPN. Um servidor Debian executa os contêineres de aplicações. Uma estação Linux fornece armazenamento ZFS por SMB e executa tarefas que usam GPU.

## Serviços

| Host | Serviços |
| --- | --- |
| Servidor Debian | Gitea, Home Assistant, Homebox, Homepage, Immich, Evolution API, n8n, Nextcloud, Paperless-ngx, Prometheus, Grafana, Redis, RSSHub, SearXNG |
| Roteador OpenWrt | Caddy, Cloudflare Tunnel, Gatus, Vaultwarden |
| Estação Linux | Jellyfin, Frigate, aprendizado de máquina do Immich, ZFS e SMB |

O diagrama mostra a distribuição dos serviços. A disponibilidade depende de cada host e de sua configuração. Os serviços do roteador ficam separados do servidor para que possam continuar funcionando durante a manutenção dele.

## Deploy

O workflow do servidor seleciona apenas serviços aprovados para esse host. Os serviços da estação e do roteador são gerenciados separadamente. Os arquivos de exemplo precisam ser adaptados localmente antes do deploy. Mantenha credenciais e configurações específicas de cada host fora do repositório.

## Licença

Este projeto está sob a licença MIT. Você pode usá-lo como base para seu próprio homelab.
