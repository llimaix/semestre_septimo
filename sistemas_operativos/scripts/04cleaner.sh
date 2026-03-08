# Función: libera espacio limpiando cache y removiendo dependencias huérfanas.
# Uso: ./apt_cleanup.sh

#!/usr/bin/env bash
set -euo pipefail

sudo apt update
sudo apt autoremove -y
sudo apt autoclean -y
sudo apt clean

echo "Limpieza APT completada."