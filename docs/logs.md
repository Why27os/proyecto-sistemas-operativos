# Logs y registros generados

## 1. Introducción

El proyecto utiliza archivos de registro para almacenar información sobre la ejecución de los scripts, los respaldos de la base de datos y el monitoreo de recursos.

Estos registros permiten comprobar el funcionamiento de las tareas automatizadas y consultar posibles errores.

## 2. Registro de respaldos

Archivo:

`backups/backup.log`

Contiene información sobre los respaldos realizados, incluyendo la fecha, la hora, la ubicación del archivo generado y los mensajes de error cuando ocurre algún problema.

## 3. Registro de cron

Archivo:

`backups/cron.log`

Almacena la salida de las ejecuciones automáticas del script de respaldo programado mediante cron. También permite consultar posibles errores de ejecución.

## 4. Registro del monitor

Archivo:

`/home/warner/monitor_recursos/monitor.log`

Contiene los resultados del monitoreo de CPU, memoria RAM y disco.

También almacena alertas, información de procesos principales, fechas y horas de ejecución y mensajes de finalización.

## 5. Archivos de respaldo

Los respaldos comprimidos se almacenan en:

`backups/`

Utilizan el formato `.sql.gz` y contienen una exportación de la base de datos.

Cada archivo incluye la fecha y hora en su nombre para facilitar su identificación.

## 6. Verificación de los registros

Se utilizaron los siguientes comandos para consultar los archivos:

    ls -lh backups/
    ls -lh ~/monitor_recursos/
    cat backups/backup.log
    cat backups/cron.log
    tail -n 20 ~/monitor_recursos/monitor.log

Las pruebas permitieron comprobar que los archivos de registro y los respaldos se generan correctamente.

## 7. Importancia de los logs

Los registros facilitan la supervisión del servidor, permiten revisar el historial de las tareas automatizadas y ayudan a detectar problemas durante la ejecución de los scripts.
