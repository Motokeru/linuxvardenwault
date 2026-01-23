#!/bin/bash
set -e

apt update
apt install -y nginx

cat <<EOF >/etc/nginx/sites-available/app01
server {
    listen 80;
    server_name _;

    location / {
        proxy_pass http://192.168.33.12:8080;
        proxy_set_header Host \$host;
        proxy_set_header X-Real-IP \$remote_addr;
        proxy_set_header X-Forwarded-For \$proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto \$scheme;
    }
}
EOF

ln -sf /etc/nginx/sites-available/app01 /etc/nginx/sites-enabled/app01
rm -f /etc/nginx/sites-enabled/default

nginx -t
systemctl restart nginx
systemctl enable nginx
