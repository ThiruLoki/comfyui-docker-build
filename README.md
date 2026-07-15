# ComfyUI Docker Setup

This repository contains the Docker setup for running ComfyUI with GPU support.

## Prerequisites
1. Docker installed
2. NVIDIA Container Toolkit installed (for GPU support)

## Quick Start

1. **Pull the image:**
   ```bash
   docker pull thiruloki/comfyui:latest
   ```

2. **Run using Docker Compose:**
   Make sure you are in the directory containing `docker-compose.yml` and run:
   ```bash
   docker-compose up -d
   ```

3. **Access ComfyUI:**
   Open your browser and navigate to `http://localhost:8188`

## Directory Structure
The `docker-compose.yml` maps the following local directories to the container so your data persists:
- `./models` -> `/workspace/models`
- `./outputs` -> `/workspace/output`
- `./custom_nodes` -> `/workspace/custom_nodes`
- `./input` -> `/workspace/input`
