#!/bin/bash
dnf install -y docker
systemctl enable --now docker
usermod -aG docker ec2-user
mkdir -p /srv/www
echo "<h1>Automation Project</h1><p>Served by: $(hostname)</p>" > /srv/www/index.html
docker run -d --restart unless-stopped -p 80:80 -v /srv/www:/usr/share/nginx/html:ro nginx:alpine
