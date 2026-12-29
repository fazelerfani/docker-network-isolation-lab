# Docker Microservices Network Topology & Isolation Lab

This project demonstrates container network remediation and security segmentation in a multi-tier microservice architecture. It enforces the principle of least privilege by isolating backend message brokers (`rabbitmq`), application layers (`app`), and internet-facing reverse proxies (`nginx`) into dedicated custom bridge networks.

## Target Architecture
```text
[ Internet / Public Clients ]
│
▼ (Port 80/443)
┌──────────────┐
│    nginx     │  (Web Server / Ingress)
└──────┬───────┘
│  Network: project_frontend (Bridge)
▼
┌──────────────┐
│     app      │  (Application Backend)
└──────┬───────┘
│  Network: project_backend (Bridge)
▼
┌──────────────┐
│   rabbitmq   │  (Message Broker - Fully Isolated)
└──────────────┘

Security & Architectural Fixes

    Driver Rectification: Replaced misconfigured ipvlan with standard user-defined bridge network for internal service discovery.
    Network Segmentation: Disconnected rabbitmq from frontend and deprecated internal networks to prevent lateral movement.
    Redundant Resource Cleanup: Pruned stale networks and dangling attachments to maintain clean infrastructure state.

Quickstart

Run the remediation and setup script:

chmod +x fix-network.sh
./fix-network.sh

Verification

Inspect network attachments:

docker network inspect project_frontend -f '{{json .Containers}}'
docker network inspect project_backend -f '{{json .Containers}}'
