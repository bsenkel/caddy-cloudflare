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

4. Create `/srv/docker/caddy/caddy.env` with your token:

   ```
   CF_API_TOKEN=your-token
   ```

   Make it readable for root only:

   ```bash
   sudo chmod 600 /srv/docker/caddy/caddy.env
   ```

5. Start the container:

   ```bash
   sudo docker run -d --name caddy --restart unless-stopped \
     -p 80:80 -p 443:443 -p 443:443/udp \
     --env-file /srv/docker/caddy/caddy.env \
     -v /srv/docker/caddy/conf:/etc/caddy:ro \
     -v /srv/docker/caddy/data:/data \
     -v /srv/docker/caddy/config:/config \
     ghcr.io/bsenkel/caddy-cloudflare:latest
   ```

### Changing the Caddyfile

Reload it without downtime:

```bash
sudo docker exec -w /etc/caddy caddy caddy reload
```

### Updating

Pull the new image and remove the old container:

```bash
sudo docker pull ghcr.io/bsenkel/caddy-cloudflare:latest
sudo docker stop caddy
sudo docker rm caddy
```

Then run step 5 again. This only replaces the container, your configuration and certificates stay in `/srv/docker/caddy`.

### Backup

Save the whole `/srv/docker/caddy` folder and keep the backup safe, because it contains your API token and private keys.

## License

[Apache 2.0](LICENSE)
