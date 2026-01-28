#!/usr/bin/env bash
set -euo pipefail

NETWORK_NAME="${NETWORK_NAME:-k3s-lab}"
BRIDGE_NAME="${BRIDGE_NAME:-virbr78}"
SUBNET_CIDR="${SUBNET_CIDR:-192.168.78.0/24}"
GATEWAY_IP="${GATEWAY_IP:-192.168.78.1}"
DHCP_START="${DHCP_START:-192.168.78.100}"
DHCP_END="${DHCP_END:-192.168.78.200}"

if virsh net-info "${NETWORK_NAME}" >/dev/null 2>&1; then
  echo "Network ${NETWORK_NAME} already exists"
  exit 0
fi

cat > "/tmp/${NETWORK_NAME}.xml" <<EOF
<network>
  <name>${NETWORK_NAME}</name>
  <bridge name='${BRIDGE_NAME}' stp='on' delay='0'/>
  <forward mode='nat'/>
  <ip address='${GATEWAY_IP}' netmask='255.255.255.0'>
    <dhcp>
      <range start='${DHCP_START}' end='${DHCP_END}'/>
    </dhcp>
  </ip>
</network>
EOF

virsh net-define "/tmp/${NETWORK_NAME}.xml"
virsh net-autostart "${NETWORK_NAME}"
virsh net-start "${NETWORK_NAME}"
