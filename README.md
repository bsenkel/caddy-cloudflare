# Caddy with Cloudflare DNS Plugin

[![Build](https://github.com/bsenkel/caddy-cloudflare/actions/workflows/build-caddy.yml/badge.svg)](https://github.com/bsenkel/caddy-cloudflare/actions/workflows/build-caddy.yml)

[Caddy](https://github.com/caddyserver/caddy) Docker image with the [caddy-dns/cloudflare](https://github.com/caddy-dns/cloudflare) plugin for DNS-01 ACME challenges, including wildcard certificates.

- Built for `linux/amd64` with [`xcaddy`](https://github.com/caddyserver/xcaddy), based on the [official Caddy image](https://hub.docker.com/_/caddy)
- Rebuilt weekly and on new Caddy versions (checked daily)
- Tested before every release

## Usage

1. Create a [Cloudflare API token](https://dash.cloudflare.com/profile/api-tokens) with the permissions `Zone.Zone:Read` and `Zone.DNS:Edit`.

2. Create `conf/Caddyfile`:

   ```caddyfile
   example.com {
   	tls {
   		dns cloudflare {env.CF_API_TOKEN}
   	}
   	respond "Hello from Caddy!"
   }
   ```

3. Start the container:

   ```bash
   docker run -d --name caddy --restart unless-stopped \
     -p 80:80 -p 443:443 -p 443:443/udp \
     -e CF_API_TOKEN=your-token \
     -v "$PWD/conf:/etc/caddy:ro" \
     -v caddy-data:/data \
     -v caddy-config:/config \
     ghcr.io/bsenkel/caddy-cloudflare:latest
   ```

After changing the Caddyfile, reload it without downtime:

```bash
docker exec -w /etc/caddy caddy caddy reload
```

## Tags

| Tag | Image |
|---|---|
| `latest` | most recent build |
| `2.11.9` | last build of that Caddy version |
| `20261225` | last build of that day, useful for rollbacks |
| `sha-9891c94` | last build of that commit |

## License

[Apache 2.0](LICENSE)