#!/bin/bash
# build.sh

# Ensure the best all-rounder format is in our cache/mount point
hf download unsloth/Qwen3.6-35B-A3B-GGUF Qwen3.6-35B-A3B-UD-Q4_K_M.gguf

# Build the tinygrad-llm container
podman build -t tinygrad-llm .
