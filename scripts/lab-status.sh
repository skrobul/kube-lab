#!/usr/bin/env bash
set -euo pipefail

NETWORK_NAME="${NETWORK_NAME:-k3s-lab}"

printf "VMs:\n"
virsh list --all --name | grep -E '^k3s-[1-3]$' || true

printf "\nNetwork:\n"
if virsh net-info "${NETWORK_NAME}" >/dev/null 2>&1; then
  virsh net-info "${NETWORK_NAME}"
else
  echo "Network ${NETWORK_NAME} not found"
fi
