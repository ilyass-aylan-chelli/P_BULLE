#!/bin/bash
set -e

echo "Attente de MySQL..."

until mysqladmin ping -h database -uroot -p"${MYSQL_ROOT_PASSWORD}" --silent; do
    sleep 2
done

echo "MySQL est disponible !"

for file in /docker-entrypoint-initdb.d/*.sql; do
    if [ -f "$file" ]; then
        echo "Execution de $file"
        mysql -h database -uroot -p"${MYSQL_ROOT_PASSWORD}" < "$file"
    fi
done

echo "Initialisation terminee !"
