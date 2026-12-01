#!/bin/bash
# Task 1 & 2: Containerize Sample App & Manage Containers/Images

# 1. Build Docker image
docker build -t sample-flask-app:v1 ./app

# 2. View image layers and history
docker history sample-flask-app:v1

# 3. Run container in detached mode
docker run -d --name flask-demo -p 5000:5000 sample-flask-app:v1

# 4. List running & all containers
docker ps
docker ps -a

# 5. Stop, start, and remove container
docker stop flask-demo
docker start flask-demo
docker rm -f flask-demo

# 6. Tag and push image to Docker Hub (replace <dockerhub-username>)
# docker login
# docker tag sample-flask-app:v1 <dockerhub-username>/sample-flask-app:v1
# docker push <dockerhub-username>/sample-flask-app:v1
