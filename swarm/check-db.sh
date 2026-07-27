#!/usr/bin/env bash
set -e

DB_CONTAINER=$(sudo docker ps --filter name=tempconverter_db -q | head -n 1)

if [ -z "$DB_CONTAINER" ]; then
  echo "Erreur : conteneur MySQL introuvable."
  exit 1
fi

sudo docker exec "$DB_CONTAINER" sh -lc \
  'mysql -utempapp -p"$MYSQL_PASSWORD" tempconverter -e "SHOW TABLES; SELECT * FROM temperature;"'