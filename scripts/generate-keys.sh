
#!/usr/bin/env bash
set -euo pipefail

# Generate credentials using Xray-core
if ! command -v xray >/dev/null 2>&1; then
    echo "Error: Xray-core is not installed."
    exit 1
fi

echo "=== VLESS UUID ==="
xray uuid

echo
echo "=== REALITY key pair ==="
xray x25519

echo
echo "=== REALITY Short ID ==="
openssl rand -hex 8
