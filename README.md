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
| [lastGLANCE](lastglance/) | Self-hosted "last done" tracker for logging when you last did recurring tasks. Optional GLANCEvault sync server included. |
| [Mailpit](mailpit/) | Email and SMTP testing tool that catches outgoing mail from other apps and shows it in a web inbox. |
| [nebula-sync](nebula-sync/) | Syncs Pi-hole configurations across multiple instances for consistent configuration, redundancy and ad blocking. |
| [Nginx Proxy Manager (NPM) + Tinyauth](nginx-proxy-manager/) | Reverse proxy with SSL/TLS certificate management (NPM), paired with Tinyauth for authentication. |
| [OmniTools](omnitools/) | Collection of everyday online utility tools, self-hosted. |
| [Paperless-ngx](paperless-ngx/) | Document management system for scanning, indexing, and searching physical documents. |
| [Portainer](portainer/) | Web-based Docker management UI for monitoring and managing containers. |
| [RustDesk](rustdesk/) | Self-hosted remote desktop solution, an open-source alternative to TeamViewer. |
| [Slash](slash/) | Self-hosted bookmark and shortlink manager. |
| [Tools](tools/) | Combined stack running ConvertX, Datetime.app, IT-Tools, OmniTools, and Slash together. |
| [Uptime Kuma](uptime-kuma/) | Self-hosted uptime and service monitoring tool with status page support. |
| [Vaultwarden](vaultwarden/) | Lightweight self-hosted Bitwarden-compatible password manager. |
| [WireGuard Easy (wg-easy)](wg-easy/) | WireGuard VPN server with an easy-to-use web UI for managing peers. |
| [Wiki.js](wikijs/) | Self-hosted wiki platform for creating and organizing documentation. Includes compose files for both Wiki.js 2.x and 3.x. |
| [WordPress](wordpress/) | Open-source website and blog platform, with a MySQL database. |

## Backup scripts

I use two scripts to back up my Docker data to my NAS, both run on a schedule by cron.

| Script | What it does | My schedule |
| -- | -- | -- |
| [backupDocker.sh](backupDocker.sh) | Mounts my NAS (NFS) share, snapshots the Docker-managed volumes, compresses each app's folder under `/data/volumes`, moves the backups to the NAS, then unmounts it. | 1am, every third day |
| [backupDockerCleanup.sh](backupDockerCleanup.sh) | Mounts the same NAS share and deletes backups older than 31 days, then unmounts it. Anything inside a folder named `keep` is never deleted. | 4am, every Saturday |

Both scripts write a timestamped log to `/var/log/dockerCronLogs/`.

### Before using the scripts

- **Fill in the placeholders** at the top of `backupDocker.sh`: `<save location>`, `<mount point path>`, and `<server>:<server path>` for your NFS share. Update the mount details and `targetDir` in `backupDockerCleanup.sh` to match.
- **Keep the file prefix in step.** The cleanup script only deletes files starting with `dockGalBack_`. If you change `saveHeaderName` in the backup script, change the prefix in the cleanup script too.
- **Edit the list of folders and volumes** to match the apps you run.
- **Install the tools the scripts rely on:** the NFS client (`nfs-common` on Debian/Ubuntu) and [docker-volume-snapshot](https://github.com/junedkhatri31/docker-volume-snapshot) at `/usr/local/bin/docker-volume-snapshot`.

### Setting them up as cron jobs

1. Copy the scripts to where cron will run them from (I use `/var/scripts`) and make them executable:

    ```bash
    sudo mkdir -p /var/scripts
    sudo cp backupDocker.sh backupDockerCleanup.sh /var/scripts/
    sudo chmod +x /var/scripts/backupDocker.sh /var/scripts/backupDockerCleanup.sh
    ```

2. Open the **root** crontab. The scripts mount and unmount storage, write to `/var/log` and talk to Docker, so running them as root avoids `sudo` password prompts that would stop a cron job:

    ```bash
    sudo crontab -e
    ```

3. Add these lines, then save and exit:

    ```bash
    # Docker backup - 1am, every third day
    0 1 */3 * * /var/scripts/backupDocker.sh
    # Docker backup cleanup - 4am, every Saturday
    0 4 * * 6 /var/scripts/backupDockerCleanup.sh
    ```

    `*/3` in the day field counts from the 1st of each month, so the gap between backups can be shorter at the end of a month (e.g. the 31st, then the 1st).

4. Confirm the jobs were saved:

    ```bash
    sudo crontab -l
    ```

> [!TIP]
> Run each script once by hand (`sudo /var/scripts/backupDocker.sh`) and check the log in `/var/log/dockerCronLogs/` before relying on cron. [crontab.guru](https://crontab.guru/) is handy for checking or changing a schedule.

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
