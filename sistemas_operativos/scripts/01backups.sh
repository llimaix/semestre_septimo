# Función: crea un backup con fecha, guarda en destino y lista resultado.
# Uso: ./backup.sh /etc ~/backups

#!/usr/bin/env bash
set -euo pipefail

SRC="${1:-$HOME}"
DEST="${2:-$HOME/backups}"

mkdir -p "$DEST"
TS="$(date +%Y-%m-%d_%H-%M-%S)"
OUT="$DEST/backup_$(basename "$SRC")_$TS.tar.gz"

tar -czf "$OUT" -C "$(dirname "$SRC")" "$(basename "$SRC")"
echo "Backup creado: $OUT"
ls -lh "$OUT"