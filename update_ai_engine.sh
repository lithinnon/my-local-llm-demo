#!/bin/bash

# Update and build script for llama.cpp in ai-engine distrobox
# Optimized for Ryzen AI Max+ 392 and Radeon 8060S (Vulkan)

set -e

CONTAINER_NAME="ai-engine"
REPO_PATH="/home/nnon/ai-engine/llama.cpp"
BUILD_DIR="${REPO_PATH}/build"

echo "--- Updating Fedora inside ${CONTAINER_NAME} ---"
distrobox enter -n "${CONTAINER_NAME}" -- sudo dnf update -y

echo "--- Pulling latest llama.cpp ---"
cd "${REPO_PATH}"
git pull

echo "--- Building llama.cpp with Vulkan support ---"
# Use nproc to determine thread count for build
THREADS=$(nproc)

distrobox enter -n "${CONTAINER_NAME}" -- bash -c "
    cd ${REPO_PATH} && \
    cmake -B build -DGGML_VULKAN=ON -DGGML_NATIVE=ON && \
    cmake --build build --config Release -j ${THREADS}
"

echo "--- Verifying build and Vulkan support ---"
distrobox enter -n "${CONTAINER_NAME}" -- "${BUILD_DIR}/bin/llama-cli" --list-devices

echo "--- Done! ---"
