#!/bin/bash

### Check the server IP
hostname -I

### Extract the first IP address
hostname -I | awk '{print $1}'

### Store the result in a variable
SERVER_IP=$(hostname -I | awk '{print $1}')
echo "$SERVER_IP"

### Store the username of the machine
SERVER_USER=$(whoami)
echo "$SSH_DESTINATION"


### SSH destination format
SSH_DESTINATION="${SERVER_USER}@${SERVER_IP}"
echo "$SSH_DESTINATION"

### Check if SSH is running on machine
sudo systemctl status ssh

### Check if the machine has the ssh installed
dpkg -s openssh-server

### Store the package in a variable
SSH_STATUS=$(dpkg -s openssh-server 2>/dev/null | grep "^Status:")
echo "$SSH_STATUS"

### Conditional statament if the package does not exist then we install it on the machine
if [[ "$SSH_STATUS" == "Status: install ok installed" ]]; then
    echo "OpenSSH Server is already installed."
else
    echo "Installing OpenSSH Server..."
    sudo apt update
    sudo apt install openssh-server -y
fi

### Check SSH Service Status
systemctl is-active ssh.socket

### store the SSH service status in a variable
SSH_SERVICE_STATUS=$(systemctl is-active ssh.service || true)
SSH_SOCKET_STATUS=$(systemctl is-active ssh.socket || true)

### conditional statment to start the SSH service or the SSH socket
if [[ "$SSH_SERVICE_STATUS" == "active" || "$SSH_SOCKET_STATUS" == "active" ]]; then
    echo "SSH is already running."
else
    echo "Starting SSH server..."
    sudo systemctl enable --now ssh.service
fi

### Check the active listening port for SSH
sudo ss -tlnp
sudo ss -tlnp 'sport = :22' # get the one for ssh

##Flag	Meaning
# -H	Removes the header.
# -t	Displays TCP sockets.
# -l	Displays listening sockets.
# -n	Displays numeric addresses and ports.
# sport	Source port (local port in this case).

### store the listening port
SSH_PORT=22
SSH_LISTEN_STATUS=$(ss -H -tln "sport = :$SSH_PORT")
echo "$SSH_LISTEN_STATUS"


### conditional statement for the listening port
if [[ -n "$SSH_LISTEN_STATUS" ]]; then
    echo "Port $SSH_PORT is listening."
else
    echo "ERROR: Port $SSH_PORT is not listening."
    exit 1
fi



### FireWall Config On Server###

#### Check firewall version
ufw --version


### Save the status to a variable it it does exist
UFW_STATUS=$(dpkg -s ufw 2>/dev/null | grep "^Status:" || true)

### Verify the status
echo "$UFW_STATUS"

### Install UFW if it does not exist
if [[ "$UFW_STATUS" == "Status: install ok installed" ]]; then
    echo "UFW is already installed."
else
    echo "Installing UFW..."
    sudo apt update
    sudo apt install ufw -y
fi

### Check the Firewall Status
sudo ufw status verbose

## Allow SSH traffic
sudo ufw allow 22/tcp
sudo ufw allow 80/tcp
sudo ufw allow "$SSH_PORT"/tcp


## Configure default policies
sudo ufw default deny incoming

## Allow outgoing connections.
sudo ufw default allow outgoing

## Enable the the firewall
sudo ufw --force enable
## Verify the firwall rules


## Check from Mac 
nc -zv 172.16.71.131 22 ## if port 22 is open to accept traffic

## from firewall rule

sudo ufw delete allow 22/tcp

## from macbook IP ssh 
sudo ufw allow from 172.16.71.1 to any port 22 proto tcp

## Delete firewall rule
sudo ufw delete allow from 172.16.71.1 to any port 22 proto tcp

### Disable firwall 
sudo ufw disable

## Verify rules

sudo ufw status numbered
sudo ufw show added