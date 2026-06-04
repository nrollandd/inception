FROM debian:bookworm

RUN apt-get update && apt-get install -y mariadb-server && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /run/mysqld  && chown -R mysql:mysql /run/mysqld

COPY conf/my.cnf /etc/mysql/conf.d/custom.cnf
COPY tools/setup_db.sh /usr/local/bin/setup_db.sh

RUN chmod +x /usr/local/bin/setup_db.sh

EXPOSE 3306

ENTRYPOINT ["setup_db.sh"]