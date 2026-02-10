FROM php:8.4-fpm

ARG USER_ID
ARG GROUP_ID

RUN apt-get update && apt-get install -y --no-install-recommends \
    git unzip curl ca-certificates \
    libpq-dev libzip-dev libicu-dev zlib1g-dev \
    libjpeg-dev libpng-dev libfreetype6-dev libxml2-dev \
    libssl-dev pkg-config libmagickwand-dev librabbitmq-dev \
    build-essential \
    && pecl install redis amqp xdebug \
    && docker-php-ext-install intl pdo pdo_pgsql zip opcache bcmath xmlreader simplexml \
    && docker-php-ext-enable opcache redis amqp xdebug \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

COPY php.ini /usr/local/etc/php/conf.d/zzzzz-custom.ini
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

RUN groupadd -g ${GROUP_ID} dev && \
    useradd -u ${USER_ID} -g dev -m dev && \
    chown -R dev:dev /var/www/html

USER dev
WORKDIR /var/www/html
