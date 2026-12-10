# Lesson 3: Remote Access & Server Security

Goal: Securely connect to a server over the network and block unauthorized traffic.

### Key Concepts

• SSH Key Authentication: Passwords can be brute-forced. Asymmetric key pairs (a private key kept on your laptop and a public key placed on the server in ~/.ssh/authorized_keys) provide cryptographic authentication.
• Hardening SSH: Once keys work, disable root login and password authentication in /etc/ssh/sshd_config.
• Host-Based Firewalls: A server should drop all incoming traffic by default, explicitly opening only the ports required for its role.

Essential Commands

bash

###### On your local machine:

ssh-keygen -t ed25519 # Generate a modern SSH key pair
ssh-copy-id webadmin@<server-ip> # Copy public key to the remote server
ssh webadmin@<server-ip> # Log in securely without a password

###### On the remote server (Firewall setup):

sudo ufw default deny incoming # Block all incoming connections by default
sudo ufw default allow outgoing # Allow server to reach the internet
sudo ufw allow 22/tcp # Allow SSH (always do this BEFORE enabling UFW!)
sudo ufw allow 80/tcp # Allow HTTP web traffic
sudo ufw enable # Turn on the firewall
sudo ufw status verbose # Verify active rules
Use code with caution.

###### Hands-On Exercise

1. Enable ufw allowing only port 22.
2. Edit /etc/ssh/sshd_config to set PasswordAuthentication no and PermitRootLogin no, then restart the SSH daemon (sudo systemctl restart ssh).
