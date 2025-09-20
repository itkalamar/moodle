# Use an official PHP runtime as a parent image
FROM php:8.2-apache

# Set the working directory in the container
WORKDIR /var/www/html

# Copy your PHP application code into the container
COPY ./public .

COPY php.ini /usr/local/etc/php/conf.d/custom.ini

RUN mkdir /var/www/moodledata
RUN chmod 777 /var/www/moodledata


# Install PHP extensions and other dependencies
RUN apt-get update && apt-get install -y libpng-dev nano libzip-dev libc-client-dev libkrb5-dev libicu-dev libxml2-dev

RUN docker-php-ext-configure imap --with-kerberos --with-imap-ssl
RUN docker-php-ext-install pdo pdo_mysql gd mysqli exif zip calendar imap

RUN docker-php-ext-install  intl
RUN docker-php-ext-install  soap

# Expose the port Apache listens on
EXPOSE 80

# Start Apache when the container runs
CMD ["apache2-foreground"]