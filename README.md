# qBittorrent (`qbittorrent-nox`) - Hardened Debian 13 (trixie-slim) Container Image

[![Daily CI](https://github.com/dgcosenza/qbittorrent-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/qbittorrent-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/qbittorrent-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/qbittorrent-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/qbittorrent-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/qbittorrent-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/qbittorrent-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/qbittorrent-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/qbittorrent-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/qbittorrent-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/qbittorrent-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/qbittorrent-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/17241/badge)](https://www.bestpractices.dev/projects/17241)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fqbittorrent%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/qbittorrent-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fqbittorrent%2Fsupply-chain.json)](https://github.com/dgcosenza/qbittorrent-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fqbittorrent%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/qbittorrent-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/qbittorrent-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/qbittorrent-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/qbittorrent-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/qbittorrent-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/qbittorrent-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/qbittorrent-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/qbittorrent-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/qbittorrent-docker?label=version&logo=github)](https://github.com/dgcosenza/qbittorrent-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/qbittorrent-docker?label=released&logo=github)](https://github.com/dgcosenza/qbittorrent-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/qbittorrent-docker?logo=github)](https://github.com/dgcosenza/qbittorrent-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/qbittorrent?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/qbittorrent)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/qbittorrent/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/qbittorrent)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/qbittorrent-docker/pkgs/container/qbittorrent)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/qbittorrent-docker/blob/main/LICENSE)
[![Upstream License](https://img.shields.io/badge/upstream-GPL--2.0--or--later-green?logo=opensourceinitiative&logoColor=white)](https://github.com/qbittorrent/qBittorrent/blob/master/COPYING)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/qbittorrent-docker?logo=github)](https://github.com/dgcosenza/qbittorrent-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

> **What it is for (Media & Smart Home):** Headless BitTorrent client (qBittorrent-nox) controlled via a responsive web UI for managing magnet links, RSS download rules, and bandwidth schedules.

A hardened, rootless multi-arch **qBittorrent (`qbittorrent-nox`)** headless BitTorrent client and WebUI container built on **Debian 13 (`trixie-slim`)**. Maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/qbittorrent`](https://hub.docker.com/r/dgcosenza/qbittorrent)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/qbittorrent`](https://github.com/dgcosenza/qbittorrent-docker/pkgs/container/qbittorrent) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/qbittorrent`](https://gitlab.com/dgcosenza/containers/container_registry/13089931) (identical signed digest)
- **Source Repository:** [`dgcosenza/qbittorrent-docker`](https://github.com/dgcosenza/qbittorrent-docker)

## Overview

`dgcosenza/qbittorrent` packages `qbittorrent-nox` (`5.1.0`) on Debian 13 (`trixie-slim`). It runs as non-root **UID/GID `1000:1000`** with `cap_drop: [ALL]` and `no-new-privileges:true`, automatically pre-seeds `LegalNotice.Accepted=true` on first start so the headless daemon boots unattended, guards `/config` writability, and probes the WebUI on port `8080` in its `HEALTHCHECK`.

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| qBittorrent-nox | `5.1.0` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Uncompressed size (per arch) | `amd64: 72.7 MB, arm64: 200.6 MB` |
| Last verified build (UTC) | `2027-01-01` |
| Published multi-arch digest | `dgcosenza/qbittorrent@sha256:15b33f478f75fcea8e132c85e416527e7fe290bd0d06c721c16678ffeb830082` |
| GHCR mirror | `ghcr.io/dgcosenza/qbittorrent@sha256:15b33f478f75fcea8e132c85e416527e7fe290bd0d06c721c16678ffeb830082` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/qbittorrent@sha256:15b33f478f75fcea8e132c85e416527e7fe290bd0d06c721c16678ffeb830082` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (31 upstream-unfixed) |
<!-- versions:end -->

## Supported Tags

Identical signed multi-arch digests are published to **Docker Hub** (`dgcosenza/qbittorrent`), **GHCR** (`ghcr.io/dgcosenza/qbittorrent`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/qbittorrent`).

| Tag | Policy | Description |
| --- | --- | --- |
| `latest` | Moving | Latest verified multi-arch build passing all CVE, Dive, and smoke gates. |
| `<version>` (e.g. `5.1.0`) | Moving | Latest verified build for that upstream release. |
| `<version>-<YYYYMMDD>` | **Immutable** | Date-stamped daily security rebuild. |
| `sha-<short>` | **Immutable** | Git commit tag from this repository. |

Pin production deployments by immutable digest: `dgcosenza/qbittorrent@sha256:<digest>` or `ghcr.io/dgcosenza/qbittorrent@sha256:<digest>`.

**Retention policy:** Floating/series tags (`latest`, version series) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays - see the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).
## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Native x86_64 build, smoke test, Dive >= 95%, Trivy + Grype 0 fixable CVEs, Cosign OIDC, SLSA L3. |
| `linux/arm64` | **Published & natively tested** | Native ARM64 build, smoke test, Dive >= 95%, Trivy + Grype 0 fixable CVEs, Cosign OIDC, SLSA L3. |

## Quick Start

> **Volume ownership note:** `docker-compose.example.yml` defaults to a named Docker volume so non-root runtime permissions (`1000:1000`) are initialized automatically; if switching to a host bind mount, pre-create the directory owned by `1000:1000` before `docker compose up -d`.

```bash
docker run -d --name qbittorrent --restart unless-stopped \
  --cap-drop ALL --security-opt no-new-privileges:true \
  -p 127.0.0.1:8080:8080 -p 6881:6881/tcp -p 6881:6881/udp \
  -v qbittorrent_config:/config \
  -v qbittorrent_downloads:/downloads \
  dgcosenza/qbittorrent:latest
```

## Compose Example

See [`docker-compose.example.yml`](https://github.com/dgcosenza/qbittorrent-docker/blob/main/docker-compose.example.yml):

```yaml
services:
  qbittorrent:
    image: dgcosenza/qbittorrent:latest
    container_name: qbittorrent
    restart: unless-stopped
    cap_drop:
      - ALL
    security_opt:
      - no-new-privileges:true
    ports:
      - "127.0.0.1:8080:8080"
      - "6881:6881/tcp"
      - "6881:6881/udp"
    environment:
      TZ: "Etc/UTC"
      WEBUI_PORT: "8080"
      TORRENTING_PORT: "6881"
    volumes:
      - qbittorrent_config:/config
      - qbittorrent_downloads:/downloads

volumes:
  qbittorrent_config:
  qbittorrent_downloads:
```

## Configuration

| Variable | Default | Description |
| --- | --- | --- |
| `WEBUI_PORT` | `8080` | qBittorrent WebUI HTTP listening port. |
| `TORRENTING_PORT` | `6881` | Incoming BitTorrent peer TCP/UDP port. |
| `TZ` | `Etc/UTC` | Container timezone. |

**Ports:** `8080/tcp` (WebUI), `6881/tcp`, `6881/udp` (peers). **Volumes:** `/config`, `/downloads`. **User:** `qbittorrent` (`UID/GID 1000:1000`). **PID 1:** `tini`.

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
  CMD ["/usr/local/bin/qbittorrent-healthcheck"]
```

Probes `http://127.0.0.1:${WEBUI_PORT}/` and verifies WebUI availability.

## Upgrade / Migration from `linuxserver/qbittorrent`

1. Ensure `/config` and `/downloads` are owned by `1000:1000`.
2. Replace image with `dgcosenza/qbittorrent@sha256:<digest>`.

## Supply-Chain Verification

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/qbittorrent-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/qbittorrent:latest

# Identical signed digests are also verifiable on Docker Hub (dgcosenza/qbittorrent:latest) and GitLab (registry.gitlab.com/dgcosenza/containers/qbittorrent:latest)

gh attestation verify oci://ghcr.io/dgcosenza/qbittorrent:latest --owner dgcosenza
```

## Security

- **0 fixable vulnerabilities of any severity:** Hard-gated in CI by **Trivy** (`UNKNOWN`–`CRITICAL`, `--ignore-unfixed`, exit 1) and **Grype** on the Syft SPDX SBOM (`--only-fixed --fail-on negligible`) on both `amd64` and `arm64`.
- **Hardened runtime:** Runs under `tini` PID 1 with least-privilege capabilities and `no-new-privileges:true`.
- Report issues via [`SECURITY.md`](https://github.com/dgcosenza/qbittorrent-docker/blob/main/SECURITY.md).

## Build Locally

```bash
docker buildx build --platform linux/amd64 --load -t dgcosenza/qbittorrent:local .
./tests/smoke.sh dgcosenza/qbittorrent:local
```

## Update Policy

[`.github/workflows/daily.yml`](https://github.com/dgcosenza/qbittorrent-docker/blob/main/.github/workflows/daily.yml) runs daily at **05:37 UTC** with `--no-cache`: refreshes the `debian:13.8-slim` digest and OS security patches, runs smoke + Dive + Trivy + Grype gates on `amd64` and `arm64`, publishes identical Cosign-signed SLSA L3 digests to Docker Hub, GHCR, and GitLab Container Registry, creates a signed GitHub Release, syncs docs & Docker Hub overview, and manages a single `ci-failure` issue.

## Design Decisions

- **Unattended first boot:** Pre-seeds `LegalNotice.Accepted=true` when `qBittorrent.conf` is absent so the daemon never blocks on interactive stdin.
- **Rootless UID `1000:1000`:** Runs without root or s6-overlay.

## License

Packaging, scripts, workflows, and documentation (`packaging: MIT`, `upstream: GPL-2.0-or-later`) are licensed under the [MIT License](https://github.com/dgcosenza/qbittorrent-docker/blob/main/LICENSE) - copyright **Daniel G. Cosenza from FNX Labs**. Third-party upstream notices: [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/qbittorrent-docker/blob/main/THIRD-PARTY-NOTICES.md).

## Credits

Maintained by **Daniel G. Cosenza from FNX Labs**. Upstream project: [qbittorrent/qBittorrent](https://github.com/qbittorrent/qBittorrent).
