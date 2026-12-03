# Sistema de monitoreo de recursos

## 1. Objetivo

El proyecto incorpora un script Bash para supervisar los recursos del sistema operativo y registrar información sobre su utilización.

El script permite detectar niveles elevados de consumo de CPU, memoria RAM y espacio en disco.

## 2. Recursos supervisados

Se establecieron los siguientes límites:

- CPU: 80 %.
- Memoria RAM: 80 %.
- Disco: 90 %.

## 3. Monitoreo de CPU

Se utiliza la herramienta `mpstat` para obtener el porcentaje de utilización del procesador.

El script calcula el uso de CPU a partir del porcentaje de tiempo de inactividad.

Si el consumo supera el 80 %, se genera una alerta en el archivo de registro y se identifica el proceso con mayor consumo de CPU.

Para identificarlo se utiliza el comando `ps`.

## 4. Monitoreo de memoria RAM

Se utiliza el comando `free` para consultar la memoria utilizada y total.

El porcentaje de utilización se calcula dividiendo la memoria utilizada entre la memoria total.

Si el consumo supera el 80 %, se registra una alerta y se identifica el proceso con mayor consumo de RAM.

## 5. Monitoreo de disco

Se utiliza el comando `df` para consultar el porcentaje de espacio utilizado en el sistema de archivos raíz `/`.

Si el uso supera el 90 %, el script registra una alerta.

También utiliza `du` para mostrar los directorios que más espacio ocupan y `ps` para mostrar información de los procesos activos como apoyo al diagnóstico.

## 6. Identificación de procesos

El comando `ps` permite consultar los procesos activos, sus identificadores PID y sus porcentajes de consumo de CPU y memoria.

El script registra los principales procesos ordenados por consumo de CPU.

## 7. Registro de actividad

Los resultados del monitoreo se guardan en:

`/home/warner/monitor_recursos/monitor.log`

El registro incluye:

- Fecha y hora de ejecución.
- Porcentaje de uso de CPU.
- Porcentaje de uso de RAM.
- Porcentaje de uso de disco.
- Alertas cuando se superan los límites.
- Información de los procesos principales.
- Mensaje de finalización de cada ejecución.

## 8. Automatización

El script se ejecuta automáticamente cada minuto mediante cron.

La programación se encuentra en el crontab del usuario `warner`:

    * * * * * /home/warner/proyecto-sistemas-operativos/monitor_recursos.sh

## 9. Herramientas utilizadas

- `mpstat`: consulta el uso del procesador.
- `free`: consulta el uso de memoria RAM.
- `df`: consulta el espacio utilizado en disco.
- `du`: identifica directorios que ocupan espacio.
- `ps`: consulta los procesos activos.
- `awk`, `sed`, `sort` y `head`: procesan y organizan los resultados.
- `bc`: permite realizar comparaciones numéricas.

## 10. Evidencias

Las capturas relacionadas con el monitoreo se encuentran en `evidencias/`:

- `cron_monitor.png`
- `monitor_log.png`
