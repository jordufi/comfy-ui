# Use the official Python image
FROM python:3.12-slim

# Set working directory
WORKDIR /root/comfy/ComfyUI

# Install system dependencies
RUN apt-get update && apt-get install -y \
    git \
    ffmpeg \
    libgl1 \
    && rm -rf /var/lib/apt/lists/*

# Install comfy-cli and frontend package
RUN pip install --no-cache-dir comfy-cli comfyui_frontend_package

# Create workspace and clone ComfyUI repo
RUN mkdir -p /root/comfy \
 && git clone --depth 1 https://github.com/comfyanonymous/ComfyUI.git /root/comfy/ComfyUI

# Bypass telemetry prompt
ENV COMFY_CLI_TRACKING_OPTOUT=true

# Install ComfyUI dependencies
RUN echo "N" | comfy install || true
RUN pip install --no-cache-dir -r /root/comfy/ComfyUI/requirements.txt

RUN cd /root/comfy/ComfyUI/custom_nodes && git clone https://github.com/ltdrdata/ComfyUI-Manager.git
RUN pip install --no-cache-dir -r /root/comfy/ComfyUI/custom_nodes/ComfyUI-Manager/requirements.txt
RUN comfy node install gguf
# Expose ComfyUI port
EXPOSE 8188

# Launch ComfyUI binding to all interfaces
CMD ["comfy", "launch", "--", "--listen", "0.0.0.0"]
