#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR/terraform"

if [[ ! -f terraform.tfvars ]]; then
  echo "terraform/terraform.tfvars does not exist."
  echo "Create it from terraform/terraform.tfvars.example and set ssh_cidr to your public IP with /32."
  exit 1
fi

terraform init
terraform apply -auto-approve

terraform output -raw public_ip > "$ROOT_DIR/ansible/public_ip.txt"

PUBLIC_IP="$(cat "$ROOT_DIR/ansible/public_ip.txt")"
KEY_FILE="$ROOT_DIR/minecraft-key.pem"

cat > "$ROOT_DIR/ansible/inventory.ini" <<EOF_INVENTORY
[minecraft]
$PUBLIC_IP ansible_user=ubuntu ansible_ssh_private_key_file=$KEY_FILE ansible_ssh_common_args='-o StrictHostKeyChecking=no'
EOF_INVENTORY

echo "Provisioning complete. Public IP: $PUBLIC_IP"
echo "Generated Ansible inventory at ansible/inventory.ini"
