#!/bin/bash

mysqladmin ping -h mariadb --silent --wait=30 --connect-timeout=2

cd /var/www/html

if ! wp core is-installed --allow-root 2>/dev/null; then
    wp core download \
        --force --allow-root

    wp config create \
        --dbname=${MYSQL_DATABASE} --dbuser=${MYSQL_USER} --dbpass=${DB_PASS} \
        --dbhost=mariadb --path=/var/www/html --allow-root

    wp core install \
        --url=https://${DOMAIN_NAME} --title="inception" --admin_user=$WP_ADMIN_USER \
        --admin_password=$(cat /run/secrets/credentials) --admin_email=$WP_ADMIN_EMAIL \
        --skip-email --allow-root

    wp user create $WP_USER $WP_USER_EMAIL \
        --user_pass=$(cat /run/secrets/credentials) --role=author --allow-root
fi
exec php-fpm8.2 -F