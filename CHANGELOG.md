# Changelog

All notable changes to this image are documented in this file.
Maintainer: **Daniel G. Cosenza from FNX Labs**.

<!-- changelog:auto -->

## [5.1.0] — 2026-11-29

### Automated Daily Build
- Verified components: qBittorrent-nox `5.1.0`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: no new upstream release since previous build; refreshed base OS and dependencies.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (25 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR): `dgcosenza/qbittorrent@sha256:bc864638e64d6feb8b15b859039ad491f48dbe8000e2941beb191da0ec675993` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

---

## [5.1.0] — 2026-11-28

### Automated Daily Build
- Verified components: qBittorrent-nox `5.1.0`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: no new upstream release since previous build; refreshed base OS and dependencies.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (25 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR): `dgcosenza/qbittorrent@sha256:99155d737bdf115fdb41efebeeddf81877d3c58917417ad5ec79ecffbf27197f` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

---

## [5.1.0] — 2026-11-28

### Added
- Initial hardened multi-arch (`linux/amd64`, `linux/arm64`) Debian 13 (`trixie-slim`) qBittorrent-nox `5.1.0` image with rootless execution, unattended legal-notice bootstrap, WebUI `HEALTHCHECK`, Cosign OIDC signing, SPDX/CycloneDX SBOMs, and SLSA Build L3 provenance.
