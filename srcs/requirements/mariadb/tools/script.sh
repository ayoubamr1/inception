# #!/bin/bash

# cp ./50-server.cnf /etc/mysql/mariadb.conf.d/50-server.cnf

# # if [ ! -d "/var/lib/mysql/$DB_NAME" ]; then

#     service mariadb start

#     echo "Initializing database..."
#     mariadb -e "CREATE DATABASE IF NOT EXISTS ${$DB_NAME};"

#     mariadb -e "CREATE USER IF NOT EXISTS '${$USR_NAME}'@'%' IDENTIFIED BY '${$USR_PASS}';"

#     mariadb -e "GRANT ALL PRIVILEGES ON ${$DB_NAME}.* TO '${$USR_NAME}'@'%';"

#     mariadb -e "FLUSH PRIVILEGES;"
     
#     mariadb -e "ALTER USER 'root'@'localhost' IDENTIFIED BY ${ROOT_PASS};"

#     mysqladmin -u root -p$ROOT_PASS shutdown

# # fi
# exec mysqld_safe --user=mysql



#!/bin/bash

cp ./conf/50-server.cnf /etc/mysql/mariadb.conf.d/50-server.cnf

# if [ ! -d "/var/lib/mysql/$DB_NAME" ]; then

    service mariadb start

    echo "Initializing database..."
    mariadb -e "CREATE DATABASE IF NOT EXISTS \`$DB_NAME\`;"

    mariadb -e "CREATE USER IF NOT EXISTS \`$USR_NAME\`@'%' IDENTIFIED BY '$USR_PASS';"

    mariadb -e "GRANT ALL PRIVILEGES ON \`$DB_NAME\`.* TO \`$USR_NAME\`@'%';"

    mariadb -e "FLUSH PRIVILEGES;"
     
    mariadb -e "ALTER USER 'root'@'localhost' IDENTIFIED BY '$ROOT_PASS';"

    mysqladmin -u root -p$ROOT_PASS shutdown

    # until mariadb-admin ping --silent; do
    #     echo "Waiting for MariaDB..."
    #     sleep 1
    # done

# fi
exec mysqld_safe --user=mysql