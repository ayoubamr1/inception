# #!/bin/bash
# set -e  # Exit immediately if any command fails

# # -----------------------------------------------------------------
# # 1. Start MariaDB in the background so we can configure it
# # -----------------------------------------------------------------
# echo "Starting MariaDB..."
# service mariadb start

# # Instead of blindly sleeping, wait until MariaDB actually responds.
# # This avoids race conditions where the DB isn't ready yet.
# # echo "Waiting for MariaDB to be ready..."
# # until mysqladmin ping --silent; do
# #     sleep 1
# # done
# # echo "MariaDB is up."
# sleep 5

# echo "Creating database '${DATABASE_NAME}' (if it doesn't exist)..."
# mysql -e "CREATE DATABASE IF NOT EXISTS \`${DATABASE_NAME}\`;"

# echo "Creating application user '${WP_ADMIN_USER}' (if it doesn't exist)..."
# mysql -e "CREATE USER IF NOT EXISTS \`${DB_USER}\`@'%' IDENTIFIED BY '${DB_PASSWORD}';"

# echo "Granting privileges on '${DATABASE_NAME}' to '${DB_USER}'..."
# mysql -e "GRANT ALL PRIVILEGES ON \`${DATABASE_NAME}\`.* TO \`${DB_USER}\`@'%';"

# echo "Securing root account..."
# mysql -e "ALTER USER 'root'@'localhost' IDENTIFIED BY '${DB_ROOT_PASSWORD}';"

# echo "Applying privilege changes..."
# mysql -u root -p"${DB_ROOT_PASSWORD}" -e "FLUSH PRIVILEGES;"

# # -----------------------------------------------------------------
# # 3. Shut down the temporary background instance
# #    (it was only running so we could configure it above)
# # -----------------------------------------------------------------
# echo "Shutting down temporary MariaDB instance..."
# mysqladmin -u root -p"${DB_ROOT_PASSWORD}" shutdown

# # -----------------------------------------------------------------
# # 4. Hand off to the real container process (e.g. mysqld_safe)
# #    'exec' replaces this script with that process as PID 1,
# #    so Docker can properly manage/signal the container.
# # -----------------------------------------------------------------
# echo "Starting MariaDB as main process..."
# exec "$@"




#!/bin/bash

: "${DB_NAME:?DB_NAME is required}"
: "${USR_NAME:?USR_NAME is required}"
: "${USR_PASS:?USR_PASS is required}"
: "${ROOT_PASS:?ROOT_PASS is required}"


cp ./50-server.cnf /etc/mysql/mariadb.conf.d/50-server.cnf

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
    # mariadb -e "CREATE DATABASE IF NOT EXISTS \`$DB_NAME\`;"

    # mariadb -e "CREATE USER IF NOT EXISTS '$USR_NAME'@'%' IDENTIFIED BY '$USR_PASS';"

    # mariadb -e "GRANT ALL PRIVILEGES ON \`$DB_NAME\`.* TO '$USR_NAME'@'%';"

    # mariadb -e "FLUSH PRIVILEGES;"

    # mariadb -e "ALTER USER 'root'@'localhost' IDENTIFIED BY '$ROOT_PASS';"

    # mysqladmin -u root -p"$ROOT_PASS" shutdown


# fi
exec mysqld_safe --user=mysql
































# #!/bin/bash
# set -euo pipefail  # -u: fail on unset vars, -o pipefail: catch failures in pipes too
 
# # -----------------------------------------------------------------
# # 0. Sanity-check required environment variables
# # -----------------------------------------------------------------
# : "${DATABASE_NAME:?DATABASE_NAME is required}"
# : "${DB_USER:?DB_USER is required}"
# : "${DB_PASSWORD:?DB_PASSWORD is required}"
# : "${DB_ROOT_PASSWORD:?DB_ROOT_PASSWORD is required}"
 
# # -----------------------------------------------------------------
# # 1. Start MariaDB in the background so we can configure it
# # -----------------------------------------------------------------
# echo "Starting MariaDB..."
# service mariadb start
 
# echo "Waiting for MariaDB to be ready..."
# until mysqladmin ping --silent 2>/dev/null; do
#     sleep 1
# done
# echo "MariaDB is up."
 
# # -----------------------------------------------------------------
# # 2. Create database, application user, and grant privileges
# # -----------------------------------------------------------------
# echo "Creating database '${DATABASE_NAME}' (if it doesn't exist)..."
# mysql -u root -e "CREATE DATABASE IF NOT EXISTS \`${DATABASE_NAME}\`;"
 
# echo "Creating application user '${DB_USER}' (if it doesn't exist)..."
# mysql -u root -e "CREATE USER IF NOT EXISTS \`${DB_USER}\`@'%' IDENTIFIED BY '${DB_PASSWORD}';"
 
# echo "Granting privileges on '${DATABASE_NAME}' to '${DB_USER}'..."
# mysql -u root -e "GRANT ALL PRIVILEGES ON \`${DATABASE_NAME}\`.* TO \`${DB_USER}\`@'%';"
 
# echo "Securing root account..."
# mysql -u root -e "ALTER USER 'root'@'localhost' IDENTIFIED BY '${DB_ROOT_PASSWORD}';"
 
# echo "Applying privilege changes..."
# MYSQL_PWD="${DB_ROOT_PASSWORD}" mysql -u root -e "FLUSH PRIVILEGES;"
 
# # -----------------------------------------------------------------
# # 3. Shut down the temporary background instance
# #    (it was only running so we could configure it above)
# # -----------------------------------------------------------------
# echo "Shutting down temporary MariaDB instance..."
# MYSQL_PWD="${DB_ROOT_PASSWORD}" mysqladmin -u root shutdown
 
# echo "Waiting for shutdown to complete..."
# until ! mysqladmin ping --silent 2>/dev/null; do
#     sleep 1
# done
 
# # -----------------------------------------------------------------
# # 4. Hand off to the real container process (e.g. mysqld_safe)
# #    'exec' replaces this script with that process as PID 1,
# #    so Docker can properly manage/signal the container.
# # -----------------------------------------------------------------
# echo "Starting MariaDB as main process..."
# exec "$@"