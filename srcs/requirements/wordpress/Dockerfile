FROM  debian:bookworm

RUN apt-get update && apt-get install -y \
    curl \
    php \
    php-cli \
    php-fpm \
    php-mysql \
    mariadb-client

COPY  ./tools/setup.sh /tools/setup.sh

WORKDIR  /tools

RUN  chmod +x setup.sh

CMD  ["./setup.sh"]