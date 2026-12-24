# Wiki.js README

## What is Wiki.js?

[Wiki.js](https://github.com/requarks/wiki) is a modern, lightweight, and powerful wiki app built on Node.js. I use it as a self-hosted knowledge base for documenting my home lab and personal projects.

This folder has two compose files:

| Compose file | Wiki.js version | Database | Containers |
| -- | -- | -- | -- |
| [docker-compose.yaml](docker-compose.yaml) | 2.x | PostgreSQL 15 | `wikijs-wiki`, `wikijs-db` |
| [docker-compose-v3.yaml](docker-compose-v3.yaml) | 3.x | PostgreSQL 18 | `wikijs3-wiki`, `wikijs3-db` |

> [!NOTE]
> The two stacks use separate data folders (`${LOCALPATH}/wiki/` and `${LOCALPATH}/wiki3/`), so they can run side by side.

## Project source links

| Project | Website | Container | GitHub Project |
| -- | -- | -- | -- |
| Wiki.js | [Website](https://js.wiki/) | [Container](https://github.com/requarks/wiki/pkgs/container/wiki) | [GitHub Project](https://github.com/requarks/wiki) |
| PostgreSQL | - | [Container](https://hub.docker.com/_/postgres) | [GitHub Project](https://github.com/postgres/postgres) |

## My environment variables overview

Both compose files use the same variables.

### Global

| Variable | Default Value | Comments |
| -- | -- | -- |
| `LOCALPATH` | n/a | This is a defined value I use in my Docker environment to define where to store Docker Volumes. Not part of the project. |

### Database

| Variable | Default Value | Comments |
| -- | -- | -- |
| `DB_NAME` | unset | The Postgres database name, shared between the database and wiki containers. |
| `DB_USER` | unset | The Postgres database user. |
| `DB_PASS` | unset | The Postgres database password. |

> [!IMPORTANT]
> PostgreSQL 18 and newer (used by the v3 compose file) expects its volume mounted at `/var/lib/postgresql`, not `/var/lib/postgresql/data` as in older versions. Data is stored in a version-specific folder beneath it (e.g. `18/docker`). Don't point a PostgreSQL 18 container at a data folder created by an older version. It won't start; upgrade the data with `pg_dumpall` and a restore, or `pg_upgrade`, first.

## Autoheal

The containers are labelled so my stand-alone [Autoheal](../autoheal/) stack restarts them if they become unhealthy. In the v3 compose file, the database container has Autoheal turned off (`autoheal: false`).

## Network

The database container only needs to talk to the wiki container, so it sits on its own dedicated `wikijs` network. The wiki container also joins *ProxNET* so it can be reached through [Nginx Proxy Manager (NPM)](https://github.com/rteicheira/docker/blob/main/nginx-proxy-manager/). This is why I have no ports defined in any of my compose files. Refer to the original project for its default port.

## Page scripts

Two HTML snippets I use inside Wiki.js 2.x. The usage instructions and original source are in a comment at the top of each file.

- [subpage-list.htm](subpage-list.htm) — lists a page's child pages. Added globally through **Administration → Theme → Head HTML Injection**, or per page under **Page Settings → Scripts**.
- [tag-list.htm](tag-list.htm) — builds a page that lists pages by tag.

## Disclaimer

> [!WARNING]
> *No warranty or support provided. Use at your own risk.*
> If you have issues, please visit the [developer's GitHub](https://github.com/requarks/wiki/discussions).
