#!/bin/bash
# open-webui.sh - Launch Open-WebUI connected to local tinygrad-llm

podman run -d -p 3000:8080 \
  --add-host=host.docker.internal:host-gateway \
  -e OPENAI_API_BASE_URL=http://host.docker.internal:8000/v1 \
  -e OPENAI_API_KEY=unused \
  --name open-webui \
  ghcr.io/open-webui/open-webui:main

echo "Open-WebUI started at http://localhost:3000"
