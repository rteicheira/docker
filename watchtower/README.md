# Watchtower README

> [!CAUTION]
> Archived. This project is no longer maintained by the author.

## What is Watchtower?

With [watchtower](https://containrrr.dev/watchtower/) you can update the running version of your containerized app simply by pushing a new image to the Docker Hub or your own image registry.

Watchtower will pull down your new image, gracefully shut down your existing container and restart it with the same options that were used when it was deployed initially.

## Project source links

- [Website](https://containrrr.dev/watchtower/)
- [Docker Container](https://hub.docker.com/r/containrrr/watchtower/)
- [GitHub Project](https://github.com/containrrr/watchtower)
- [My Docker Compose](docker-compose.yaml)

## Information

This is here for archival purposes only. As of January 2026, Watchtower is no longer maintained by its authors, so I stopped using it. I have switched to [Diun](../diun/), which notifies me when an image update is available instead of updating containers automatically.

## Disclaimer

> [!WARNING]
> *No warranty or support provided. Use at your own risk.*
> If you have issues, please visit the [developer's GitHub](https://github.com/containrrr/watchtower).
