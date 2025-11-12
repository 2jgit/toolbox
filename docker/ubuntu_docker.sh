#! /bin/bash
HOSTIP=$(hostname -I | awk '{print $1}')

sudo apt-get update && sudo apt-get upgrade -y

# Add Docker's official GPG key:
sudo apt-get update
sudo apt-get upgrade -y
sudo apt-get install ca-certificates curl -y
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

# Add the repository to Apt sources:
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu \
  $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}") stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo apt-get update

sudo apt-get install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin -y


# Create host-net
## Default NAT via Host Interface ##
sudo docker network create -d bridge host-net --subnet=172.18.0.0/26 --ip-range=172.18.0.0/26 --gateway=172.18.0.1 -o "com.docker.network.bridge.host_binding_ipv4"="$HOSTIP"
