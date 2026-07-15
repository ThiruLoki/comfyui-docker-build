#!/bin/bash

echo "Setting up ComfyUI..."

# Create necessary directories for persistence
mkdir -p models outputs custom_nodes input

# Create docker-compose.yml
cat << "YML" > docker-compose.yml
version: "3.8"
services:
  comfyui:
    image: thiruloki/comfyui:latest
    container_name: comfyui
    ports:
      - "8188:8188"
    volumes:
      - ./models:/workspace/models
      - ./outputs:/workspace/output
      - ./custom_nodes:/workspace/custom_nodes
      - ./input:/workspace/input
    deploy:
      resources:
        reservations:
          devices:
            - driver: nvidia
              count: all
              capabilities: [gpu]
    restart: unless-stopped
YML

echo "Pulling Docker image..."
docker pull thiruloki/comfyui:latest

echo "Starting ComfyUI..."
docker compose up -d || docker-compose up -d

echo "========================================================"
echo "ComfyUI is starting up! Access it at http://localhost:8188"
echo "========================================================"
