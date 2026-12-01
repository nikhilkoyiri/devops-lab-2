#!/bin/bash
# Task 3: Docker Storage (Ephemeral Layer vs Named Volume vs Bind Mount)

# --- Part A: Loss of container-layer data after container deletion ---
docker run -d --name temp-box alpine sleep 3600
docker exec temp-box sh -c "echo 'Temporary data' > /tmp/test.txt && cat /tmp/test.txt"
docker rm -f temp-box
# Recreate container - /tmp/test.txt is gone
docker run --rm alpine ls /tmp

# --- Part B: Permanent storage using Docker Named Volume ---
docker volume create lab2-named-vol
docker run --rm -v lab2-named-vol:/data alpine sh -c "echo 'Persistent Named Volume Data' > /data/note.txt"
# Data survives after container removal
docker run --rm -v lab2-named-vol:/data alpine cat /data/note.txt

# --- Part C: Permanent storage using Bind Mount ---
mkdir -p "$(pwd)/host-bind-dir"
docker run --rm -v "$(pwd)/host-bind-dir":/mounted alpine sh -c "echo 'Bind Mount Data' > /mounted/host.txt"
cat "$(pwd)/host-bind-dir/host.txt"
