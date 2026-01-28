.DEFAULT_GOAL := help

.PHONY: help lab-up lab-down lab-status download-image create-network make-seed create-vms bootstrap-k3s fetch-kubeconfig

help:
	@printf "Available targets:\n"
	@printf "  lab-up          Provision VMs and bootstrap k3s\n"
	@printf "  lab-down        Destroy VMs and lab network\n"
	@printf "  lab-status      Show VM and network status\n"
	@printf "  download-image  Download Ubuntu cloud image\n"
	@printf "  create-network  Create libvirt lab network\n"
	@printf "  make-seed       Generate cloud-init seed ISOs\n"
	@printf "  create-vms      Create VM disks and domains\n"
	@printf "  bootstrap-k3s   Install k3s and join nodes\n"
	@printf "  fetch-kubeconfig Fetch kubeconfig from k3s-1\n"

lab-up: download-image create-network make-seed create-vms bootstrap-k3s fetch-kubeconfig
	@echo "Lab is ready. Kubeconfig: kubeconfig/k3s.yaml"

lab-down:
	@scripts/destroy-vms.sh

lab-status:
	@scripts/lab-status.sh

download-image:
	@scripts/download-image.sh

create-network:
	@scripts/create-network.sh

make-seed:
	@scripts/make-seed.sh

create-vms:
	@scripts/create-vms.sh

bootstrap-k3s:
	@scripts/bootstrap-k3s.sh

fetch-kubeconfig:
	@scripts/fetch-kubeconfig.sh
