#!/bin/bash
# run.sh - OpenAI Compatible Server for Agents/UI
# Hardware: Ryzen AI Max+ 392 (Strix Halo) / 32GB RAM

# Ensure local cache directory exists on host
mkdir -p ~/.cache/tinygrad

# Port 8000 is exposed for external harnesses
podman run --rm -it \
  -p 8000:8000 \
  --device=/dev/kfd \
  --device=/dev/dri \
  --security-opt label=disable \
  -v ~/.cache/huggingface/hub:/models \
  -v ~/.cache/tinygrad:/root/.cache/tinygrad \
  -e BEAM=3 \
  -e HALF=1 \
  tinygrad-llm --model /models/Qwen3.6-35B-A3B-UD-Q4_K_M.gguf --max_context 10240 --warmup --serve
