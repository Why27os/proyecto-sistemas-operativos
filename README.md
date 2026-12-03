
# Proyecto de Sistemas Operativos

## Descripción general

Este proyecto consiste en la configuración y administración de un entorno Linux utilizando Ubuntu mediante WSL. Se implementó un servidor web Apache con dos sitios independientes, una base de datos MariaDB, un sistema de respaldos automáticos y un monitor de recursos desarrollado en Bash.

El objetivo es aplicar conocimientos de administración de sistemas operativos, servicios, automatización y monitoreo.

## 1. Arquitectura del sistema

El proyecto utiliza los siguientes componentes:

- Sistema operativo: Ubuntu 26.04.1 LTS mediante WSL2.
- Servidor web: Apache 2.4.66.
- Base de datos: MariaDB 11.8.6.
- Lenguaje de scripts: Bash.
- Automatización: Cron.
- Sistema anfitrión: Windows.

La arquitectura permite ejecutar servicios Linux desde Windows y acceder a los sitios web mediante dominios locales.

## 2. Configuración del servidor web

Se instaló y configuró Apache para alojar dos sitios web independientes.

Los sitios utilizan el puerto 80 y cuentan con sus propios archivos HTML y CSS.

Directorios utilizados:

- `/var/www/empresa.local/`
- `/var/www/curso.local/`

Para comprobar el funcionamiento del servidor se utilizó:

```bash
sudo service apache2 status
```

También se verificó la configuración con:

```bash
sudo apache2ctl -S
```

## 3. Configuración de dominios

Se configuraron dos dominios locales:

- empresa.local
- curso.local

Cada dominio utiliza un archivo Virtual Host independiente:

- `/etc/apache2/sites-available/empresa.local.conf`
- `/etc/apache2/sites-available/curso.local.conf`

Se configuró el archivo hosts de Windows para relacionar ambos dominios con la dirección IP de Ubuntu.

Los dominios permiten acceder a cada sitio desde el navegador sin utilizar directamente la dirección IP.

## 4. Instalación de base de datos

Se instaló MariaDB para administrar la información del proyecto.

Se creó la base de datos:

`proyecto_sistemas_operativos`

Se desarrollaron tres tablas:

- servidores
- servicios
- registros

Las tablas utilizan claves primarias y relaciones mediante claves foráneas.

Se insertaron datos de prueba para comprobar su funcionamiento.

También se realizó una exportación de la base de datos en:

`database/proyecto_sistemas_operativos.sql`

## 5. Scripts Bash desarrollados

Se desarrollaron dos scripts principales.

### Script de respaldos

Archivo: `scripts/backup_db.sh`

Este script permite:

- Crear la carpeta de respaldos si no existe.
- Exportar la base de datos MariaDB.
- Comprimir el respaldo utilizando gzip.
- Generar archivos con fecha y hora.
- Registrar el resultado de cada ejecución en un archivo de log.

### Monitor de recursos

Archivo: `monitor_recursos.sh`

Este script supervisa los siguientes recursos:

- CPU: límite del 80%.
- Memoria RAM: límite del 80%.
- Disco: límite del 90%.

Cuando se superan los límites, registra alertas con fecha y hora. También identifica los procesos de mayor consumo de CPU y RAM mediante sus PID.

En las alertas de disco identifica los directorios que más espacio ocupan y muestra procesos activos como información adicional para el diagnóstico.

## 6. Automatización con cron

Se utilizó Cron para ejecutar automáticamente los scripts.

### Respaldo automático

El respaldo de la base de datos está programado diariamente a las 2:00 a. m.

```bash
0 2 * * * /home/warner/proyecto-sistemas-operativos/scripts/backup_db.sh >> /home/warner/proyecto-sistemas-operativos/backups/cron.log 2>&1
```

### Monitor automático

El monitor de recursos está programado para ejecutarse cada minuto.

```bash
* * * * * /home/warner/proyecto-sistemas-operativos/monitor_recursos.sh
```

Para consultar las tareas programadas se utiliza:

```bash
crontab -l
sudo crontab -l
```

## 7. Sistema de monitoreo

El monitor permite supervisar el uso de CPU, memoria RAM y disco.

Se utilizan herramientas de Linux como:

- `mpstat`: consulta el uso del procesador.
- `free`: consulta el uso de memoria.
- `df`: consulta el espacio utilizado en disco.
- `ps`: identifica los procesos activos.

Las alertas se almacenan en:

`/home/warner/monitor_recursos/monitor.log`

## 8. Logs generados

El proyecto utiliza archivos de registro para conservar información sobre la ejecución de los scripts.

Los principales archivos son:

- `backups/backup.log`: registra los resultados de los respaldos.
- `backups/cron.log`: registra la salida de las ejecuciones automáticas del respaldo.
- `/home/warner/monitor_recursos/monitor.log`: registra la actividad y las alertas del monitor.

Estos registros permiten comprobar el funcionamiento de los procesos automatizados.

## 9. Evidencias (capturas)

Las siguientes capturas de pantalla demuestran:

- Instalación y funcionamiento de Ubuntu.
- Estado del servidor Apache.
- Configuración de los Virtual Hosts.
- Funcionamiento de empresa.local y curso.local.
- Base de datos y sus tres tablas.
- Ejecución del script de respaldos.
- Archivos de respaldo generados.
- Programación de tareas mediante Cron.
- Ejecución del monitor de recursos.
- Registros y alertas generadas.

Las evidencias se almacenarán en la carpeta `evidencias/`.

## 10. Conclusiones

El desarrollo de este proyecto permitió aplicar conocimientos relacionados con la administración de sistemas operativos Linux, configuración de servidores web, gestión de bases de datos y automatización de tareas.

También permitió comprender la importancia de realizar respaldos periódicos, supervisar los recursos del sistema y mantener registros que faciliten la identificación de posibles problemas.

Finalmente, el trabajo colaborativo mediante GitHub permitió compartir archivos y mantener un historial de los cambios realizados por los integrantes del equipo.

## Documentación técnica

Para consultar los detalles de instalación, configuración y funcionamiento de cada componente, se incluyen los siguientes documentos:

1. [Configuración de Apache y Virtual Hosts](docs/apache.md)
2. [Instalación y configuración de MariaDB](docs/base_datos.md)
3. [Scripts Bash de respaldo y monitoreo](docs/scripts_bash.md)
4. [Automatización de tareas con cron](docs/automatizacion_cron.md)
5. [Sistema de monitoreo de recursos](docs/monitoreo.md)
6. [Logs y registros generados](docs/logs.md)
7. [Documentación de evidencias](docs/evidencias.md)

Las capturas de pantalla se encuentran en la carpeta [evidencias](evidencias/).
