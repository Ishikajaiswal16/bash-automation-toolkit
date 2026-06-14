#!/bin/bash

USER_NAME="devopsuser"

install_package() {
    if ! dpkg -s "$1" >/dev/null 2>&1; then
        apt-get install -y "$1"
    fi
}

apt-get update

install_package git
install_package nginx
install_package docker.io
install_package ufw

if ! id "$USER_NAME" >/dev/null 2>&1; then
    useradd -m -s /bin/bash "$USER_NAME"
fi

usermod -aG docker "$USER_NAME"

ufw allow OpenSSH
ufw allow 80
ufw allow 443

ufw --force enable

systemctl enable nginx
systemctl start nginx

systemctl enable docker
systemctl start docker

echo "Server setup completed."
