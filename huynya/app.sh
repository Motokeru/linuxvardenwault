#!/bin/bash
set -e

apt update
apt install -y ca-certificates curl gnupg lsb-release

curl -fsSL https://get.docker.com | sh
usermod -aG docker vagrant
apt install -y docker-compose-plugin

mkdir -p /opt/vaultwarden
cat <<EOF >/opt/vaultwarden/docker-compose.yml
version: '3.8'
services:
  vaultwarden:
    image: vaultwarden/server:latest
    restart: always
    environment:
      DATABASE_URL: "postgresql://vault:strongpass@192.168.33.13:1234/vaultwarden"
      DOMAIN: "http://192.168.33.11"
      SIGNUPS_ALLOWED: "true"
    ports:
      - "8080:80"
    volumes:
      - vwdata:/data
volumes:
  vwdata:
EOF

cd /opt/vaultwarden
docker compose up -d
