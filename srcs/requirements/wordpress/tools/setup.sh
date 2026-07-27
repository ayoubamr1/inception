#!/bin/sh

mkdir -p /var/www/html
#sed -i "s/listen = \/run\/php\/php7.4-fpm.dock/listen = 9000/" etc/php/7.4/fpm/pool.d/www.conf
sed -i 's|listen = /run/php/php7.4-fpm.sock|listen = 9000|' /etc/php/7.4/fpm/pool.d/www.conf

cd /var/www/html

curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar
chmod +x wp-cli.phar
mv wp-cli.phar /usr/local/bin/wp
# sleep 10
# until mariadb-admin ping --silent; do
#     echo "Waiting for MariaDB..."
#     sleep 1
# done


until mariadb-admin ping \
    -h"$DB_HOST" \
    -u"$USR_NAME" \
    -p"$USR_PASS" \
    --silent
do
    echo "Waiting for MariaDB..."
    sleep 1
done

if [ ! -f wp-config.php ]; then
wp core download --allow-root

wp config create --dbname=$DB_NAME \
                 --dbuser=$USR_NAME \
                 --dbpass=$USR_PASS \
                 --dbhost=$DB_HOST \
                 --allow-root

wp core install --url=$DOMAINE_NAME \
                --title=$WP_TITLE \
                --admin_user=$WP_ADMIN_USER \
                --admin_email=$WP_ADMIN_EMAIL \
                --admin_password=$WP_ADMIN_PASSWORD \
                --skip-email --allow-root

wp user create $WP_USER $WP_EMAIL \
               --role=author \
               --user_pass=$WP_PASSWORD \
               --allow-root
fi
mkdir -p /run/php
echo "staring wordprss..."
exec /usr/sbin/php-fpm7.4 -F

