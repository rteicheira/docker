# OmniTools README

## What is OmniTools?

[OmniTools](https://github.com/iib0011/omni-tools) is a self-hosted collection of everyday online tools for working with images, video, PDFs, text, lists and more. Everything runs in the browser, so files aren't sent to a third-party service.

## Project source links

- [Website](https://omnitools.app/)
- [Docker Container](https://hub.docker.com/r/iib0011/omni-tools)
- [GitHub Project](https://github.com/iib0011/omni-tools)
- [My Docker Compose](docker-compose.yaml)

## My environment variables overview

No environment variables are required. All configuration is handled in-app.

## Network

ProxNET is my main Docker network with access to each container managed through [Nginx Proxy Manager (NPM)](https://github.com/rteicheira/docker/blob/main/nginx-proxy-manager/). This is why I have no ports defined in any of my compose files. Refer to the originals for each container's default port.

> [!TIP]
> OmniTools is also included in my combined [Tools](../tools/) stack.

## Disclaimer

> [!WARNING]
> *No warranty or support provided. Use at your own risk.*
> If you have issues, please visit the [developer's GitHub](https://github.com/iib0011/omni-tools/issues).
