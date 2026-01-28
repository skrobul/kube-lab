# K3s KVM Lab

This repo provisions three Ubuntu 24.04 VMs on KVM/libvirt and bootstraps a k3s cluster.

## Prerequisites

- KVM/libvirt available and running
- SSH key at `~/.ssh/id_rsa.pub`

## Quick start

```bash
nix develop
make lab-up
KUBECONFIG=./kubeconfig/k3s.yaml kubectl get nodes
```

## Cleanup

```bash
make lab-down
```

## Status

```bash
make lab-status
```

## Notes

- Base cloud image is cached in `images/` and is not deleted by cleanup.
- The libvirt network `k3s-lab` uses `192.168.78.0/24` on bridge `virbr78`.
