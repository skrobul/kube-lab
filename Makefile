.PHONY: lab-up lab-down lab-status download-image create-network make-seed create-vms bootstrap-k3s fetch-kubeconfig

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
