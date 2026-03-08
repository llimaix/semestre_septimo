# Función: reinicia un servicio y valida que quede activo.
# Uso: ./restart_service.sh nginx

#!/usr/bin/env bash
set -euo pipefail

SERVICE="${1:?Uso: $0 <servicio>}"

sudo systemctl restart "$SERVICE"
sleep 1

if systemctl is-active --quiet "$SERVICE"; then
  echo "OK: $SERVICE está activo."
else
  echo "ERROR: $SERVICE no está activo."
  sudo systemctl status "$SERVICE" --no-pager
  exit 1
