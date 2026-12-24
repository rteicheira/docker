# ConvertX README

## What is ConvertX?

[ConvertX](https://github.com/C4illin/ConvertX) is a self-hosted online file converter. It supports a wide range of document, image, audio and video formats, and lets me convert files in the browser without uploading them to a third-party site.

## Project source links

- [Docker Container](https://ghcr.io/c4illin/convertx)
- [GitHub Project](https://github.com/C4illin/ConvertX)
- [My Docker Compose](docker-compose.yaml)

## My environment variables overview

A review of the environment variables I am using in my environment. This is not an exhaustive list of all the container environment variables. For a full list of all environment variables, refer to the [ConvertX Project README](https://github.com/C4illin/ConvertX/blob/main/README.md).

### Global

| Variable | Default Value | Comments |
| -- | -- | -- |
| `LOCALPATH` | n/a | This is a defined value I use in my Docker environment to define where to store Docker Volumes. Not part of the project. |

### ConvertX Specific

| Variable | Default Value | Comments |
| -- | -- | -- |
| `JWT_SECRET` | When unset it will use the value from `randomUUID()` | A long and secret string used to sign the JSON Web Token. Set your own so logins survive a container restart. |
| `HTTP_ALLOWED` | `false` | This determines if you are able to login and convert files through HTTP. Set to `true` to use with HTTP. |

## Network

ProxNET is my main Docker network with access to each container managed through [Nginx Proxy Manager (NPM)](https://github.com/rteicheira/docker/blob/main/nginx-proxy-manager/). This is why I have no ports defined in any of my compose files. Refer to the originals for each container's default port.

> [!TIP]
> ConvertX is also included in my combined [Tools](../tools/) stack.

## Disclaimer

> [!WARNING]
> *No warranty or support provided. Use at your own risk.*
> If you have issues, please visit the [developer's GitHub](https://github.com/C4illin/ConvertX/issues).
