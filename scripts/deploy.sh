#!/usr/bin/env bash
set -euo pipefail

CONTAINER_NAME="${CONTAINER_NAME:-devops-cicd-demo}"
IMAGE_NAME="${IMAGE_NAME:-devops-cicd-nginx}"
IMAGE_TAG="${IMAGE_TAG:-latest}"
APP_PORT="${APP_PORT:-8080}"

echo "[DEPLOY] stopping existing container (if any): ${CONTAINER_NAME}"
docker rm -f "${CONTAINER_NAME}" >/dev/null 2>&1 || true

echo "[DEPLOY] starting new container on port ${APP_PORT}..."
docker run -d \
  --name "${CONTAINER_NAME}" \
  --restart unless-stopped \
  -p "${APP_PORT}:8080" \
  "${IMAGE_NAME}:${IMAGE_TAG}"

APP_PORT="${APP_PORT}" bash ./scripts/health-check.sh
echo "[DEPLOY] Deployment completed and verified."