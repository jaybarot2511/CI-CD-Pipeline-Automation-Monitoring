#!/usr/bin/env bash
set -euo pipefail

APP_PORT="${APP_PORT:-8080}"
HEALTH_URL="http://localhost:${APP_PORT}/health"
MAX_RETRIES=5
SLEEP_SECONDS=2


echo "[HEALTH] cheking ${HEALTH_URL}...."

for ((i=1; i<=MAX_RETRIES; i++)) do
 RESPONSE=$(curl -s -w "\n%{http_code}" "{$HEALTH_URL}" || true)
 BODY=$(echo "${RESPONSE}" | head -n1)
 STATUS_CODE=$(echo "${RESPONSE}" | tail -n1)



 if [[ "${STATUS_CODE}" == "200" && "${BODY}" == *'"status":"ok"'* ]]; 
then 
 echo "[HEALTH] service is healthy (HTTP 200): ${BODY}"
 exit 0
 fi
echo "[HEALTH] attempt ${i}/${MAX_RETRIES} not ready yet (HTTP ${STATUS_CODE}).retriying in ${SLEEP_SECONDS}S..."
sleep "${SLEEP_SECONDS}"
done

echo "[HEALTH] health check failed after ${MAX_RETRIES} attemps."
exit 1 