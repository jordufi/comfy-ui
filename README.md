# ComfyUI Docker Setup

Run ComfyUI in a Docker container with NVIDIA GPU acceleration.

This project includes:
- A Docker image that installs ComfyUI, ComfyUI-Manager, and GGUF node support.
- A docker-compose service for repeatable local runs.

## Project Files

- Dockerfile: builds a ComfyUI image from python:3.12-slim.
- docker-compose.yaml: runs the container with GPU access and a mounted models folder.

## Prerequisites

Before running, make sure you have:
- Docker Engine installed.
- Docker Compose installed (Docker plugin is fine).
- NVIDIA GPU drivers installed on the host.
- NVIDIA Container Toolkit installed and configured for Docker.

Quick check:
- docker --version
- docker compose version
- nvidia-smi

If nvidia-smi works on the host but not inside containers, verify NVIDIA Container Toolkit setup.

## Option 1: Run with Docker Compose (recommended)

1. Review the models mount path in docker-compose.yaml:
	- Host: /home/doniss/comfy/ComfyUI/models
	- Container: /root/comfy/ComfyUI/models

2. Create the host models directory if needed:
	- mkdir -p /home/doniss/comfy/ComfyUI/models

3. Start ComfyUI:
	- docker compose up -d

4. Open ComfyUI in your browser:
	- http://localhost:8188

5. Stop it:
	- docker compose down

## Option 2: Build and Run Manually

Build image:
- docker build -t sdonis/comfyui:0.0.3 .

Run without model persistence:
- docker run -it --rm --gpus all -p 8188:8188 sdonis/comfyui:0.0.3

Run with model persistence:
- docker run -it --rm --gpus all -p 8188:8188 -v /home/doniss/comfy/ComfyUI/models:/root/comfy/ComfyUI/models sdonis/comfyui:0.0.3

## Updating the Image Tag

If you change the image tag when building, also update the image value in docker-compose.yaml so both stay consistent.

## Troubleshooting

- Container starts but GPU is not detected:
  - Confirm NVIDIA drivers with nvidia-smi on the host.
  - Confirm Docker can access GPU: docker run --rm --gpus all nvidia/cuda:12.3.2-base-ubuntu22.04 nvidia-smi

- Port already in use:
  - Change 8188:8188 in docker-compose.yaml, for example 8288:8188.

- Permission issues on mounted models directory:
  - Ensure the host directory exists and has read/write permissions.

## Notes

- The container launches ComfyUI bound to 0.0.0.0.
- COMFY_CLI_TRACKING_OPTOUT is enabled in the image build.

