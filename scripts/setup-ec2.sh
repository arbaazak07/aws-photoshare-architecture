#!/bin/bash
dnf install -y docker git
systemctl enable --now docker
usermod -aG docker ec2-user

curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
chmod +x /usr/local/bin/docker-compose

echo "Setup complete! Copy .env.example to .env, fill values, and run: sudo /usr/local/bin/docker-compose up -d"
