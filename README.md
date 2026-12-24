# Russ's Docker compose file collection

Just a collection of Docker Compose files and their associated README files I have used/created as I learn, develop and use the Docker environment.

![Docker environment](assets/docker-env.png "Docker environment")

## Containers

| Directory | Description |
| -- | -- |
| [Autoheal](autoheal/) | Monitors container health checks and automatically restarts unhealthy containers. |
| [ConvertX](convertx/) | File format converter supporting a wide range of document, image, audio, and video formats. |
| [Datetime](datetime/) | Simple self-hosted app that displays the current date and time. |
| [Diun](diun/) | Docker Image Update Notifier — monitors Docker images and sends alerts when updates are available. |
| [Download Management](downloadMgmt/) | A collection of containers used to download stuff through a VPN. Includes Transmission, HomeTube, Gluetun and Gluetun WebUI. |
| [FreshRSS](freshrss/) | Self-hosted RSS feed aggregator and reader. |
| [HomeBox](homebox/) | Home inventory management system for tracking household items. |
| [Homepage](homepage/) | Customizable personal dashboard and start page with widget integrations. |
| [IT - Tools](ittools/) | Collection of handy IT utility tools for developers and sysadmins. |
| [Karakeep](karakeep/) | Self-hosted bookmark and read-it-later manager. |
| [lastGLANCE](lastglance/) | Self-hosted "last done" tracker for logging when you last did recurring tasks. |
| [Mailpit](mailpit/) | Email and SMTP testing tool that catches outgoing mail from other apps and shows it in a web inbox. |
| [nebula-sync](nebula-sync/) | Syncs Pi-hole configurations across multiple instances for consistent configuration, redundancy and ad blocking. |
| [Nginx Proxy Manager (NPM) + Tinyauth](nginx-proxy-manager/) | Reverse proxy with SSL/TLS certificate management (NPM), paired with Tinyauth for authentication. |
| [OmniTools](omnitools/) | Collection of everyday online utility tools, self-hosted. |
| [Paperless-ngx](paperless-ngx/) | Document management system for scanning, indexing, and searching physical documents. |
| [Portainer](portainer/) | Web-based Docker management UI for monitoring and managing containers. |
| [RustDesk](rustdesk/) | Self-hosted remote desktop solution, an open-source alternative to TeamViewer. |
| [Slash](slash/) | Self-hosted bookmark and shortlink manager. |
| [Tools](tools/) | Combined stack running ConvertX, Datetime.app, IT-Tools, and OmniTools together. |
| [Uptime Kuma](uptime-kuma/) | Self-hosted uptime and service monitoring tool with status page support. |
| [Vaultwarden](vaultwarden/) | Lightweight self-hosted Bitwarden-compatible password manager. |
| [WireGuard Easy (wg-easy)](wg-easy/) | WireGuard VPN server with an easy-to-use web UI for managing peers. |
| [Wiki.js](wikijs/) | Self-hosted wiki platform for creating and organizing documentation. |

## Not in use

The containers below are archived - no longer in active use or no longer being supported by the developer.

| Directory | Description |
| -- | -- |
| [Firefly_iii](firefly_iii/) | *I am no longer using this container. **Under active development and support.*** Personal finance manager for tracking income, expenses, and budgets. |
| [Pi-hole](pihole/) | *I am no longer using this container. **Under active development and support.*** Network-wide DNS-based ad and tracker blocker. |
| [Watchtower](watchtower/) | *Project is no longer receiving updates or support. I have switched to [Diun](diun/) with comparable functionality.* Automatically monitors and updates running Docker containers to the latest image. |

## Disclaimer

> [!WARNING]
> *No warranty or support provided. Use at your own risk.*
> If you have issues, please visit the appropriate developer's GitHub.
