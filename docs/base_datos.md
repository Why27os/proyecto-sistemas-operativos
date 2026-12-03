# Instalación y configuración de la base de datos MariaDB

## 1. Instalación de MariaDB

Se utilizó MariaDB como sistema gestor de bases de datos.

Para actualizar los paquetes e instalar MariaDB se ejecutaron los siguientes comandos:

    sudo apt update
    sudo apt install mariadb-server mariadb-client -y

Para comprobar que el servicio estuviera activo:

    sudo service mariadb status

## 2. Creación de la base de datos

Se creó una base de datos llamada:

    proyecto_sistemas_operativos

Esta base de datos permite almacenar información relacionada con los servidores, los servicios y sus registros.

## 3. Creación de las tablas

Se crearon tres tablas relacionadas entre sí:

### Tabla servidores

Almacena información de los servidores administrados.

Campos:
- id: identificador principal.
- nombre: nombre del servidor.
- sistema_operativo: sistema operativo instalado.
- direccion_ip: dirección IP del servidor.

### Tabla servicios

Almacena los servicios instalados en cada servidor.

Campos:
- id: identificador principal.
- nombre: nombre del servicio.
- estado: estado actual del servicio.
- servidor_id: referencia al servidor correspondiente.

### Tabla registros

Almacena información sobre eventos y actividades de los servidores.

Campos:
- id: identificador principal.
- tipo: tipo de registro.
- descripcion: descripción del evento.
- fecha: fecha y hora del registro.
- servidor_id: referencia al servidor correspondiente.

Las tablas servicios y registros se relacionan con servidores mediante claves foráneas.

## 4. Datos de prueba

Se insertaron datos para comprobar el funcionamiento de la base de datos:

- Un servidor principal con Ubuntu 26.04.
- Dos servicios: Apache y MariaDB.
- Tres registros relacionados con la instalación y funcionamiento del servidor y sus servicios.

## 5. Exportación de la base de datos

Se realizó una exportación de la base de datos mediante:

    sudo mariadb-dump proyecto_sistemas_operativos > database/proyecto_sistemas_operativos.sql

El archivo SQL se encuentra en la carpeta `database/` del repositorio y contiene la estructura de las tablas y sus datos.

## 6. Pruebas de funcionamiento

Se verificó la existencia de la base de datos y sus tablas mediante:

    sudo mariadb
    SHOW DATABASES;
    USE proyecto_sistemas_operativos;
    SHOW TABLES;

También se realizaron consultas SELECT para comprobar que los datos de prueba estuvieran almacenados correctamente.

## 7. Evidencias

Las capturas relacionadas con MariaDB se encuentran en la carpeta `evidencias/`:

- `base_datos.png`
- `tablas_mariadb.png`
- `datos_tablas.png`
