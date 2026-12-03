# Scripts Bash desarrollados

El proyecto utiliza dos scripts Bash para automatizar tareas de administración del sistema: la creación de respaldos de la base de datos y el monitoreo de los recursos del servidor.

## 1. Script de respaldos de MariaDB

Archivo: `scripts/backup_db.sh`

### Objetivo

Realizar una copia de seguridad de la base de datos `proyecto_sistemas_operativos`, comprimirla y almacenarla en la carpeta `backups/`.

### Funcionamiento

1. Se utiliza `#!/bin/bash` para indicar que el script se ejecuta mediante Bash.
2. `set -o pipefail` permite detectar errores en los comandos conectados mediante tuberías.
3. Se definen el nombre de la base de datos, el directorio de respaldos y el archivo de registro.
4. Se obtiene la fecha y hora para generar un nombre único para cada respaldo.
5. `mkdir -p` crea la carpeta de respaldos si todavía no existe.
6. `mariadb-dump` genera una copia de la base de datos.
7. `gzip` comprime el archivo SQL para reducir su tamaño.
8. Si el respaldo termina correctamente, se registra el resultado en `backup.log`.
9. Si ocurre un error, se registra la falla, se elimina el archivo incompleto y el script finaliza con código de error.

### Comandos importantes

- `mariadb-dump`: exporta la estructura y los datos de la base de datos.
- `gzip`: comprime el respaldo.
- `date`: obtiene la fecha y hora actual.
- `mkdir -p`: crea el directorio si no existe.
- `rm -f`: elimina el archivo incompleto en caso de error.
- `echo`: muestra o escribe mensajes en el registro.

### Ubicación de los respaldos

Los archivos se guardan en:

`backups/`

El nombre utiliza el formato:

`backup_proyecto_sistemas_operativos_AAAA-MM-DD_HH-MM-SS.sql.gz`

### Registro de actividad

Los resultados se almacenan en:

`backups/backup.log`

## 2. Script de monitoreo de recursos

Archivo: `monitor_recursos.sh`

### Objetivo

Supervisar el consumo de recursos del sistema operativo y registrar alertas cuando se superan los límites establecidos.

### Recursos supervisados

- CPU: límite del 80 %.
- RAM: límite del 80 %.
- Disco: límite del 90 %.

### Funcionamiento general

El script obtiene los porcentajes de utilización de CPU, memoria RAM y disco. Compara los valores obtenidos con los límites definidos.

Cuando un recurso supera su límite, registra una alerta con la fecha y hora.

En las alertas de CPU y RAM también se identifica el proceso con mayor consumo del recurso correspondiente.

Para el disco se muestran los directorios que más espacio ocupan y una lista de procesos activos como información adicional para el diagnóstico.

### Herramientas utilizadas

- `mpstat`: obtiene información de utilización de CPU.
- `free`: consulta el uso de memoria RAM.
- `df`: consulta el espacio utilizado en el sistema de archivos.
- `ps`: muestra información de los procesos activos.
- `du`: permite identificar los directorios que más espacio ocupan.
- `awk`, `sed`, `sort` y `head`: ayudan a procesar y organizar la información.

### Registro de actividad

El registro del monitor se guarda en:

`/home/warner/monitor_recursos/monitor.log`

## 3. Importancia de los scripts

Los scripts permiten automatizar tareas administrativas del servidor.

El respaldo ayuda a proteger la información de la base de datos, mientras que el monitor permite detectar consumos elevados de recursos y generar registros para facilitar el diagnóstico.
