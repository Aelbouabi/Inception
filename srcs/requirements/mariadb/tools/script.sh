#!/bin/bash
service mariadb start

echo "Waiting for MariaDB to start..."
sleep 10

cat <<EOF > /tmp/data.sql
CREATE DATABASE IF NOT EXISTS $WP_DB_NAME;
CREATE USER IF NOT EXISTS '$WP_DB_USER'@'%' IDENTIFIED BY '$WP_DB_PASSWORD';
GRANT ALL PRIVILEGES ON $WP_DB_NAME.* TO '$WP_DB_USER'@'%';
FLUSH PRIVILEGES;
EOF

mysql < /tmp/data.sql


service mariadb stop

exec mysqld_safe
