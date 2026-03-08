# Función: imprime un resumen rápido útil para OS.
# Uso: ./health_report.sh

#!/usr/bin/env bash
set -euo pipefail

echo "=== Sistema ==="
uname -a
echo

echo "=== Uptime ==="
uptime
echo

echo "=== CPU (top 5 procesos) ==="
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6
echo

echo "=== Memoria ==="
free -h
echo

echo "=== Disco ==="
df -hT | head -n 20
echo

echo "=== Red (puertos escuchando) ==="
ss -tulpen | head -n 25