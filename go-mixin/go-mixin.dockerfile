FROM debian:trixie-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0 AS build
ARG GO_VERSION
ARG TARGETARCH
RUN apt-get update && apt-get install -y --no-install-recommends curl ca-certificates tar \
  && rm -rf /var/lib/apt/lists/*
RUN case "$TARGETARCH" in \
    amd64) goarch=amd64 ;; \
    arm64) goarch=arm64 ;; \
    *) echo "unsupported TARGETARCH: $TARGETARCH" >&2; exit 1 ;; \
  esac \
    && curl -fsSL "https://go.dev/dl/go${GO_VERSION}.linux-${goarch}.tar.gz" -o /tmp/go.tar.gz \
    && mkdir -p /out/usr/local \
    && tar -C /out/usr/local -xzf /tmp/go.tar.gz \
    && rm -f /tmp/go.tar.gz

RUN GOTOOLCHAIN=local GOBIN=/out/usr/local/bin /out/usr/local/go/bin/go install golang.org/x/tools/gopls@v0.23.0 \
  && GOTOOLCHAIN=local GOBIN=/out/usr/local/bin /out/usr/local/go/bin/go install github.com/golangci/golangci-lint/v2/cmd/golangci-lint@v2.14.0

RUN ln -s /usr/local/go/bin/go /out/usr/local/bin/go \
  && ln -s /usr/local/go/bin/gofmt /out/usr/local/bin/gofmt

FROM scratch
COPY --from=build /out/ /
