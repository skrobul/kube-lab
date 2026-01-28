#!/usr/bin/env bash
set -euo pipefail

IMAGE_URL="https://cloud-images.ubuntu.com/noble/current/noble-server-cloudimg-amd64.img"
IMAGE_PATH="${IMAGE_PATH:-images/ubuntu-24.04-cloud.img}"

mkdir -p "$(dirname "${IMAGE_PATH}")"

if [[ -f "${IMAGE_PATH}" ]]; then
  echo "Image already exists at ${IMAGE_PATH}"
  exit 0
fi

curl -L --fail --output "${IMAGE_PATH}" "${IMAGE_URL}"
