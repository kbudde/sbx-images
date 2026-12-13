# syntax=docker/dockerfile:1@sha256:572cebbc2b15e6f84c077742952674889cb63cd5e9b80abdffcbe587b6f19183
FROM debian:trixie-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0 AS build
ARG MISE_VERSION
ARG TARGETARCH
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates curl \
  && rm -rf /var/lib/apt/lists/*
# The musl build is statically linked, so the overlay lands on any base.
RUN set -eux; \
  case "$TARGETARCH" in \
    amd64) mise_arch=x64 ;; \
    arm64) mise_arch=arm64 ;; \
    *) echo "unsupported TARGETARCH: $TARGETARCH" >&2; exit 1 ;; \
  esac; \
  mkdir -p /out/usr/local/bin; \
  curl -fsSL "https://github.com/jdx/mise/releases/download/v${MISE_VERSION}/mise-v${MISE_VERSION}-linux-${mise_arch}-musl" \
    -o /out/usr/local/bin/mise; \
  chmod 0755 /out/usr/local/bin/mise; \
  /out/usr/local/bin/mise --version > /tmp/mise-version 2> /dev/null; \
  grep -q "^${MISE_VERSION} " /tmp/mise-version

# The overlay: mise and the installer, landing on any base.
FROM scratch
COPY --from=build /out /
