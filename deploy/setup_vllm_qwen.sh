#!/bin/bash
# Requirements: CUDA 12.x, vLLM >= 0.6.0, ~80GB VRAM across GPUs.

set -euo pipefail

MODEL_ID="Qwen/Qwen-AgentWorld-35B-A3B"
PORT=8000
API_KEY="token-worldpeace"
TP=${TENSOR_PARALLEL:-1}

pip install --quiet "vllm>=0.6.0" huggingface_hub

echo "[*] Downloading model weights (first run only)..."
huggingface-cli download "$MODEL_ID" --local-dir ~/.cache/huggingface/hub/"$MODEL_ID"

echo "[*] Starting vLLM server on port $PORT with TP=$TP..."
exec python -m vllm.entrypoints.openai.api_server \
  --model "$MODEL_ID" \
  --tensor-parallel-size "$TP" \
  --port "$PORT" \
  --api-key "$API_KEY" \
  --served-model-name worldmodel \
  --enable-chunked-prefill \
  --max-model-len 32768 \
  --trust-remote-code \
  --dtype bfloat16 \
  2>&1 | tee ~/.worldpeace_vllm.log
