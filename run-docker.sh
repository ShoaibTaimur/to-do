#!/usr/bin/env bash
set -euo pipefail

NETWORK_NAME="todo-net"
ORACLE_CONTAINER="todo-oracle"
APP_CONTAINER="todo-app"
APP_IMAGE="todo-app:local"

docker network create "${NETWORK_NAME}" >/dev/null 2>&1 || true

if ! docker ps -a --format '{{.Names}}' | grep -qx "${ORACLE_CONTAINER}"; then
    docker run -d \
        --name "${ORACLE_CONTAINER}" \
        --network "${NETWORK_NAME}" \
        -p 1521:1521 \
        -e ORACLE_PASSWORD=oracle_password \
        -e APP_USER=todo_user \
        -e APP_USER_PASSWORD=todo_password \
        -v todo-oracle-data:/opt/oracle/oradata \
        gvenzl/oracle-xe:21-slim
else
    docker start "${ORACLE_CONTAINER}" >/dev/null
fi

echo "Waiting for Oracle to become healthy..."
until docker exec "${ORACLE_CONTAINER}" /opt/oracle/healthcheck.sh >/dev/null 2>&1; do
    sleep 5
done

docker run --rm \
    --network "${NETWORK_NAME}" \
    -v "$(pwd)/sql:/sql:ro" \
    --entrypoint bash \
    gvenzl/oracle-xe:21-slim \
    -lc "sqlplus -s todo_user/todo_password@${ORACLE_CONTAINER}:1521/XEPDB1 @/sql/oracle_tasks.sql"

docker build -t "${APP_IMAGE}" .

docker rm -f "${APP_CONTAINER}" >/dev/null 2>&1 || true
docker run -d \
    --name "${APP_CONTAINER}" \
    --network "${NETWORK_NAME}" \
    -p 8080:8080 \
    -e TODO_DB_URL="jdbc:oracle:thin:@${ORACLE_CONTAINER}:1521/XEPDB1" \
    -e TODO_DB_USERNAME=todo_user \
    -e TODO_DB_PASSWORD=todo_password \
    "${APP_IMAGE}"

echo "App is running at http://localhost:8080/todo-app/"
