#!/usr/bin/env bash
set -euo pipefail

IMAGE_PATH="${IMAGE_PATH:-images/ubuntu-24.04-cloud.img}"
VM_DIR="${VM_DIR:-vms}"
SEED_DIR="${SEED_DIR:-cloud-init}"
NETWORK_NAME="${NETWORK_NAME:-k3s-lab}"
VCPU="${VCPU:-2}"
MEMORY_MB="${MEMORY_MB:-2048}"
DISK_GB="${DISK_GB:-20}"

if [[ ! -f "${IMAGE_PATH}" ]]; then
  echo "Base image not found at ${IMAGE_PATH}" >&2
  exit 1
fi

IMAGE_PATH="$(realpath "${IMAGE_PATH}")"
mkdir -p "${VM_DIR}"

for index in 1 2 3; do
  vm_name="k3s-${index}"
  disk_path="${VM_DIR}/${vm_name}.qcow2"
  seed_iso="${SEED_DIR}/${vm_name}-seed.iso"

  if virsh dominfo "${vm_name}" >/dev/null 2>&1; then
    echo "VM ${vm_name} already exists"
    continue
  fi

  if [[ ! -f "${seed_iso}" ]]; then
    echo "Seed ISO not found at ${seed_iso}" >&2
    exit 1
  fi

  qemu-img create -f qcow2 -F qcow2 -b "${IMAGE_PATH}" "${disk_path}" "${DISK_GB}G"

  virt-install \
    --name "${vm_name}" \
    --memory "${MEMORY_MB}" \
    --vcpus "${VCPU}" \
    --disk "path=${disk_path},format=qcow2" \
    --disk "path=${seed_iso},device=cdrom" \
    --os-variant ubuntu24.04 \
    --network "network=${NETWORK_NAME},model=virtio" \
    --graphics none \
    --import \
    --noautoconsole

done
