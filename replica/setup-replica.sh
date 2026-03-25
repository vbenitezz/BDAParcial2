#!/bin/bash

echo "Esperando a que el master esté disponible..."
sleep 15

echo "Eliminando datos anteriores..."
rm -rf /var/lib/postgresql/data/*

echo "Realizando base backup desde el master..."

PGPASSWORD=replica_pass pg_basebackup \
  -h master \
  -D /var/lib/postgresql/data \
  -U replicator \
  -Fp -Xs -P -R

echo "Configurando permisos..."
chown -R postgres:postgres /var/lib/postgresql/data

echo "Iniciando PostgreSQL en modo réplica..."

exec docker-entrypoint.sh postgres