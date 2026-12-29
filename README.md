# Docker Microservices Network Topology & Isolation Lab

This project demonstrates container network remediation and security segmentation in a multi-tier microservice architecture. It enforces the principle of least privilege by isolating backend message brokers (`rabbitmq`), application layers (`app`), and internet-facing reverse proxies (`nginx`) into dedicated custom bridge networks.

## Architecture

- **Public Traffic:** Internet clients connect to `nginx` reverse proxy.
- **Frontend Tier (`project_frontend` - Bridge):** Connects `nginx` to the `app` backend service.
- **Backend Tier (`project_backend` - Bridge):** Connects `app` backend service to `rabbitmq`.
- **Security Rule:** `rabbitmq` is strictly kept off external and frontend networks to prevent lateral movement.

## Key Changes & Security Remediation

1. **Driver Rectification:** Replaced misconfigured `ipvlan` with standard user-defined `bridge` network for internal service discovery.
2. **Network Segmentation:** Disconnected `rabbitmq` from `frontend` and deprecated `internal` networks.
3. **Resource Cleanup:** Pruned stale networks and dangling attachments to maintain a clean infrastructure state.

## Quickstart

Run the remediation and setup script:
```bash
chmod +x fix-network.sh
./fix-network.sh
