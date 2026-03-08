# Función: menú con opciones (info del sistema, procesos, espacio en disco, servicios, logs).
# chmod +x mini-admin.sh
# ./mini-admin.sh

#!/usr/bin/env bash
set -euo pipefail

pause() { read -r -p "Enter para continuar..."; }

show_menu() {
  clear
  echo "==== Mini Admin Ubuntu (Shell) ===="
  echo "1) Info del sistema"
  echo "2) Top procesos (CPU)"
  echo "3) Espacio en disco"
  echo "4) Estado de un servicio (systemd)"
  echo "5) Ver logs de un servicio (journalctl)"
  echo "0) Salir"
  echo "==================================="
}

while true; do
  show_menu
  read -r -p "Elige una opción: " opt

  case "$opt" in
    1)
      echo
      uname -a
      echo
      cat /etc/os-release
      echo
      uptime
      pause
      ;;
    2)
      echo
      ps -eo pid,user,comm,%cpu,%mem --sort=-%cpu | head -n 15
      pause
      ;;
    3)
      echo
      df -hT
      echo
      du -sh "$HOME"/* 2>/dev/null | sort -h | tail -n 15
      pause
      ;;
    4)
      read -r -p "Servicio (ej: ssh, nginx): " svc
      echo
      systemctl status "$svc" --no-pager || true
      pause
      ;;
    5)
      read -r -p "Servicio (ej: ssh, nginx): " svc
      read -r -p "Cuántas líneas (ej: 50): " n
      n="${n:-50}"
      echo
      journalctl -u "$svc" -n "$n" --no-pager || true
      pause
      ;;
    0)
      echo "Saliendo..."
      exit 0
      ;;
    *)
      echo "Opción inválida."
      pause
      ;;
  esac
done