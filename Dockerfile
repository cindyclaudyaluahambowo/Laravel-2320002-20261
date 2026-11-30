# Laravel Dockerfile for Render.com
FROM php:8.3-fpm-alpine

# Install system dependencies
RUN apk add --no-cache \
    nginx \
    supervisor \
    curl \
    libpng-dev \
    libzip-dev \
    zip \
    unzip \
    postgresql-dev

# Install PHP extensions
RUN docker-php-ext-install pdo pdo_mysql pdo_pgsql pgsql gd zip

# Install Composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# Set working directory
WORKDIR /var/www/html

# Copy application files
COPY . .

# Install dependencies
RUN composer install --no-dev --optimize-autoloader --prefer-dist --no-interaction

# Set permissions
RUN chown -R www-data:www-data /var/www/html/storage /var/www/html/bootstrap/cache

# Copy nginx config
RUN echo 'server { \
    listen 8080; \
    root /var/www/html/public; \
    index index.php; \
    location / { \
        try_files $uri $uri/ /index.php?$query_string; \
    } \
    location ~ \.php$ { \
        fastcgi_pass 127.0.0.1:9000; \
        fastcgi_index index.php; \
        fastcgi_param SCRIPT_FILENAME $document_root$fastcgi_script_name; \
        include fastcgi_params; \
    } \
}' > /etc/nginx/http.d/default.conf

# Copy supervisor config
RUN echo '[supervisord] \
nodaemon=true \
\n\n\
[program:php-fpm] \
command=php-fpm \
autostart=true \
autorestart=true \
\n\n\
[program:nginx] \
command=nginx -g "daemon off;" \
autostart=true \
autorestart=true \
' > /etc/supervisord.conf

# Run migrations and start services
CMD php artisan migrate --force && \
    php artisan db:seed --force && \
    supervisord -c /etc/supervisord.conf

EXPOSE 8080
