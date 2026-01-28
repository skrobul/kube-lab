#!/usr/bin/env bash
set -euo pipefail

VM_DIR="${VM_DIR:-vms}"
SEED_DIR="${SEED_DIR:-cloud-init}"
NETWORK_NAME="${NETWORK_NAME:-k3s-lab}"

for index in 1 2 3; do
  vm_name="k3s-${index}"
  if virsh dominfo "${vm_name}" >/dev/null 2>&1; then
    virsh destroy "${vm_name}" >/dev/null 2>&1 || true
    virsh undefine "${vm_name}" --remove-all-storage
    rm -f "${VM_DIR}/${vm_name}.qcow2"
  fi
  rm -f "${SEED_DIR}/${vm_name}-seed.iso"
  rm -f "${SEED_DIR}/${vm_name}-user-data.yaml"
  rm -f "${SEED_DIR}/${vm_name}-meta-data.yaml"
done

if virsh net-info "${NETWORK_NAME}" >/dev/null 2>&1; then
  virsh net-destroy "${NETWORK_NAME}" >/dev/null 2>&1 || true
  virsh net-undefine "${NETWORK_NAME}"
fi

echo "Destroyed VMs and network ${NETWORK_NAME}"
