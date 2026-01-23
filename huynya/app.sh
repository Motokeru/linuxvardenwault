#!/bin/bash
set -e

apt update
apt install -y ca-certificates curl gnupg

curl -fsSL https://get.docker.com | sh
usermod -aG docker vagrant

mkdir -p /opt/app
cp /vagrant/docker-compose.yml /opt/app/

cd /opt/app
docker compose up -d
