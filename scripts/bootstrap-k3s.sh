#!/usr/bin/env bash
set -euo pipefail

SSH_USER="${SSH_USER:-ubuntu}"

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
server_ip="$(${script_dir}/get-vm-ip.sh k3s-1)"

ssh_opts=(
  -o StrictHostKeyChecking=no
  -o UserKnownHostsFile=/dev/null
  -o BatchMode=yes
  -o ConnectTimeout=5
)

wait_for_ssh() {
  local host="$1"
  for _ in {1..60}; do
    if ssh "${ssh_opts[@]}" "${SSH_USER}@${host}" "echo ready" >/dev/null 2>&1; then
      return 0
    fi
    sleep 5
  done
  echo "Timed out waiting for SSH on ${host}" >&2
  exit 1
}

install_cmd="curl -sfL https://get.k3s.io | sh -"

wait_for_ssh "${server_ip}"
ssh "${ssh_opts[@]}" "${SSH_USER}@${server_ip}" "${install_cmd}"

token=$(ssh "${ssh_opts[@]}" "${SSH_USER}@${server_ip}" "sudo cat /var/lib/rancher/k3s/server/node-token")

for node in k3s-2 k3s-3; do
  node_ip="$(${script_dir}/get-vm-ip.sh "${node}")"
  wait_for_ssh "${node_ip}"
  ssh "${ssh_opts[@]}" "${SSH_USER}@${node_ip}" \
    "curl -sfL https://get.k3s.io | K3S_URL=https://${server_ip}:6443 K3S_TOKEN=${token} sh -"
done

echo "k3s bootstrap complete"
