#!/bin/bash
set -e

apt update
apt install -y ca-certificates curl gnupg lsb-release

curl -fsSL https://get.docker.com | sh
usermod -aG docker vagrant
apt install -y docker-compose-plugin

mkdir -p /opt/app
cp /vagrant/docker-compose.yml /opt/app/

cd /opt/vaultwarden
docker compose up -d
