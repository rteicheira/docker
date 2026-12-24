# Mailpit README

## What is Mailpit?

[Mailpit](https://github.com/axllent/mailpit) is a self-hosted email and SMTP testing tool. It acts as a catch-all SMTP server: other containers and apps send their email to it, and instead of delivering anything, Mailpit holds the messages and shows them in a web inbox. I use it to test and view notification emails from my other self-hosted apps without them ever leaving my network.

## Project source links

- [Website](https://mailpit.axllent.org/)
- [Docker Container](https://hub.docker.com/r/axllent/mailpit)
- [GitHub Project](https://github.com/axllent/mailpit)
- [My Docker Compose](docker-compose.yaml)

## My environment variables overview

A review of the environment variables I am using in my environment. This is not an exhaustive list of all the container environment variables. Visit the [Mailpit documentation](https://mailpit.axllent.org/docs/configuration/runtime-options/) for a full list.

### Global

| Variable | Default Value | Comments |
| -- | -- | -- |
| `LOCALPATH` | n/a | This is a defined value I use in my Docker environment to define where to store Docker Volumes. Not part of the project. |

### Mailpit Specific

| Variable | Default Value | Comments |
| -- | -- | -- |
| `MP_MAX_MESSAGES` | `500` | The maximum number of messages to keep. The oldest messages are deleted once this limit is reached. I have this set to `5000`. |
| `MP_DATABASE` | unset | Path to the database file. When unset, messages are stored in a temporary database and lost when the container restarts. I set this to `/data/mailpit.db` so messages are kept in my volume. |
| `MP_SMTP_AUTH_ACCEPT_ANY` | `false` | Accepts any username and password for SMTP authentication. Useful when an app insists on sending SMTP credentials. |
| `MP_SMTP_AUTH_ALLOW_INSECURE` | `false` | Allows SMTP authentication over an unencrypted connection. Needed alongside the setting above, as I don't use TLS for SMTP. |

> [!NOTE]
> With these two SMTP settings, anything that can reach port 1025 can send mail into Mailpit. This is fine on my internal network, but don't expose port 1025 to the internet.

## Network

Unlike most of my other containers, Mailpit isn't on *ProxNET* and has its ports exposed directly. Other apps need to reach the SMTP port to send their email, so it runs on its own default compose network.

| Port | Description |
| -- | -- |
| 8025:8025 | Web UI for viewing captured emails. |
| 1025:1025 | SMTP server. Point your apps' SMTP settings to `<docker-host-ip>:1025`. |

## Disclaimer

> [!WARNING]
> *No warranty or support provided. Use at your own risk.*
> If you have issues, please visit the [developer's GitHub](https://github.com/axllent/mailpit/issues).
