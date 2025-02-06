FROM php:8.3.11-fpm

# Update package list and install required libraries
RUN apt-get update && apt-get install -y \
    supervisor \
    libpq-dev \
    && docker-php-ext-install pdo_pgsql \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Create the www user and group
RUN groupadd -g 1000 www && useradd -u 1000 -ms /bin/bash -g www www

# Create directories for Supervisor configuration and logs
RUN mkdir -p /var/log/supervisor && chown -R www:www /var/log/supervisor

# Set working directory
WORKDIR /var/www/html

# Copy application code
COPY --chown=www:www . /var/www/html

# Optionally copy specific process configuration files
COPY ./php/supervisord.conf /etc/supervisor/conf.d/supervisord.conf

# Default command to run Supervisor
CMD ["/usr/bin/supervisord", "-n", "-c", "/etc/supervisor/supervisord.conf"]
