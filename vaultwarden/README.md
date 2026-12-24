# Vaultwarden README

## What is Vaultwarden?

[Vaultwarden](https://github.com/dani-garcia/vaultwarden) is a lightweight, self-hosted password manager server that is compatible with the official Bitwarden apps. It is an unofficial, community-built alternative to the Bitwarden server, written in Rust, and uses far fewer resources. I use it with the regular Bitwarden browser extensions and mobile apps by pointing them to my own server.

## Project source links

- [Website (Wiki)](https://github.com/dani-garcia/vaultwarden/wiki)
- [Docker Container](https://hub.docker.com/r/vaultwarden/server)
- [GitHub Project](https://github.com/dani-garcia/vaultwarden)
- [My Docker Compose](docker-compose.yaml)

## My environment variables overview

A review of the environment variables I am using in my environment. This is not an exhaustive list of all the container environment variables. Visit the [Vaultwarden wiki](https://github.com/dani-garcia/vaultwarden/wiki/Configuration-overview) for a full list.

### Global

| Variable | Default Value | Comments |
| -- | -- | -- |
| `TZ` | unset | Used to define the container's local time. [List of TZ database time zones](https://en.wikipedia.org/wiki/List_of_tz_database_time_zones). |
| `LOCALPATH` | n/a | This is a defined value I use in my Docker environment to define where to store Docker Volumes. Not part of the project. |

### Vaultwarden Specific

| Variable | Default Value | Comments |
| -- | -- | -- |
| `DOMAIN` | unset | The full public URL of the server, including `https://` (e.g. `https://vault.example.com`). Used for links in emails, attachments and some login features. |
| `SIGNUPS_ALLOWED` | `true` | Whether anyone who can reach the site can create an account. I set this to `false` once my accounts are created ([see below](#in-app-setup)). |
| `ADMIN_TOKEN` | unset | The password for the admin page at `/admin`. When unset, the admin page is disabled. Use a hashed token rather than plain text ([see below](#admin-token)). |

## Network

ProxNET is my main Docker network with access to each container managed through [Nginx Proxy Manager (NPM)](https://github.com/rteicheira/docker/blob/main/nginx-proxy-manager/). This is why I have no ports defined in any of my compose files. Refer to the originals for each container's default port. Vaultwarden listens on port `80` inside the container.

> [!IMPORTANT]
> Vaultwarden must be reached over **HTTPS**. The web vault and the Bitwarden apps rely on browser security features that don't work over plain HTTP, so give the NPM proxy host an SSL certificate.

## In-app setup

1. With `SIGNUPS_ALLOWED` set to `true`, start the container and go to your `DOMAIN` URL.
2. Select **Create account** and create your account. Your master password can't be recovered if you forget it, so store it somewhere safe.
3. Set `SIGNUPS_ALLOWED` to `false` and recreate the container with `docker compose up -d`. This stops anyone else creating an account on your server.
4. To add other people later, invite them from the admin page (`/admin`) rather than turning signups back on.
5. In the Bitwarden browser extension or mobile app, choose **Self-hosted** on the login screen and enter your `DOMAIN` URL as the server URL.

### Admin token

Rather than storing `ADMIN_TOKEN` in plain text, generate a hashed token with Vaultwarden's built-in command. It will prompt for the password you want to use:

```bash
docker exec -it vaultwarden /vaultwarden hash
```

Copy the `$argon2id$...` output into your `.env` file, wrapped in single quotes so the `$` characters are not treated as variables:

```bash
ADMIN_TOKEN='$argon2id$v=19$m=65540,t=3,p=4$...'
```

You then log in to `/admin` with the password you entered, not the hash.

> [!TIP]
> Everything Vaultwarden stores (the database, attachments and keys) is in `${LOCALPATH}/vaultwarden/`. Back this folder up regularly.

## Disclaimer

> [!WARNING]
> *No warranty or support provided. Use at your own risk.*
> If you have issues, please visit the [developer's GitHub](https://github.com/dani-garcia/vaultwarden/discussions).
