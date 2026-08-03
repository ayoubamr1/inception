FROM debian:bookworm

RUN apt-get update && apt-get install -y mariadb-server

COPY ./tools /tools/

COPY /conf/50-server.cnf /etc/mysql/mariadb.conf.d/50-server.cnf

WORKDIR /tools

RUN chmod +x script.sh

CMD ["./script.sh"]
