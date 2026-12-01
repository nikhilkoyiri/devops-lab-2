# Lab 2: Containerization & Docker Operations

Complete implementation covering Docker Containerization, Image & Container Management, Persistent Storage (Volumes & Bind Mounts), and Multi-Container Networking.

## Repository Structure
- `app/`: Sample Python Flask web application + `Dockerfile`
- `docker-compose.yml`: Multi-container setup demonstrating named volumes, bind mounts, and custom bridge network
- `scripts/01-containerize-and-manage.sh`: Commands for building, running, inspecting layers, tagging, and pushing images
- `scripts/02-storage-demo.sh`: Commands demonstrating ephemeral container storage loss vs. named volumes & bind mounts
- `scripts/03-network-demo.sh`: Commands demonstrating inter-container communication via custom bridge network (by container name and IP)

## Quick Start
```bash
# Start full multi-container app with persistent storage and custom network
docker-compose up -d --build
```
