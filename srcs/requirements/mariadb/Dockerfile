FROM debian:bookworm

RUN apt-get update && apt-get install -y mariadb-server && rm -rf /var/lib/apt/lists/*

RUN sed -i 's/bind-address\s*=\s*127.0.0.1/bind-address = 0.0.0.0/' \
    /etc/mysql/mariadb.conf.d/50-server.cnf

RUN mkdir -p /run/mysqld  && chown -R mysql:mysql /run/mysqld

COPY conf/my.cnf /etc/mysql/conf.d/custom.cnf
COPY tools/setup_db.sh /usr/local/bin/setup_db.sh

RUN chmod +x /usr/local/bin/setup_db.sh

EXPOSE 3306

ENTRYPOINT ["setup_db.sh"]