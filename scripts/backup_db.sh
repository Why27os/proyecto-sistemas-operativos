#!/bin/bash
set -o pipefail

# Configuracion
DB_NAME="proyecto_sistemas_operativos"
BACKUP_DIR="/home/warner/proyecto-sistemas-operativos/backups"
LOG_FILE="/home/warner/proyecto-sistemas-operativos/backups/backup.log"
FECHA=$(date +"%Y-%m-%d_%H-%M-%S")

# Crear carpeta si no existe
mkdir -p "$BACKUP_DIR"

# Nombre del archivo
ARCHIVO="$BACKUP_DIR/backup_${DB_NAME}_${FECHA}.sql.gz"

# Realizar respaldo y comprimirlo
if sudo mariadb-dump "$DB_NAME" | gzip > "$ARCHIVO"; then
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] Respaldo exitoso: $ARCHIVO" >> "$LOG_FILE"
    echo "Respaldo creado correctamente: $ARCHIVO"
else
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] ERROR al realizar respaldo" >> "$LOG_FILE"
    rm -f "$ARCHIVO"
    echo "Error al realizar el respaldo."
    exit 1
fi
