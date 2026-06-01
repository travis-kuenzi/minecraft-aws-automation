#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR/terraform"

terraform destroy -auto-approve

rm -f "$ROOT_DIR/ansible/inventory.ini" "$ROOT_DIR/ansible/public_ip.txt" "$ROOT_DIR/minecraft-key.pem"

echo "AWS resources destroyed and generated local files removed."
