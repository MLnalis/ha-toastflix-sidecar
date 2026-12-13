#!/bin/bash
# Wrapper Home Assistant: legge /data/options.json, esporta le variabili d'ambiente
# attese dal Sidecar e lancia l'entrypoint originale come utente non privilegiato.
set -euo pipefail

OPTIONS=/data/options.json
opt() { jq -r --arg k "$1" 'if .[$k] == null then "" else .[$k] end' "$OPTIONS"; }

export SIDECAR_PUBLIC_URL="$(opt public_url)"
export SIDECAR_CACHE_DIR="/data"
export SIDECAR_SESSION_TTL="$(opt session_ttl)"
export SIDECAR_FIXED_TOKEN="$(opt fixed_token)"
export SIDECAR_BOOTSTRAP_KEY="$(opt bootstrap_key)"
export SIDECAR_AUDIO_PROXY="$(opt audio_proxy)"
export ENABLE_WARP="$(opt enable_warp)"
export WARP_LICENSE_KEY="$(opt warp_license_key)"
export OFFSET_API_URL="$(opt offset_api_url)"
export OFFSET_API_TOKEN="$(opt offset_api_token)"
export CORS_ORIGINS="$(opt cors_origins)"
export WARP_CONFIG_FILE="/data/warp.conf"
export WG_LOG_FILE="/data/wireproxy.log"
export PORT=3107

echo "[HA] ToastFlix Sidecar - public_url='${SIDECAR_PUBLIC_URL:-<non impostato>}' warp=${ENABLE_WARP}"
if [ -z "$SIDECAR_BOOTSTRAP_KEY" ]; then
    echo "[HA] ATTENZIONE: bootstrap_key vuota. Se il Sidecar e' esposto su Internet, chiunque puo' aprire una sessione."
fi

mkdir -p /data/audio
chown -R sidecar:sidecar /data

if command -v setpriv >/dev/null 2>&1; then
    exec setpriv --reuid=10001 --regid=10001 --init-groups --inh-caps=-all \
        /bin/bash /app/entrypoint.sh
fi
exec /bin/bash /app/entrypoint.sh
