#!/bin/bash
# start_server.sh

CONFIG_PATH="/home/nnon/ai-engine/qwen.config"

echo "==============================================================================="
echo " RUNNER: llama-server (within ai-engine distrobox)"
echo " MODEL : Qwen 3.6 27B Instruct (Q4_K_M)"
echo " TARGET: Ryzen AI Max+ 392 & Radeon 8060S (Vulkan Acceleration)"
echo "==============================================================================="
echo " STATUS: OpenAI-Compatible API starting at http://0.0.0.0:8080"
echo " USAGE :"
echo "   1. Browser : Open http://0.0.0.0:8080 for built-in Web UI"
echo "   2. API Endpoints:"
echo "      - Chat Completions: http://0.0.0.0:8080/v1/chat/completions"
echo "      - Models:           http://0.0.0.0:8080/v1/models"
echo "   3. OpenCode/Claude Code Config:"
echo "      baseURL: http://0.0.0.0:8080/v1"
echo "      apiKey : sk-local"
echo "==============================================================================="

distrobox enter -n ai-engine -- bash -c "
    source $CONFIG_PATH
    /home/nnon/ai-engine/llama.cpp/build/bin/llama-server \$COMMON_ARGS --host 0.0.0.0 --port 8080
"
