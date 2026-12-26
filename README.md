# Caddy with Cloudflare DNS Plugin

Custom [Caddy](https://github.com/caddyserver/caddy) Docker image with the [caddy-dns/cloudflare](https://github.com/caddy-dns/cloudflare) plugin for DNS-01 ACME challenges.

Built with [`xcaddy`](https://github.com/caddyserver/xcaddy) on top of the [official Caddy builder image](https://hub.docker.com/_/caddy).

## Features

- Cloudflare DNS-01 challenge support (wildcard certificates possible)
- Platform: linux/amd64
- Automatic rebuilds: weekly, on push, and on new Caddy versions (checked daily)
- Based on the official Caddy image

## Image

```bash
docker pull ghcr.io/bsenkel/caddy-cloudflare:latest
# or
podman pull ghcr.io/bsenkel/caddy-cloudflare:latest
```

## Tags

- `latest`: most recent build
- `<version>` (e.g. `2.11.9`): last build of that Caddy version
- `YYYYMMDD` (e.g. `20261225`): last build of that day, useful for rollbacks
- `sha-<commit>`: last build of that commit

## Usage

Create a Cloudflare API token with the permissions `Zone.Zone:Read` and `Zone.DNS:Edit`, and pass it to the container as `CF_API_TOKEN`.

```caddyfile
example.com {
	tls {
		dns cloudflare {env.CF_API_TOKEN}
	}
	reverse_proxy app:8080
}
```
