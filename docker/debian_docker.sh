#! /bin/bash

HOSTIP=$(hostname -I | awk '{print $1}')

sudo apt install apt-transport-https ca-certificates curl gnupg lsb-release -y

sudo mkdir -p /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/debian/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg

sudo mkdir -p /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/debian/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg

echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/debian \
  $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

sudo apt update
sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin -y


# Create host-net
## Default NAT via Host Interface ##
sudo docker network create -d bridge host-net --subnet=172.18.0.0/26 --ip-range=172.18.0.0/26 --gateway=172.18.0.1 -o "com.docker.network.bridge.host_binding_ipv4"="$HOSTIP"
