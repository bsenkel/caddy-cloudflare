# Caddy with Cloudflare DNS Plugin

[![Build](https://github.com/bsenkel/caddy-cloudflare/actions/workflows/build-caddy.yml/badge.svg)](https://github.com/bsenkel/caddy-cloudflare/actions/workflows/build-caddy.yml)

[Caddy](https://github.com/caddyserver/caddy) Docker image with the [caddy-dns/cloudflare](https://github.com/caddy-dns/cloudflare) plugin for DNS-01 ACME challenges, including wildcard certificates.

- Built for `linux/amd64` with [`xcaddy`](https://github.com/caddyserver/xcaddy), based on the [official Caddy image](https://hub.docker.com/_/caddy)
- Rebuilt weekly and on new Caddy versions (checked daily)
- Every image is tested before it is published

## Usage

This example keeps everything in `/srv/docker/caddy`, but any folder works.

1. Create a [Cloudflare API token](https://dash.cloudflare.com/profile/api-tokens) with the permissions `Zone.Zone:Read` and `Zone.DNS:Edit`.

2. Create the folders:

   ```bash
   sudo mkdir -p /srv/docker/caddy/{conf,data,config}
   ```

3. Create `/srv/docker/caddy/conf/Caddyfile` and replace `example.com` with your domain:

   ```caddyfile
   example.com {
   	tls {
   		dns cloudflare {env.CF_API_TOKEN}
   	}
   	respond "Hello from Caddy!"
   }
   ```

4. Start the container:

   ```bash
   docker run -d --name caddy --restart unless-stopped \
     -p 80:80 -p 443:443 -p 443:443/udp \
     -e CF_API_TOKEN=your-token \
     -v /srv/docker/caddy/conf:/etc/caddy:ro \
     -v /srv/docker/caddy/data:/data \
     -v /srv/docker/caddy/config:/config \
     ghcr.io/bsenkel/caddy-cloudflare:latest
   ```

### Changing the Caddyfile

Reload it without downtime:

```bash
docker exec -w /etc/caddy caddy caddy reload
```

### Updating

Pull the new image and remove the old container:

```bash
docker pull ghcr.io/bsenkel/caddy-cloudflare:latest
docker stop caddy
docker rm caddy
```

Then run step 4 again. This only replaces the container, your configuration and certificates stay in `/srv/docker/caddy`.

### Backup

Save the whole `/srv/docker/caddy` folder and keep the backup safe, because `data` contains your private keys. The API token is not part of the folder, so store it separately.

## Tags

| Tag | Image |
|---|---|
| `latest` | most recent build |
| `2.11.9` | last build of that Caddy version |
| `20261225` | last build of that day, useful for rollbacks |
| `sha-9891c94` | last build of that commit |

## License

[Apache 2.0](LICENSE)