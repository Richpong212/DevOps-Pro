# Networking Foundamentals

### Core Concept:

- ###### IP Addressing:

  Servers use private IPs (e.g., 10.0.0.5, 192.168.1.50) to talk inside a local network and public IPs to communicate over the internet.

  127.0.0.1 (localhost) always refers to the server itself.

- ###### Ports & Sockets:

  An IP address identifies the server; a port (0–65535) identifies the specific application running on it (e.g., 22 for SSH, 80 for HTTP, 443 for HTTPS).

- ###### DNS Resolution:
  Translates human-readable domain names into IP addresses using /etc/hosts (local overrides) and external DNS servers configured in /etc/resolv.conf.

###### Essential Commands

ip a # View IP addresses and network interfaces (e.g., eth0, ens5)
ip route # View the routing table and default gateway
ss -tulnp # Show all listening TCP/UDP ports and the processes using them
dig google.com +short # Query DNS to resolve a domain name
curl -I http://localhost # Fetch HTTP headers to test a local web service
