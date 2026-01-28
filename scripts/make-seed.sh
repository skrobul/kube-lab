#!/usr/bin/env bash
set -euo pipefail

SSH_KEY_PATH="${SSH_KEY_PATH:-$HOME/.ssh/id_rsa.pub}"
SEED_DIR="${SEED_DIR:-cloud-init}"

if [[ "${SSH_KEY_PATH}" == ~/* ]]; then
  SSH_KEY_PATH="${SSH_KEY_PATH/#\~/$HOME}"
fi

if [[ ! -f "${SSH_KEY_PATH}" ]]; then
  echo "SSH key not found at ${SSH_KEY_PATH}" >&2
  exit 1
fi

mkdir -p "${SEED_DIR}"

for index in 1 2 3; do
  vm_name="k3s-${index}"
  user_data="${SEED_DIR}/${vm_name}-user-data.yaml"
  meta_data="${SEED_DIR}/${vm_name}-meta-data.yaml"
  seed_iso="${SEED_DIR}/${vm_name}-seed.iso"

  cat > "${user_data}" <<EOF
#cloud-config
users:
  - name: ubuntu
    sudo: ALL=(ALL) NOPASSWD:ALL
    groups: users, admin
    shell: /bin/bash
    ssh-authorized-keys:
      - $(cat "${SSH_KEY_PATH}")
package_update: true
packages:
  - qemu-guest-agent
runcmd:
  - systemctl enable --now qemu-guest-agent
EOF

  cat > "${meta_data}" <<EOF
instance-id: ${vm_name}
local-hostname: ${vm_name}
EOF

  cloud-localds "${seed_iso}" "${user_data}" "${meta_data}"
  echo "Created seed ISO ${seed_iso}"

done
