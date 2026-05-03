#!/bin/bash
# start_chat.sh

CONFIG_PATH="/home/nnon/ai-engine/qwen.config"

echo "==============================================================================="
echo " RUNNER: llama-cli (within ai-engine distrobox)"
echo " MODEL : Qwen 3.6 27B Instruct (Q4_K_M)"
echo " TARGET: Ryzen AI Max+ 392 & Radeon 8060S (Vulkan Acceleration)"
echo "==============================================================================="
echo " MODE  : Interactive Terminal Chat"
echo " USAGE :"
echo "   - Type your message and press Enter."
echo "   - Use '\\' at the end of a line for multi-line input."
echo "   - Ctrl+C to exit."
echo "==============================================================================="

distrobox enter -n ai-engine -- bash -c "
    source $CONFIG_PATH
    /home/nnon/ai-engine/llama.cpp/build/bin/llama-cli \$COMMON_ARGS --conversation --color on
"
