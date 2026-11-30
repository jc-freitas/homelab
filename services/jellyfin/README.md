# Jellyfin on the Linux storage workstation

Start the [media stack](../media-stack/) first to create its Docker network.
Copy `.env.example` to `.env`. Use the same media and appdata roots, and set
the AMD GPU device paths and the render and video group IDs.

For first-time setup, create the local media directories and start with
`docker compose up -d`. If a library needs extra system mounts, add them to a
local Compose override. Set its restart policy to `"no"` when a host unit
is responsible for starting it after those mounts are ready. For a migration, back up Jellyfin's databases and restore the
config and library paths before starting the new container.
