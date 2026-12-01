#!/bin/bash
# Task 4: Docker Network (Communication by Container Name & IP)

# 1. Create a user-defined bridge network
docker network create lab2-bridge-net

# 2. Launch two containers on the custom network
docker run -d --name container-alpha --network lab2-bridge-net alpine sleep 3600
docker run -d --name container-beta --network lab2-bridge-net alpine sleep 3600

# 3. Inspect IP addresses assigned to both containers
ALPHA_IP=$(docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' container-alpha)
BETA_IP=$(docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' container-beta)
echo "container-alpha IP: $ALPHA_IP"
echo "container-beta IP: $BETA_IP"

# 4. Communicate using Container Name (built-in Docker DNS)
docker exec container-alpha ping -c 3 container-beta

# 5. Communicate using Container IP Address
docker exec container-alpha ping -c 3 "$BETA_IP"

# Cleanup
docker rm -f container-alpha container-beta
docker network rm lab2-bridge-net
