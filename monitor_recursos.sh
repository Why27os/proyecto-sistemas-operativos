
#!/bin/bash

# ==========================================
# MONITOR DE RECURSOS DEL SISTEMA
# Proyecto de Sistemas Operativos
# ==========================================

# Archivo donde se guardaran los registros
LOG="$HOME/monitor_recursos/monitor.log"

# Limites de uso
CPU_LIMITE=80
RAM_LIMITE=80
DISCO_LIMITE=90

# Fecha y hora actual
fecha=$(date '+%Y-%m-%d %H:%M:%S')

# Crear carpeta si no existe
mkdir -p "$(dirname "$LOG")"

# ==========================================
# 1. MONITOREAR CPU
# ==========================================

CPU=$(LC_ALL=C mpstat 1 1 | awk '/Average/ && $NF ~ /^[0-9.]+$/ {print 100-$NF}')

echo "[$fecha] Uso de CPU: ${CPU}%" >> "$LOG"

if (( $(echo "$CPU > $CPU_LIMITE" | bc -l) )); then
    echo "[$fecha] ALERTA: CPU supera el 80%" >> "$LOG"
fi

# ==========================================
# 2. MONITOREAR MEMORIA RAM
# ==========================================

RAM=$(free | awk '/Mem:/ {printf "%.2f", ($3/$2)*100}')

echo "[$fecha] Uso de RAM: ${RAM}%" >> "$LOG"

if (( $(echo "$RAM > $RAM_LIMITE" | bc -l) )); then
    echo "[$fecha] ALERTA: RAM supera el 80%" >> "$LOG"
fi

# ==========================================
# 3. MONITOREAR DISCO
# ==========================================

DISCO=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

echo "[$fecha] Uso de disco: ${DISCO}%" >> "$LOG"

if (( DISCO > DISCO_LIMITE )); then
    echo "[$fecha] ALERTA: Disco supera el 90%" >> "$LOG"
fi

# ==========================================
# 4. IDENTIFICAR PROCESOS
# ==========================================

echo "[$fecha] Procesos principales:" >> "$LOG"

ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6 >> "$LOG"

# ==========================================
# 5. FINALIZACION
# ==========================================

echo "[$fecha] Monitor ejecutado correctamente" >> "$LOG"
echo "------------------------------------------" >> "$LOG"
# Obtener el uso de CPU
CPU=$(LC_ALL=C mpstat 1 1 | awk '/Average/ && $NF ~ /^[0-9.]+$/ {print 100-$NF}')#!/bin/bash

# Monitor de recursos del sistema

# Archivo donde se guardaran los registros
LOG="$HOME/monitor_recursos/monitor.log"

# Limites para generar alertas
CPU_LIMITE=80
RAM_LIMITE=80
DISCO_LIMITE=90

# Obtener fecha y hora actual
fecha=$(date '+%Y-%m-%d %H:%M:%S')
