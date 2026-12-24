# Homepage README

## What is Homepage?

[Homepage](https://github.com/gethomepage/homepage) is a highly customizable, self-hosted dashboard and start page. It shows my bookmarks and self-hosted services in one place, with widgets that pull live status and stats from many of those services and from Docker itself.

## Project source links

- [Website](https://gethomepage.dev/)
- [Docker Container](https://ghcr.io/gethomepage/homepage)
- [GitHub Project](https://github.com/gethomepage/homepage)
- [My Docker Compose](docker-compose.yaml)
- [My services.yaml](services.yaml)

## My environment variables overview

A review of the environment variables I am using in my environment. This is not an exhaustive list of all the container environment variables. Visit the [Homepage documentation](https://gethomepage.dev/installation/docker/) for a full list.

### Global

| Variable | Default Value | Comments |
| -- | -- | -- |
| `LOCALPATH` | n/a | This is a defined value I use in my Docker environment to define where to store Docker Volumes. Not part of the project. |

### Homepage Specific

| Variable | Default Value | Comments |
| -- | -- | -- |
| `HOMEPAGE_ALLOWED_HOSTS` | `localhost:3000,127.0.0.1:3000` | The hostname(s) you will access Homepage from (e.g. `home.example.com`). Homepage refuses requests from any host not in this list. |

### Volumes

| Volume | Comments |
| -- | -- |
| `${LOCALPATH}/homepage/` | Homepage's configuration files (`services.yaml`, `settings.yaml`, `widgets.yaml`, etc.). Make sure this directory exists before starting the container. |
| `${LOCALPATH}/homepage/images/` | Custom images, such as my background. |
| `${LOCALPATH}/homepage/images/icons/` | Custom icons. |
| `${LOCALPATH}/shared-icons/selfhost/icons/` | A shared set of self-hosted app icons, available in Homepage under `/icons/sh/`. |
| `/var/run/docker.sock` | Optional. Lets Homepage show container status for services that have a `container:` set. |

## Network

ProxNET is my main Docker network with access to each container managed through [Nginx Proxy Manager (NPM)](https://github.com/rteicheira/docker/blob/main/nginx-proxy-manager/). This is why I have no ports defined in any of my compose files. Refer to the originals for each container's default port.

## Screenshots

With my Homepage settings, this is what it looks like. It features:

- Custom header
- Page tabs
- Column sections
- Row sections
- Google Calendar integration
- Custom background
- Sectioned bookmarks
- Box transparency

I am not the original author of this design idea. My inspiration came from [this reddit post](https://www.reddit.com/r/selfhosted/comments/1gfl70m/my_personal_dashboard_made_with_homepage_config/).

![Homepage screenshot 1](assets/homepage-1.png "Screenshot")

![Homepage screenshot 2](assets/homepage-2.png "Screenshot")

## Disclaimer

> [!WARNING]
> *No warranty or support provided. Use at your own risk.*
> If you have issues, please visit the [developer's GitHub](https://github.com/gethomepage/homepage/discussions).
