# Caddy with Cloudflare DNS Plugin

Custom Caddy Docker image with the [caddy-dns/cloudflare](https://github.com/caddy-dns/cloudflare) plugin for DNS-01 ACME challenges.

Built with `xcaddy` on top of the official Caddy builder image.

## Features

- Cloudflare DNS-01 challenge support (wildcard certificates possible)
- Multi-arch (amd64 + arm64)
- Automatic rebuilds (weekly + on push)
- Based on the official Caddy image

## Image

```bash
docker pull ghcr.io/bsenkel/caddy-cloudflare:latest
# or
podman pull ghcr.io/bsenkel/caddy-cloudflare:latest
```
