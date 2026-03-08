# Función: revisa % de uso en una partición y avisa si supera X%.
# Uso: ./disk_alert.sh / 90

#!/usr/bin/env bash
set -euo pipefail

MOUNT="${1:-/}"
THRESHOLD="${2:-85}"

USED_PCT="$(df -P "$MOUNT" | awk 'NR==2 {gsub("%","",$5); print $5}')"

echo "Uso en $MOUNT: ${USED_PCT}%"
if (( USED_PCT >= THRESHOLD )); then
  echo "ALERTA: Disco en $MOUNT superó ${THRESHOLD}% (actual: ${USED_PCT}%)"
  exit 1
fi