#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PUBLIC_IP_FILE="$ROOT_DIR/ansible/public_ip.txt"

if [[ ! -f "$PUBLIC_IP_FILE" ]]; then
  echo "Missing ansible/public_ip.txt. Run ./scripts/provision.sh first."
  exit 1
fi

PUBLIC_IP="$(cat "$PUBLIC_IP_FILE")"

echo "Checking Minecraft server on $PUBLIC_IP:25565"
nmap -sV -Pn -p T:25565 "$PUBLIC_IP"

echo
echo "Minecraft client address: $PUBLIC_IP:25565"
