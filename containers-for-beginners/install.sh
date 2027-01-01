#!/bin/bash
# install.sh: install Docker Engine on Ubuntu
set -e
trap 'echo "STOPPED. Read the line above."' ERR
site=https://download.docker.com/linux/ubuntu
keys=/etc/apt/keyrings
. /etc/os-release
sudo apt update
sudo apt install -y ca-certificates curl
sudo install -m 0755 -d $keys
sudo curl -fsSL $site/gpg -o $keys/docker.asc
sudo chmod a+r $keys/docker.asc
sudo tee /etc/apt/sources.list.d/docker.sources <<EOF
Types: deb
URIs: $site
Suites: $VERSION_CODENAME
Components: stable
Architectures: $(dpkg --print-architecture)
Signed-By: $keys/docker.asc
EOF
sudo apt update
sudo apt install -y docker-ce docker-ce-cli containerd.io \
  docker-buildx-plugin docker-compose-plugin
echo "Docker is installed"
