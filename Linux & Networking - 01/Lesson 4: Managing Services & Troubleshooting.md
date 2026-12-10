# Lesson 4: Managing Services & Troubleshooting

Goal: Control background daemons and diagnose why a server or application is failing.

## Key Concepts

• Systemd (systemctl): The init system that manages background services (daemons). You can both start a service immediately and enable it so it launches automatically when the server reboots.

• Resource Bottlenecks: Servers commonly crash due to exhausted disk space (full logs), out-of-memory (OOM) kills, or runaway CPU processes.

• Log-Driven Debugging: Never guess why a service failed—check journalctl or /var/log/ for the exact error message.

Essential Commands

```sh
# Service Control
sudo systemctl status nginx           # Check if Nginx is active or failed
sudo systemctl enable --now nginx     # Start Nginx now AND enable on boot
sudo systemctl restart nginx          # Reload configuration changes

# Diagnostics & Logs
journalctl -u nginx -n 50 --no-pager  # View the last 50 log lines for Nginx
df -h                                 # Check disk space usage in human-readable format
free -m                               # Check RAM and swap usage in megabytes
top                                   # Live view of CPU/RAM usage by process (press 'q' to quit)
```

## Service Control

sudo systemctl status nginx # Check if Nginx is active or failed
sudo systemctl enable --now nginx # Start Nginx now AND enable on boot
sudo systemctl restart nginx # Reload configuration changes

## Diagnostics & Logs

journalctl -u nginx -n 50 --no-pager # View the last 50 log lines for Nginx
df -h # Check disk space usage in human-readable format
free -m # Check RAM and swap usage in megabytes
top # Live view of CPU/RAM usage by process (press 'q' to quit)
Use code with caution.

### Final Lab: Deploy & Troubleshoot a Production Web Server

#### Task To complete

1. Provision & Secure: Create a non-root sudo user, set up SSH key login, and enable ufw allowing ports 22 and 80.
2. Deploy: Install nginx, enable it on boot, and replace /var/www/html/index.html with a custom HTML page.
3. Verify: Run ss -tulnp to confirm Nginx is bound to 0.0.0.0:80, and access the server's IP from a browser.
4. Break & Fix : Introduce a syntax error (like a missing semicolon ;) inside /etc/nginx/nginx.conf, run sudo systemctl restart nginx, and have the learner use nginx -t and journalctl -xeu nginx to pinpoint and fix the broken config.
