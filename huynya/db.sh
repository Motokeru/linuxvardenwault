#!/bin/bash
set -e

apt update
apt install -y ca-certificates curl gnupg lsb-release

curl -fsSL https://get.docker.com | sh
usermod -aG docker vagrant
apt install -y docker-compose-plugin

mkdir -p /opt/db
cp /vagrant/docker-compose.yml /opt/db/

cd /opt/postgres
docker compose up -d
