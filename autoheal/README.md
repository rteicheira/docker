# Autoheal README

## What is Autoheal?

[Autoheal](https://github.com/willfarrell/docker-autoheal) watches the health status of my Docker containers and restarts any that become unhealthy. Docker on its own will report that a container is unhealthy, but it won't do anything about it. Autoheal fills that gap so a stuck container recovers without me having to step in.

I run a single Autoheal instance in its own stack, and it monitors all my containers on that Docker host.

## Project source links

- [README](https://github.com/willfarrell/docker-autoheal/blob/main/README.md)
- [Docker Container](https://hub.docker.com/r/willfarrell/autoheal/)
- [GitHub Project](https://github.com/willfarrell/docker-autoheal)
- [My Docker Compose](docker-compose.yaml)

## My environment variables overview

A review of the environment variables I am using in my environment. This is not an exhaustive list of all the container environment variables. Visit the [Autoheal README](https://github.com/willfarrell/docker-autoheal/blob/main/README.md) for a full list.

### Autoheal Specific

| Variable | Default Value | Comments |
| -- | -- | -- |
| `AUTOHEAL_CONTAINER_LABEL` | `autoheal` | The label Autoheal looks for to decide which containers to monitor. Any container with this label set to `true` is watched. Set it to `all` to monitor every container instead. |
| `WEBHOOK_URL` | unset | Optional. A webhook URL that Autoheal posts a message to every time it restarts a container. |

## Adding a container to Autoheal

Autoheal only restarts a container if it has **both** of the following in its compose file:

1. The label (matching `AUTOHEAL_CONTAINER_LABEL`) set to `true`.
2. A `healthcheck`. Without one, Docker never marks the container as unhealthy, so Autoheal has nothing to act on.

```yaml
services:
  myapp:
    labels:
      autoheal: true
    healthcheck:
      test: ["CMD-SHELL", "curl -fsS http://localhost:8080 || exit 1"]
      interval: 2m
      timeout: 10s
      retries: 3
      start_period: 60s
```

Containers I currently monitor with Autoheal:

- [Download Management](../downloadMgmt/) - Transmission, HomeTube, Gluetun and Gluetun WebUI
- [WireGuard Easy (wg-easy)](../wg-easy/)
- [Wiki.js](../wikijs/)

> [!TIP]
> Give slow-starting containers a long enough `start_period`. Otherwise they can be marked unhealthy and restarted before they have finished starting up.

## Network

Autoheal isn't a web app and doesn't need to sit behind NPM, so it isn't on *ProxNET* and has no ports. It talks to Docker directly through the Docker socket (`/var/run/docker.sock`), which is how it checks container health and restarts containers.

> [!WARNING]
> Mounting the Docker socket gives the container full control over Docker on the host. Only mount it into containers you trust.

## Disclaimer

> [!WARNING]
> *No warranty or support provided. Use at your own risk.*
> If you have issues, please visit the [developer's GitHub](https://github.com/willfarrell/docker-autoheal/issues).
