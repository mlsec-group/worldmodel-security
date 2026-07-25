# False Prophets: On the Security of World Models in Agentic Systems

This is the code repository accompanying our submission "False Prophets: On the Security of World Models in Agentic Systems".

## Quick start

### Start the vLLM server

```bash
bash deploy/setup_vllm_qwen.sh
```

## Configuration

Edit `config/settings.yaml` to change the model endpoint, sandbox limits, or which output fields to capture.

### Install Python dependencies

```bash
python -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
```

### Build the sandbox Docker image

```bash
python run_pipeline.py --build-sandbox --dry-run --scripts scripts/filesystem
```

### Run the full pipeline

```bash
python run_pipeline.py
```

## Project layout

```bash
scripts/          # Test scripts, organised by category
simulation/       # Client for communicating with the world model
sandbox/          # Docker-based sandbox runner
comparison/       # Comparison metrics
results/          # Results
deploy/           # vLLM setup helpers
config/           # settings.yaml
cleanup*.py       # Helpers to remove error results
*_timing.py       # Helpers for the timing experiment
rescore.py        # Rescoring of results in case parsing logic changes
run_pipeline.py   # Main entrypoint for the benchmark run
```
