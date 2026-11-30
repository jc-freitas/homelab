# Frigate on the Linux workstation

This stack uses AMD VA-API for decoding and the CPU for object detection.

1. Copy `.env.example` to `.env` and set the workstation's trusted LAN address,
   persistent paths and GPU render device.
2. Create the host directories and copy `config/config.yml` to
   `$FRIGATE_CONFIG_DIR/config.yml` for first-time setup. Set the stream URL for
   your camera. For an existing installation, keep the runtime config and DB.
3. Run `docker compose config --quiet` and `docker compose up -d` from this directory.

The authenticated UI uses HTTPS on port 8971. Port 5000 exposes the internal API
and must stay on the trusted LAN. The example disables MQTT. To use Home
Assistant events, configure the broker and set the password through
`FRIGATE_MQTT_PASSWORD` in the local environment.
