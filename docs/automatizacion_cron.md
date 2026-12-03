# Automatización de tareas con cron

## 1. Introducción

Se utilizó cron para ejecutar automáticamente tareas de administración del sistema operativo sin necesidad de iniciarlas manualmente.

Se configuraron dos tareas programadas: el respaldo de la base de datos y el monitoreo de recursos.

## 2. Automatización del respaldo

El respaldo de MariaDB se programa mediante el crontab del usuario administrador root.

La tarea se ejecuta todos los días a las 2:00 a. m.

Comando configurado:

    0 2 * * * /home/warner/proyecto-sistemas-operativos/scripts/backup_db.sh >> /home/warner/proyecto-sistemas-operativos/backups/cron.log 2>&1

El resultado de la ejecución y los posibles errores se redirigen al archivo `backups/cron.log`.

Para consultar la programación se utiliza:

    sudo crontab -l

## 3. Automatización del monitor

El monitor de recursos se programa mediante el crontab del usuario warner.

La tarea se ejecuta cada minuto.

Comando configurado:

    * * * * * /home/warner/proyecto-sistemas-operativos/monitor_recursos.sh

Para consultar esta programación se utiliza:

    crontab -l

## 4. Interpretación de la programación

En cron se utilizan cinco campos:

- Minuto.
- Hora.
- Día del mes.
- Mes.
- Día de la semana.

El símbolo `*` significa que la tarea se ejecuta en todos los valores posibles de ese campo.

En el respaldo, `0 2 * * *` indica que se ejecuta a las 2:00 a. m. todos los días.

En el monitor, `* * * * *` indica que se ejecuta cada minuto.

## 5. Verificación

Se comprobó la configuración de ambas tareas mediante `crontab -l` y `sudo crontab -l`.

También se verificó la generación automática de respaldos y los registros del monitor.

## 6. Evidencias

Las capturas de las tareas programadas se encuentran en la carpeta `evidencias/`:

- `cron_respaldo.png`
- `cron_monitor.png`
- `respaldos_generados.png`
- `monitor_log.png`
