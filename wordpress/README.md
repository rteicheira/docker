# WordPress README

## What is WordPress?

[WordPress](https://wordpress.org/) is an open-source content management system for building websites and blogs. This stack runs the official WordPress Docker image with a MySQL database, so I can self-host a site.

## Project source links

- [My Docker Compose](docker-compose.yaml)

| Project | Website | Container | GitHub Project |
| -- | -- | -- | -- |
| WordPress | [Website](https://wordpress.org/) | [Container](https://hub.docker.com/_/wordpress) | [GitHub Project](https://github.com/docker-library/wordpress) |
| MySQL | [Website](https://www.mysql.com/) | [Container](https://hub.docker.com/_/mysql) | [GitHub Project](https://github.com/docker-library/mysql) |

## My environment variables overview

A review of the environment variables I am using in my environment. This is not an exhaustive list of all the container environment variables. Visit the [WordPress Docker image documentation](https://hub.docker.com/_/wordpress) for a full list.

### Global

| Variable | Default Value | Comments |
| -- | -- | -- |
| `LOCALPATH` | n/a | This is a defined value I use in my Docker environment to define where to store Docker Volumes. Not part of the project. |
| `WEBSITE` | n/a | A defined value I use to name the folder under `LOCALPATH` that holds this site's files and database, so I can run more than one site from the same compose file. Not part of the project. |
| `WEB_CONTAINER` | n/a | The name of the WordPress container. Not part of the project. |
| `DB_CONTAINER` | n/a | The name of the MySQL container. Not part of the project. |

### Database

These values are shared between the `wordpress` and `db` containers.

| Variable | Default Value | Comments |
| -- | -- | -- |
| `DB_NAME` | unset | The database name. Passed to WordPress as `WORDPRESS_DB_NAME` and to MySQL as `MYSQL_DATABASE`. |
| `DB_USER` | unset | The database user. Passed as `WORDPRESS_DB_USER` and `MYSQL_USER`. |
| `DB_PASSWORD` | unset | The database user's password. Passed as `WORDPRESS_DB_PASSWORD` and `MYSQL_PASSWORD`. |
| `DB_ROOT_PASSWORD` | unset | The MySQL root password (`MYSQL_ROOT_PASSWORD`). Only used by the `db` container. |

> [!NOTE]
> `WORDPRESS_TABLE_PREFIX` is set to `wp_` and `WORDPRESS_DB_HOST` to `db` directly in the compose file.

### Volumes

| Volume | Comments |
| -- | -- |
| `${LOCALPATH}/${WEBSITE}/wp-content` | Themes, plugins and uploads. |
| `${LOCALPATH}/${WEBSITE}/.htaccess` | The site's Apache `.htaccess` file. Create this file before starting the stack, or Docker will create a folder with that name instead. |
| `${LOCALPATH}/${WEBSITE}/db_data` | The MySQL database files. |

## Network

Unlike most of my other containers, this stack isn't on *ProxNET*. It runs on its own default compose network and has its ports exposed directly.

| Port | Description |
| -- | -- |
| 8095:80 | Web access to the site over HTTP. |
| 8096:443 | HTTPS. The official image only serves HTTP on port 80 by default, so this port does nothing unless HTTPS is configured inside the container. |

## Disclaimer

> [!WARNING]
> *No warranty or support provided. Use at your own risk.*
> If you have issues, please visit the [Docker image's GitHub](https://github.com/docker-library/wordpress/issues).
