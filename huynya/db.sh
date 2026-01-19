#!/bin/bash
set -e

apt update
apt install -y ca-certificates curl gnupg lsb-release

curl -fsSL https://get.docker.com | sh
usermod -aG docker vagrant
apt install -y docker-compose-plugin

mkdir -p /opt/postgres
cat <<EOF >/opt/postgres/docker-compose.yml
version: '3.8'
services:
  postgres:
    image: postgres:15
    restart: always
    environment:
      POSTGRES_DB: vaultwarden
      POSTGRES_USER: vault
      POSTGRES_PASSWORD: strongpass
    command: ["postgres", "-c", "listen_addresses=*"]
    ports:
      - "1234:5432"
    volumes:
      - pgdata:/var/lib/postgresql/data
volumes:
  pgdata:
EOF

cd /opt/postgres
docker compose up -d
