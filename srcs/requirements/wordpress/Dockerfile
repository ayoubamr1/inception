FROM  debian:bullseye

Run apt-get update && apt-get install -y \
    curl \
    php \
    php-cli \
    php-fpm \
    php-mysql \
    mariadb-client

# curl php php-fpm php-mysql mariadb-client

COPY  ./tools/setup.sh /tools/setup.sh
#  or /tmp , test it.

WORKDIR  /tools

Run  chmod +x setup.sh

CMD  ./setup.sh