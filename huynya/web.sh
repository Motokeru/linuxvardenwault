#!/bin/bash
set -e

apt update
apt install -y nginx

mkdir -p /opt/app
cp /vagrant/docker-compose.yml /opt/app/

ln -sf /etc/nginx/sites-available/app01 /etc/nginx/sites-enabled/app01
rm -f /etc/nginx/sites-enabled/default

nginx -t
systemctl restart nginx
systemctl enable nginx
