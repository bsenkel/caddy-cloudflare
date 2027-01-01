# syntax=docker/dockerfile:1
FROM --platform=$BUILDPLATFORM caddy:2-builder AS builder
ARG TARGETOS TARGETARCH

RUN --mount=type=cache,target=/go/pkg/mod \
    --mount=type=cache,target=/root/.cache/go-build \
    GOOS=$TARGETOS GOARCH=$TARGETARCH \
    xcaddy build \
    --with github.com/caddy-dns/cloudflare \
    && setcap cap_net_bind_service=+p /usr/bin/caddy

FROM caddy:2

LABEL org.opencontainers.image.title="caddy-cloudflare" \
      org.opencontainers.image.description="Caddy with the Cloudflare DNS plugin" \
      org.opencontainers.image.source="https://github.com/bsenkel/caddy-cloudflare"

COPY --from=builder /usr/bin/caddy /usr/bin/caddy
