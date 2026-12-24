# IT-Tools README

## What is IT-Tools?

[IT-Tools](https://github.com/CorentinTh/it-tools) is a collection of handy online tools for developers and sysadmins, such as encoders and decoders, hash and UUID generators, converters and network calculators, all in one self-hosted web page.

## Project source links

- [Website](https://it-tools.tech/)
- [Docker Container](https://hub.docker.com/r/corentinth/it-tools)
- [GitHub Project](https://github.com/CorentinTh/it-tools)
- [My Docker Compose](docker-compose.yaml)

## My environment variables overview

No environment variables are required. All configuration is handled in-app.

## Network

ProxNET is my main Docker network with access to each container managed through [Nginx Proxy Manager (NPM)](https://github.com/rteicheira/docker/blob/main/nginx-proxy-manager/). This is why I have no ports defined in any of my compose files. Refer to the originals for each container's default port.

> [!TIP]
> IT-Tools is also included in my combined [Tools](../tools/) stack.

## Disclaimer

> [!WARNING]
> *No warranty or support provided. Use at your own risk.*
> If you have issues, please visit the [developer's GitHub](https://github.com/CorentinTh/it-tools/issues).
