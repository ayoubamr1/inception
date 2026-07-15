#!/bin/bash
set -e  # Exit immediately if any command fails

# -----------------------------------------------------------------
# 1. Start MariaDB in the background so we can configure it
# -----------------------------------------------------------------
echo "Starting MariaDB..."
service mariadb start

# Instead of blindly sleeping, wait until MariaDB actually responds.
# This avoids race conditions where the DB isn't ready yet.
# echo "Waiting for MariaDB to be ready..."
# until mysqladmin ping --silent; do
#     sleep 1
# done
# echo "MariaDB is up."
sleep 5

# -----------------------------------------------------------------
# 2. First-time setup: create database, app user, and secure root
#    (safe to re-run thanks to IF NOT EXISTS / IDENTIFIED BY)
# -----------------------------------------------------------------

echo "Creating database '${DATABASE_NAME}' (if it doesn't exist)..."
mysql -e "CREATE DATABASE IF NOT EXISTS \`${DATABASE_NAME}\`;"

echo "Creating application user '${WP_ADMIN_USER}' (if it doesn't exist)..."
mysql -e "CREATE USER IF NOT EXISTS \`${WP_ADMIN_USER}\`@'%' IDENTIFIED BY '${WP_ADMIN_PASSWORD}';"

echo "Granting privileges on '${DATABASE_NAME}' to '${WP_ADMIN_USER}'..."
mysql -e "GRANT ALL PRIVILEGES ON \`${DATABASE_NAME}\`.* TO \`${WP_ADMIN_USER}\`@'%';"

echo "Securing root account..."
mysql -e "ALTER USER 'root'@'localhost' IDENTIFIED BY '${DB_ROOT_PASSWORD}';"

echo "Applying privilege changes..."
mysql -u root -p"${DB_ROOT_PASSWORD}" -e "FLUSH PRIVILEGES;"

# -----------------------------------------------------------------
# 3. Shut down the temporary background instance
#    (it was only running so we could configure it above)
# -----------------------------------------------------------------
echo "Shutting down temporary MariaDB instance..."
mysqladmin -u root -p"${DB_ROOT_PASSWORD}" shutdown

# -----------------------------------------------------------------
# 4. Hand off to the real container process (e.g. mysqld_safe)
#    'exec' replaces this script with that process as PID 1,
#    so Docker can properly manage/signal the container.
# -----------------------------------------------------------------
echo "Starting MariaDB as main process..."
exec "$@"