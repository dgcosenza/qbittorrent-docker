#!/usr/bin/env bash
set -euo pipefail
IMAGE="${1:?Usage: $0 <image-ref>}"
CTR="qbittorrent-smoke-$$"
VOL_CFG="qbittorrent-cfg-$$"
VOL_DL="qbittorrent-dl-$$"

cleanup() {
  docker rm -f "$CTR" >/dev/null 2>&1 || true
  docker volume rm -f "$VOL_CFG" "$VOL_DL" >/dev/null 2>&1 || true
}
trap cleanup EXIT

VER="$(docker run --rm "$IMAGE" qbittorrent-nox --version)"
echo "qBittorrent version: ${VER}"
printf '%s' "$VER" | grep -qE 'qBittorrent v[0-9]+\.'

docker volume create "$VOL_CFG" >/dev/null
docker volume create "$VOL_DL" >/dev/null

docker run -d --name "$CTR" \
  --cap-drop ALL --security-opt no-new-privileges:true \
  -v "${VOL_CFG}:/config" \
  -v "${VOL_DL}:/downloads" \
  "$IMAGE" >/dev/null

for _ in $(seq 1 35); do
  st="$(docker inspect -f '{{.State.Health.Status}}' "$CTR")"
  [ "$st" = "healthy" ] && break
  sleep 1
done
if [ "$(docker inspect -f '{{.State.Health.Status}}' "$CTR")" != "healthy" ]; then
  docker logs "$CTR" || true
  exit 1
fi

[ "$(docker exec "$CTR" id -u)" = "1000" ]
CODE="$(docker exec "$CTR" curl -s -o /dev/null -w '%{http_code}' http://127.0.0.1:8080/)"
case "$CODE" in 200|302|401|403) ;; *) echo "Unexpected HTTP code: $CODE" >&2; exit 1 ;; esac

if docker exec -e WEBUI_PORT=59999 "$CTR" /usr/local/bin/qbittorrent-healthcheck; then
  echo "ERROR: healthcheck passed on closed port!" >&2
  exit 1
fi
echo "==> qBittorrent smoke test PASSED."
