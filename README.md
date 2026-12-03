
# Monitor de recursos del sistema

## Descripción
Este proyecto consiste en un monitor de recursos desarrollado en Bash para Ubuntu mediante WSL.

Su función es supervisar el uso de CPU, memoria RAM y espacio en disco, generando alertas cuando se superan los límites establecidos.

## Requisitos
- Ubuntu mediante WSL.
- Bash.
- sysstat (mpstat).
- bc.
- cron.

## Archivos del proyecto
- monitor_recursos.sh: script principal del monitor.
- monitor.log: archivo donde se guardan los registros.
- README.md: documentación del proyecto.

## Límites establecidos
- CPU: 80%.
- RAM: 80%.
- Disco: 90%.

## Información registrada
El monitor registra:
- Fecha y hora.
- Porcentaje de CPU.
- Porcentaje de RAM.
- Porcentaje de disco.
- Procesos principales y sus PID.
- Alertas cuando se superan los límites.

## Ejecución manual

```bash
./monitor_recursos.sh
```

## Ejecución automática

El monitor utiliza cron para ejecutarse cada minuto.

```bash
* * * * * /home/romero/monitor_recursos/monitor_recursos.sh
```

## Autor
Proyecto universitario de Sistemas Operativos.
