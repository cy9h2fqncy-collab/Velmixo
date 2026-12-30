
#!/usr/bin/env bash
set -euo pipefail

echo "================================"
echo " VLESS REALITY - Xray Installer"
echo "================================"

if [[ "$EUID" -ne 0 ]]; then
    echo "Run this script with sudo."
    exit 1
fi

if ! command -v apt-get >/dev/null 2>&1; then
    echo "This installer supports Debian/Ubuntu only."
    exit 1
fi

apt-get update
apt-get install -y curl ca-certificates

bash -c "$(curl -Ls https://github.com/XTLS/Xray-install/raw/main/install-release.sh)" @ install

echo
echo "Xray installation completed."

xray version
