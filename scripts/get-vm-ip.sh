#!/usr/bin/env bash
set -euo pipefail

vm_name="${1:?Usage: get-vm-ip.sh <vm-name>}"

for _ in {1..30}; do
  ip=$(virsh domifaddr "${vm_name}" --source agent 2>/dev/null | awk '/ipv4/ {print $4}' | cut -d/ -f1 | awk '!/^127\./ {print; exit}' || true)
  if [[ -z "${ip}" ]]; then
    ip=$(virsh domifaddr "${vm_name}" --source lease 2>/dev/null | awk '/ipv4/ {print $4}' | cut -d/ -f1 | awk '!/^127\./ {print; exit}' || true)
  fi
  if [[ -n "${ip}" ]]; then
    echo "${ip}"
    exit 0
  fi
  sleep 2
done

echo "Failed to find IP for ${vm_name}. Is qemu-guest-agent running?" >&2
exit 1
