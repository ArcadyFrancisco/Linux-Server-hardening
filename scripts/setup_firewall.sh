#!/bin/bash
# ==============================================================================
# Script Name: setup_firewall.sh
# Description: Configures basic iptables rules to secure a Linux web server.
# Author: Arcady Francisco
# Usage: sudo ./setup_firewall.sh
# ==============================================================================

# 1. Check if the user is root
if [ "$EUID" -ne 0 ]; then
  echo "Error: Please run this script as root (sudo)."
  exit 1
fi

echo "[*] Flushing old iptables rules..."
iptables -F
iptables -X

echo "[*] Setting default policies (drop all incoming traffic)..."
iptables -P INPUT DROP
iptables -P FORWARD DROP
iptables -P OUTPUT ACCEPT

echo "[*] Allowing local traffic (loopback) and established connections..."
iptables -A INPUT -i lo -j ACCEPT
iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

echo "[*] Opening essential ports (SSH, HTTP, HTTPS)..."
iptables -A INPUT -p tcp --dport 22 -j ACCEPT
iptables -A INPUT -p tcp --dport 80 -j ACCEPT
iptables -A INPUT -p tcp --dport 443 -j ACCEPT

echo "[+] Firewall configured successfully!"
