#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -gt 0 ]; then
  exec "$@"
fi

PROFILE_DIR="/config"
if [ ! -w "${PROFILE_DIR}" ]; then
  if awk -v d="${PROFILE_DIR}" '$2 == d {f=1} END {exit !f}' /proc/mounts 2>/dev/null && [ "${ALLOW_EPHEMERAL_FALLBACK:-false}" != "true" ]; then
    echo "ERROR: Mounted volume ${PROFILE_DIR} is not writable by UID $(id -u):GID $(id -g)." >&2
    echo "Fix: run 'chown -R $(id -u):$(id -g) <host_config_dir>' or use Docker named volumes (or set ALLOW_EPHEMERAL_FALLBACK=true)." >&2
    exit 1
  fi
  echo "WARN: ${PROFILE_DIR} is not writable by uid $(id -u):$(id -g); using ephemeral /tmp/qbt-config." >&2
  PROFILE_DIR="/tmp/qbt-config"
fi

CONF_DIR="${PROFILE_DIR}/qBittorrent/config"
CONF_FILE="${CONF_DIR}/qBittorrent.conf"
mkdir -p "${CONF_DIR}"

if [ ! -f "${CONF_FILE}" ]; then
  cat > "${CONF_FILE}" <<EOF
[LegalNotice]
Accepted=true

[BitTorrent]
Session\DefaultSavePath=/downloads
Session\Port=${TORRENTING_PORT:-6881}

[Preferences]
WebUI\Port=${WEBUI_PORT:-8080}
WebUI\Address=*
EOF
fi

exec /usr/bin/qbittorrent-nox \
  --webui-port="${WEBUI_PORT:-8080}" \
  --torrenting-port="${TORRENTING_PORT:-6881}" \
  --profile="${PROFILE_DIR}"
