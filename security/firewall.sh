
#!/usr/bin/env bash
set -euo pipefail

# Basic firewall configuration for Ubuntu/Debian
if [[ "$EUID" -ne 0 ]]; then
    echo "Run with sudo."
    exit 1
fi

if ! command -v ufw >/dev/null 2>&1; then
    apt-get update
    apt-get install -y ufw
fi

# Allow SSH before enabling firewall
ufw allow 22/tcp

# Allow VLESS + REALITY
ufw allow 443/tcp

# Enable firewall
ufw --force enable

echo "Firewall status:"
ufw status verbose
