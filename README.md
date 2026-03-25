chmod +x replica/setup-replica.sh

docker-compose down -v
docker-compose up -d
docker-compose logs -f