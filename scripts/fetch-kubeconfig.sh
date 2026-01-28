#!/usr/bin/env bash
set -euo pipefail

SSH_USER="${SSH_USER:-ubuntu}"
KUBECONFIG_DIR="${KUBECONFIG_DIR:-kubeconfig}"

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
server_ip="$(${script_dir}/get-vm-ip.sh k3s-1)"

mkdir -p "${KUBECONFIG_DIR}"

ssh_opts=(
  -o StrictHostKeyChecking=no
  -o UserKnownHostsFile=/dev/null
)

ssh "${ssh_opts[@]}" "${SSH_USER}@${server_ip}" "sudo cat /etc/rancher/k3s/k3s.yaml" \
  | sed "s/127.0.0.1/${server_ip}/" > "${KUBECONFIG_DIR}/k3s.yaml"

echo "Wrote kubeconfig to ${KUBECONFIG_DIR}/k3s.yaml"
