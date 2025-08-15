#!/usr/bin/env sh
set -e

read_opt() {
  python3 - "$1" <<'PY'
import json,sys
d=json.load(open("/data/options.json"))
print(d.get(sys.argv[1],""))
PY
}

ADMIN_USERNAME="$(read_opt admin_username)"
ADMIN_PASSWORD="$(read_opt admin_password)"
AUDIO_DOWNLOAD_PATH="$(read_opt audio_download_path)"
CLEANUP_INTERVAL="$(read_opt cleanup_interval)"

[ -z "$ADMIN_USERNAME" ] && ADMIN_USERNAME=admin
[ -z "$ADMIN_PASSWORD" ] && ADMIN_PASSWORD=changeme
[ -z "$AUDIO_DOWNLOAD_PATH" ] && AUDIO_DOWNLOAD_PATH=/share/musichaos
[ -z "$CLEANUP_INTERVAL" ] && CLEANUP_INTERVAL=300

mkdir -p "$AUDIO_DOWNLOAD_PATH"

export ADMIN_USERNAME ADMIN_PASSWORD AUDIO_DOWNLOAD_PATH CLEANUP_INTERVAL

echo "🚀 MusicHaos iniciando"
echo "📂 Descargas en: $AUDIO_DOWNLOAD_PATH"
echo "⏱ Cleanup cada: $CLEANUP_INTERVAL segundos"

exec python3 -m playlist_dl
