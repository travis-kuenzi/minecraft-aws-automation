#!/usr/bin/env bash
set -euo pipefail

missing=0

require_command() {
  if ! command -v "$1" >/dev/null 2>&1; then
    echo "Missing required command: $1"
    missing=1
  fi
}

require_command aws
require_command terraform
require_command ansible-playbook
require_command nmap
require_command curl

if [[ "$missing" -ne 0 ]]; then
  echo "Install the missing tools, then rerun ./scripts/setup.sh"
  exit 1
fi

echo "Checking AWS credentials..."
aws sts get-caller-identity >/dev/null

echo "Setup check passed. Required tools and AWS credentials are available."
