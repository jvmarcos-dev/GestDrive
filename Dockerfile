FROM php:8.3-apache

# 1. Instalar la extensión mysqli para hablar con MySQL
RUN docker-php-ext-install mysqli

# 2. Copiar el proyecto a la carpeta pública de Apache (respetando .dockerignore)
COPY . /var/www/html/

# 3. Generar ficheros/conexion.php leyendo variables de entorno
RUN cat <<'PHP' > /var/www/html/ficheros/conexion.php
<?php
$servidor   = getenv('DB_HOST') ?: 'db';
$usuario    = getenv('DB_USER') ?: 'gestdrive_user';
$contraseña = getenv('DB_PASS') ?: '';
$schema     = getenv('DB_NAME') ?: 'juanvalentin_gestdrive';
try {
    $conexion = new mysqli($servidor, $usuario, $contraseña, $schema);
    $conexion->set_charset("utf8mb4");
} catch (Exception $e) {
}
PHP

# 4. Dar permisos de escritura a Apache (www-data) en imagenes/usuarios
RUN chown -R www-data:www-data /var/www/html/imagenes/usuarios \
    && chmod -R 775 /var/www/html/imagenes/usuarios