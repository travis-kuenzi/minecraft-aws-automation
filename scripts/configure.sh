#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [[ ! -f "$ROOT_DIR/ansible/inventory.ini" ]]; then
  echo "Missing ansible/inventory.ini. Run ./scripts/provision.sh first."
  exit 1
fi

ansible-playbook -i "$ROOT_DIR/ansible/inventory.ini" "$ROOT_DIR/ansible/minecraft.yml"
