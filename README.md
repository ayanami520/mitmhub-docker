# mitmhub-docker

Automated multi-arch Docker image builder (`linux/amd64`, `linux/arm64`) for upstream [`Reukix/mitmhub`](https://github.com/Reukix/mitmhub).

## Features

- Checks `Reukix/mitmhub` every 6 hours (plus manual `workflow_dispatch`).
- Runs upstream `go vet ./...` and `go test -race -count=1 ./...` before publishing; aborts if tests fail.
- Builds static CGO-free binaries for `linux/amd64` and `linux/arm64` into a minimal Alpine image (~20 MB).
- Pushes to GitHub Container Registry: `ghcr.io/ayanami520/mitmhub:latest` and `:sha-<commit>`.
- Publishes a GitHub Release with upstream commit history on each new build — click **Watch → Custom → Releases** to receive update notifications.

## Quick Start (Docker Compose)

Copy `docker-compose.example.yml` to `docker-compose.yml`, replace `<YOUR_NAS_LAN_IP>` with your NAS LAN IP, and run:

```bash
docker compose up -d
```

- Proxy: `<NAS_IP>:8888`
- Web UI: `http://<NAS_IP>:8899`
- Apple Root CA Profile (`-mode ca`): `http://<NAS_IP>:8899/api/ca.mobileconfig`

> **Security**: `mitmhub` has no built-in authentication. Keep ports `8888` and `8899` strictly inside your trusted LAN or Tailscale network — never expose them to the public internet.

## License

Upstream [`Reukix/mitmhub`](https://github.com/Reukix/mitmhub) is licensed under **GNU AGPL-3.0**. This build repository follows the same license (see [LICENSE](./LICENSE)).
