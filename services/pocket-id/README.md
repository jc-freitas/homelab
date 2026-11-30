# Pocket ID

Optional OIDC provider for the OpenWrt router. This stack is not deployed.

## Deployment

1. Copy the files to `/opt/docker-usb/pocket-id/` on the router.
2. Copy `.env.example` to `.env` and set `APP_URL` and `ENCRYPTION_KEY`.
3. Configure an HTTPS reverse proxy to `127.0.0.1:1411`.
4. Run `docker compose -f docker-compose.router.yml up -d`.
5. Open `/setup` to create the administrator account and register passkeys.

Choose the permanent HTTPS hostname before registering passkeys. Browsers and
application backends must both reach that issuer URL. Set `TRUST_PROXY` to the
actual proxy source address presented by Docker.

## Backups

Back up `.env` and `data/` together. The encryption key is required to recover
stored secrets. Use the supported export mechanism or stop the container before
taking a filesystem snapshot.

References: [installation](https://pocket-id.org/docs/setup/installation),
[environment variables](https://pocket-id.org/docs/configuration/environment-variables).
