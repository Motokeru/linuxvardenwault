#!/bin/bash
set -e

apt update
apt install -y nginx

rm -f /etc/nginx/sites-enabled/default
cp /vagrant/nginx/app01.conf /etc/nginx/sites-available/app01
ln -s /etc/nginx/sites-available/app01 /etc/nginx/sites-enabled/app01

nginx -t
systemctl restart nginx
systemctl enable nginx
