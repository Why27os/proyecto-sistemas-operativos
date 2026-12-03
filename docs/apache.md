# Configuración del servidor web Apache

## 1. Instalación de Apache

Se utilizó Ubuntu mediante WSL2 como entorno Linux.

Para instalar Apache se ejecutaron los siguientes comandos:

    sudo apt update
    sudo apt install apache2 -y

Para comprobar que el servicio estuviera funcionando:

    sudo service apache2 status

## 2. Creación de los sitios web

Se crearon dos directorios independientes para alojar los sitios:

- `/var/www/empresa.local/`
- `/var/www/curso.local/`

Cada directorio contiene sus propios archivos `index.html` y `style.css`.

## 3. Configuración de Virtual Hosts

Se crearon dos archivos de configuración en:

`/etc/apache2/sites-available/`

### Sitio empresa.local

Archivo: `empresa.local.conf`

    <VirtualHost *:80>
        ServerName empresa.local
        DocumentRoot /var/www/empresa.local

        <Directory /var/www/empresa.local>
            AllowOverride All
            Require all granted
        </Directory>

        ErrorLog ${APACHE_LOG_DIR}/empresa_error.log
        CustomLog ${APACHE_LOG_DIR}/empresa_access.log combined
    </VirtualHost>

### Sitio curso.local

Archivo: `curso.local.conf`

    <VirtualHost *:80>
        ServerName curso.local
        DocumentRoot /var/www/curso.local

        <Directory /var/www/curso.local>
            AllowOverride All
            Require all granted
        </Directory>

        ErrorLog ${APACHE_LOG_DIR}/curso_error.log
        CustomLog ${APACHE_LOG_DIR}/curso_access.log combined
    </VirtualHost>

## 4. Habilitación de los sitios

Se habilitaron los dos Virtual Hosts mediante:

    sudo a2ensite empresa.local.conf
    sudo a2ensite curso.local.conf

Se verificó la configuración:

    sudo apache2ctl configtest

Y se recargó Apache:

    sudo systemctl reload apache2

## 5. Configuración de los dominios locales

En el archivo `hosts` de Windows se agregaron las siguientes entradas, utilizando la dirección IP de WSL:

    172.17.60.144 empresa.local
    172.17.60.144 curso.local

Esto permite que Windows resuelva los dominios locales hacia el servidor Apache.

## 6. Pruebas de funcionamiento

Se comprobó la configuración de los Virtual Hosts con:

    sudo apache2ctl -S

También se verificó la respuesta HTTP de cada sitio:

    curl -I -H "Host: empresa.local" http://localhost
    curl -I -H "Host: curso.local" http://localhost

Ambos sitios respondieron con el código HTTP 200 OK y se verificó su funcionamiento desde el navegador.

## 7. Evidencias

Las capturas de los dos sitios y de la configuración de Virtual Hosts se encuentran en `evidencias/`:

- `empresa.png`
- `curso.png`
- `virtual_hosts.png`
