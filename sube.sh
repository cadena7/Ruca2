#!/usr/bin/env bash
# Copia este proyecto a la Raspberry Pi.
# Desde la carpeta superior: bash Ruca/sube.sh
# Desde el proyecto:         ./sube.sh
set -euo pipefail

SERVIDOR="pi@192.168.0.34"
DESTINO="/home/pi/Documents"
PROYECTO="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

for comando in scp; do
    if ! command -v "$comando" >/dev/null 2>&1; then
        echo "Falta el comando requerido: $comando" >&2
        exit 1
    fi
done

echo "Copiando $PROYECTO a $SERVIDOR:$DESTINO/Ruca ..."
# Los archivos existentes con el mismo nombre se sobrescriben.
# Si scp falla (por ejemplo, por una SD de solo lectura), el script se detiene.
scp -r "$PROYECTO" "$SERVIDOR:$DESTINO/"

echo "Copia completada."
