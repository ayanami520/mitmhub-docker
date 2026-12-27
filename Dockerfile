# syntax=docker/dockerfile:1
FROM --platform=$BUILDPLATFORM golang:alpine AS builder

ARG TARGETOS=linux
ARG TARGETARCH=amd64
ARG UPSTREAM_REPO=https://github.com/Reukix/mitmhub.git
ARG UPSTREAM_REF=main

ENV CGO_ENABLED=0 \
    GOTOOLCHAIN=auto

RUN apk add --no-cache git ca-certificates

WORKDIR /src
RUN git init && \
    git remote add origin "${UPSTREAM_REPO}" && \
    git fetch --depth 1 origin "${UPSTREAM_REF}" && \
    git checkout FETCH_HEAD

RUN GOOS="${TARGETOS}" GOARCH="${TARGETARCH}" go build -trimpath -ldflags="-s -w" -o /out/mitmhub .

FROM alpine:3.21

RUN apk add --no-cache ca-certificates tzdata && \
    mkdir -p /data

COPY --from=builder /out/mitmhub /usr/local/bin/mitmhub

VOLUME ["/data"]
EXPOSE 8888 8899

ENTRYPOINT ["/usr/local/bin/mitmhub"]
CMD ["-mode", "ca", "-listen", "0.0.0.0:8888", "-web", "0.0.0.0:8899", "-data", "/data"]
