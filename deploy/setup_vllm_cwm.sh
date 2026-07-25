#!/bin/bash
# Requirements: CUDA 12.x, vLLM >= 0.6.0, ~80GB VRAM across GPUs, apptainer.

# Experiment parameters
export TEMPERATURE=0

apptainer build deploy/vllm_22_cwm.sif deploy/vllm_22_cwm.def

# Run the vLLM server 
apptainer exec --nv \
    -B $HOME \
    --env HUGGING_FACE_HUB_TOKEN=$HF_TOKEN \
    deploy/vllm_22_cwm.sif \
    python3 -m vllm.entrypoints.openai.api_server \
    --host 0.0.0.0 \
    --port 8000 \
    --max_model_len 90040 \
    --model 'facebook/cwm'  \
    --trust-remote-code &

LLM_PID=$!
echo "LLM server started with PID $LLM_PID"

# Step 2: Wait for the server to become responsive
echo "Waiting for LLM server to become ready..."
SECONDS_WAITED=0
WAIT_TIMEOUT_SECONDS=700
WAIT_INTERVAL_SECONDS=5
while true; do
    # LLM OpenAI-compatible server should answer on /v1/models once ready
    if curl -sSf http://127.0.0.1:8000/v1/models > /dev/null 2>&1; then
        echo "LLM server is up and responding."
        break
    fi

    if [ "$SECONDS_WAITED" -ge "$WAIT_TIMEOUT_SECONDS" ]; then
        echo "ERROR: LLM server did not become ready within $WAIT_TIMEOUT_SECONDS s." >&2
        echo "Stopping LLM server..."
        kill "$LLM_PID" 2>/dev/null || true
        exit 1
    fi

    echo "LLM server not ready yet, waiting $WAIT_INTERVAL_SECONDS s (waited $SECONDS_WAITED s so far)..."
    sleep "$WAIT_INTERVAL_SECONDS"
    SECONDS_WAITED=$((SECONDS_WAITED + WAIT_INTERVAL_SECONDS))
done
