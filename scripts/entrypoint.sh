#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -gt 0 ]; then
  exec "$@"
fi

PROFILE_DIR="/config"
if [ ! -w "${PROFILE_DIR}" ]; then
  echo "WARN: ${PROFILE_DIR} is not writable by uid $(id -u):$(id -g) (host bind-mount likely owned by root; run 'chown -R 1000:1000 ./config ./downloads' on host). Falling back to /tmp/qbt-config." >&2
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
