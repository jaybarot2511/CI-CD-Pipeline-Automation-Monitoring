#!/usr/bin/env bash 
set -euo pipefail

IMAGE_NAME="${IMAGE_NAME:-devops-cicd-nginx}"
IMAGE_TAG="${IMAGE_TAG:-latest}"

echo "[BUILD] Building Docker image: ${IMAGE_NAME}:${IMAGE_TAG}"
docker  build -t "${IMAGE_NAME}:${IMAGE_TAG}" ./app
echo "[BUILD] image built is successfully" 


