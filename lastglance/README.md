# lastGLANCE README

## What is lastGLANCE?

[lastGLANCE](https://github.com/krelltunez/lastGLANCE) is a self-hosted "last done" tracker — a simple way to log when you last did something (took medication, changed a filter, called someone, etc.) and surface that info at a glance. It can sync between devices through a WebDAV share or through [GLANCEvault](https://github.com/glance-apps/glance-vault), a small self-hosted sync server for the GLANCE apps.

This folder has two compose files:

| Compose file | What it runs | Sync option |
| -- | -- | -- |
| [docker-compose.yaml](docker-compose.yaml) | lastGLANCE only. | WebDAV, or no sync. |
| [docker-compose-vault.yaml](docker-compose-vault.yaml) | lastGLANCE and GLANCEvault. | GLANCEvault (end-to-end encrypted). |

## Project source links

| Project | Website | Container | GitHub Project |
| -- | -- | -- | -- |
| lastGLANCE | [Website](https://www.lastglance.app/) | [Container](https://ghcr.io/krelltunez/lastglance) | [GitHub Project](https://github.com/krelltunez/lastGLANCE) |
| GLANCEvault | - | [Container](https://ghcr.io/glance-apps/glance-vault) | [GitHub Project](https://github.com/glance-apps/glance-vault) |

## My environment variables overview

lastGLANCE itself needs no environment variables. All of its configuration is handled in-app. The variables below are only used by GLANCEvault in [docker-compose-vault.yaml](docker-compose-vault.yaml). Visit the [GLANCEvault README](https://github.com/glance-apps/glance-vault) for a full list.

### Global

| Variable | Default Value | Comments |
| -- | -- | -- |
| `LOCALPATH` | n/a | This is a defined value I use in my Docker environment to define where to store Docker Volumes. Not part of the project. |

### GLANCEvault Specific

| Variable | Default Value | Comments |
| -- | -- | -- |
| `GLANCEVAULT_DEVICE_TOKEN` | unset | **Required.** The shared token every device uses to sign in to the vault. Generate one with `openssl rand -hex 32`. |
| `GLANCEVAULT_ALLOWED_ORIGINS` | unset | **Required for lastGLANCE.** The address(es) you open lastGLANCE at, comma-separated, e.g. `https://lastglance.example.com`. Scheme and host only, no trailing slash. When unset, the vault blocks every request from the browser. |
| `GLANCEVAULT_TRUST_PROXY` | `loopback` | Set to `1` in my compose file, because NPM is one proxy in front of the vault. This lets the vault see the real client IP. |
| `GLANCEVAULT_PORT` | `8080` | The port the vault listens on inside the container. |
| `GLANCEVAULT_STORAGE_PATH` | n/a | Where the SQLite database is stored. Set to `/data/glancevault.db`, which is mapped to `${LOCALPATH}/glancevault-data/`. |

## Network

ProxNET is my main Docker network with access to each container managed through [Nginx Proxy Manager (NPM)](https://github.com/rteicheira/docker/blob/main/nginx-proxy-manager/). This is why I have no ports defined in any of my compose files. Refer to the originals for each container's default port.

> [!IMPORTANT]
> lastGLANCE runs entirely in your browser. The container only serves the web page, so it's your **browser** that talks to GLANCEvault, not the lastGLANCE container. That's why the vault is on *ProxNET* with its own NPM proxy host, rather than on a private network shared with the app. An address like `http://glancevault:8080` only works inside Docker, so the browser can't use it.

## In-app setup

### Sync with GLANCEvault

#### 1. Set the environment variables

Add these to your `.env` file, using your own values:

```bash
GLANCEVAULT_DEVICE_TOKEN=<output of openssl rand -hex 32>
GLANCEVAULT_ALLOWED_ORIGINS=https://lastglance.example.com
```

`GLANCEVAULT_ALLOWED_ORIGINS` must exactly match the address in your browser's address bar when lastGLANCE is open. If you open lastGLANCE at more than one address, list each one, separated by a comma.

#### 2. Start the stack

```bash
docker compose -f docker-compose-vault.yaml up -d
```

If you change `.env` later, run the same command again to recreate the container. A plain restart doesn't pick up `.env` changes.

#### 3. Create two proxy hosts in NPM

| Proxy host | Forward to | Notes |
| -- | -- | -- |
| `lastglance.example.com` | `lastglance` port `80` | Can be protected by Tinyauth if you want. |
| `vault.example.com` | `glancevault` port `8080` | **Don't** protect this with Tinyauth. lastGLANCE signs in with the device token, and Tinyauth would intercept those requests with a login redirect. |

Both hosts need an SSL certificate. lastGLANCE encrypts your data in the browser before syncing it, and browsers only allow that on HTTPS pages. An HTTPS page also can't call an `http://` vault.

The vault sends live updates over a long-running connection at `/events`, which NPM would otherwise buffer. Add the following to the vault proxy host's **Custom Nginx Configuration** (the "Gear" icon on the right of the proxy host edit popup):

```nginx
location /events {
  proxy_pass http://glancevault:8080;
  proxy_buffering off;
  proxy_cache off;
  gzip off;
  proxy_http_version 1.1;
  proxy_set_header Connection "";
  proxy_read_timeout 90s;
  proxy_set_header Host $host;
  proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
  proxy_set_header X-Forwarded-Proto $scheme;
}
```

#### 4. Connect lastGLANCE to the vault

In lastGLANCE, go to **Settings → Cloud Sync**, turn on **Sync via GLANCEvault**, and enter:

- **Vault URL:** the vault's address, e.g. `https://vault.example.com`, with no path or trailing slash.
- **Device token:** the value of `GLANCEVAULT_DEVICE_TOKEN`.
- **Account ID:** any ID you choose. Every device must use the same account ID and the same passphrase.

> [!CAUTION]
> Your data is end-to-end encrypted with your passphrase, which never leaves your devices. If you lose it, there's no way to recover your data from the vault.

### Keeping the vault on your local network

The vault doesn't need a public address, only one your browser can reach. You can give both proxy hosts local names instead, e.g. `lastglance.home.lan` and `vault.home.lan`, served by your local DNS. Keep the following in mind:

- **Both addresses still need HTTPS.** Use a local certificate that every syncing device trusts, including phones.
- **Open lastGLANCE at its local address too.** If a public page calls a vault on a private address, Chrome may block the request or ask for permission to access your local network.
- **Update `GLANCEVAULT_ALLOWED_ORIGINS`** to the local lastGLANCE address.
- **Sync only works when a device can reach your network.** Away from home, that means connecting through a VPN such as [WG-Easy](../wg-easy/) that hands out your local DNS server.
- **Avoid names ending in `.local`.** That ending is reserved for mDNS, and some devices, especially iPhones and some Android phones, won't look it up through your DNS server.

### Troubleshooting GLANCEvault

- **Check the vault is reachable.** Open `https://vault.example.com/healthz` in your browser; it needs no token. If it doesn't load, check the NPM proxy host.
- **Check the vault's log:** `docker compose -f docker-compose-vault.yaml logs glancevault`. If no requests appear while you sync, the browser isn't reaching the vault.
- **`OPTIONS` lines with no `GET` or `PUT` after them** usually mean `GLANCEVAULT_ALLOWED_ORIGINS` doesn't match the lastGLANCE address, so the browser stops before sending the real request. Check what the container was given with `docker exec glancevault printenv GLANCEVAULT_ALLOWED_ORIGINS`.
- **`401` responses** mean the device token in the app doesn't match `GLANCEVAULT_DEVICE_TOKEN`.
- **Test the CORS reply directly:**

    ```bash
    curl -si -X OPTIONS https://vault.example.com/salt/test \
      -H "Origin: https://lastglance.example.com" \
      -H "Access-Control-Request-Method: GET" \
      -H "Access-Control-Request-Headers: authorization" | grep -i '^access-control'
    ```

    A working setup returns `Access-Control-Allow-Origin` with your lastGLANCE address and `Access-Control-Allow-Headers` including `authorization`. If no `access-control` lines come back, the origin doesn't match.

> [!TIP]
> Check your browser's Developer Tools console while syncing. A CORS problem shows up there as a red error naming the header that is missing or doesn't match.

### Sync with WebDAV

I did have some issues getting the automated sync to work with my generic WebDAV (I run a Terra-Master NAS with TOS6). Though it came down to a weird permission issue on the WebDAV share.

The "Test Connection" button may report success even when sync is broken. The reliable indicator is the cloud icon on the main screen — if it's orange with a line through it, sync is not working regardless of what the test says.

> [!TIP]
> Check your browser's Developer Tools console for actual errors, as this will give you the real picture.

As a reminder, the WebDAV URL should only be the server and port, no share information. See the example below (screenshot from lastGLANCE v1.8.9).

![Sync setup with Generic WebDAV](assets/webdav-steup.png "Sync setup with Generic WebDAV")

## Disclaimer

> [!WARNING]
> *No warranty or support provided. Use at your own risk.*
> If you have issues, please visit the developer's GitHub for the project in question: [lastGLANCE](https://github.com/krelltunez/lastGLANCE/issues) or [GLANCEvault](https://github.com/glance-apps/glance-vault/issues).
