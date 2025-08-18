# Usa una imagen base con PHP y Apache
FROM php:8.2-apache

# Instala dependencias del sistema y extensiones de PHP
RUN apt-get update && apt-get install -y \
    libsqlite3-dev zip unzip git curl \
    && docker-php-ext-install pdo pdo_sqlite

# Copia Composer del contenedor oficial
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# Copia los archivos del proyecto al contenedor
COPY . /var/www/html

# Copia el archivo de configuración de Apache personalizado
COPY ./000-default.conf /etc/apache2/sites-available/000-default.conf

# Habilita el módulo de reescritura de Apache
RUN a2enmod rewrite

# Establece los permisos correctos para la aplicación
RUN chown -R www-data:www-data /var/www/html

# Expone el puerto por el que Apache escuchará
EXPOSE 80

# El comando de inicio predeterminado de la imagen de Apache es suficiente
# para iniciar el servidor.