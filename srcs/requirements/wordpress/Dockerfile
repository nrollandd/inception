FROM debian:bookworm

RUN apt-get update
RUN apt-get install -y curl php php8.2-fpm php-mysql php-gd php-curl php-zip php-mbstring php-xml php-igbinary sendmail php-dev php-pear php-intl php-imagick php-cli libjpeg-dev libpng-dev libwebp-dev libfreetype6-dev libmagickwand-dev && apt install -y default-mysql-client

RUN curl -o /usr/local/bin/wp https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar \
    && chmod +x /usr/local/bin/wp

RUN mkdir -p /var/www/html

COPY conf/www.conf /etc/php/8.2/fpm/pool.d/www.conf
COPY tools/setup_wp.sh /usr/local/bin/setup_wp.sh

RUN chmod +x /usr/local/bin/setup_wp.sh

EXPOSE 9000

ENTRYPOINT ["setup_wp.sh"]