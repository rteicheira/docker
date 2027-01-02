# Tools README

This is a collection of several small tools combined into one stack, so I can run them all from a single compose file. Each tool also has its own stand-alone compose file and README:

- [ConvertX](../convertx/) - file format converter.
- [Datetime.app](../datetime/) - time viewing and time zone conversion.
- [IT-Tools](../ittools/) - handy tools for developers and sysadmins.
- [OmniTools](../omnitools/) - everyday tools for images, video, PDFs and text.
- [Slash](../slash/) - bookmarks and short links.

## Project source links

- [My Docker Compose](docker-compose.yaml)

| Project | Website | Container | GitHub Project |
| -- | -- | -- | -- |
| ConvertX | - | [Container](https://ghcr.io/c4illin/convertx) | [GitHub Project](https://github.com/C4illin/ConvertX) |
| Datetime.app | [Website](https://datetime.app/) | [Container](https://ghcr.io/airyland/datetime.app) | [GitHub Project](https://github.com/airyland/datetime.app) |
| IT-Tools | [Website](https://it-tools.tech/) | [Container](https://hub.docker.com/r/corentinth/it-tools) | [GitHub Project](https://github.com/CorentinTh/it-tools) |
| OmniTools | [Website](https://omnitools.app/) | [Container](https://hub.docker.com/r/iib0011/omni-tools) | [GitHub Project](https://github.com/iib0011/omni-tools) |
| Slash | - | [Container](https://hub.docker.com/r/yourselfhosted/slash) | [GitHub Project](https://github.com/yourselfhosted/slash) |

## My environment variables overview

A review of the environment variables I am using in my environment. This is not an exhaustive list of all the container environment variables. Visit the respective project pages for a full list. Only ConvertX and Slash use environment variables in this stack.

### Global

| Variable | Default Value | Comments |
| -- | -- | -- |
| `TZ` | unset | Used to define the container's local time. Used by Slash. [List of TZ database time zones](https://en.wikipedia.org/wiki/List_of_tz_database_time_zones). |
| `LOCALPATH` | n/a | This is a defined value I use in my Docker environment to define where to store Docker Volumes. Not part of the project. |

### ConvertX

| Variable | Default Value | Comments |
| -- | -- | -- |
| `JWT_SECRET` | When unset it will use the value from `randomUUID()` | A long and secret string used to sign the JSON Web Token. |
| `HTTP_ALLOWED` | `false` | This determines if you are able to login and convert files through HTTP. Set to `true` to use with HTTP. |

### Slash

No Slash specific environment variables are required. All configuration is handled in-app. See the [Slash README](../slash/) for details.

## Network

*ProxNET* is my main Docker network with access to each container managed through [Nginx Proxy Manager (NPM)](https://github.com/rteicheira/docker/blob/main/nginx-proxy-manager/). This is why I have no ports defined in any of my compose files. Refer to the originals for each container's default port.

## Disclaimer

> [!WARNING]
> *No warranty or support provided. Use at your own risk.*
> If you have issues, please visit the developer's GitHub for the tool in question: [ConvertX](https://github.com/C4illin/ConvertX/issues), [Datetime.app](https://github.com/airyland/datetime.app/issues), [IT-Tools](https://github.com/CorentinTh/it-tools/issues), [OmniTools](https://github.com/iib0011/omni-tools/issues) or [Slash](https://github.com/yourselfhosted/slash/issues).
