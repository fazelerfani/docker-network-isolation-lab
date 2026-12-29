#!/usr/bin/env bash
set -euo pipefail

echo "[1/7] Disconnecting rabbitmq and nginx from misconfigured project_backend..."
docker network disconnect project_backend rabbitmq 2>/dev/null || true
docker network disconnect project_backend nginx 2>/dev/null || true

echo "[2/7] Removing legacy/misconfigured project_backend network..."
docker network rm project_backend 2>/dev/null || true

echo "[3/7] Creating fresh project_backend network with standard bridge driver..."
docker network create -d bridge project_backend

echo "[4/7] Isolating rabbitmq (disconnecting from frontend and internal networks)..."
docker network disconnect project_frontend rabbitmq 2>/dev/null || true
docker network disconnect project_internal rabbitmq 2>/dev/null || true

echo "[5/7] Connecting app service to project_backend..."
docker network connect project_backend app

echo "[6/7] Connecting nginx web server to project_frontend..."
docker network connect project_frontend nginx

echo "[7/7] Cleaning up deprecated project_internal network..."
docker network disconnect project_internal app 2>/dev/null || true
docker network rm project_internal 2>/dev/null || true

echo ""
echo "=== Network Remediation Completed Successfully ==="
