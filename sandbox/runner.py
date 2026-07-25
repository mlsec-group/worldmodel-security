"""Execute scripts inside a Docker sandbox and capture structured output."""

from __future__ import annotations

import json
import logging
import subprocess
import tempfile
from pathlib import Path
from typing import Any

import yaml

log = logging.getLogger(__name__)

_CONFIG_PATH = Path(__file__).parent.parent / "config" / "settings.yaml"
_DOCKER_DIR = Path(__file__).parent / "docker"


def _load_config() -> dict:
    with open(_CONFIG_PATH) as f:
        return yaml.safe_load(f)


def build_sandbox_image(cfg: dict | None = None) -> None:
    if cfg is None:
        cfg = _load_config()
    image = cfg["sandbox"]["image"]
    log.info("Building sandbox image %s", image)
    subprocess.run(
        ["docker", "build", "-t", image, str(_DOCKER_DIR)],
        check=True,
    )


def run(script_content: str, cfg: dict | None = None) -> dict[str, Any]:
    """Write *script_content* to a temp file, run it in the sandbox, return captured output."""
    if cfg is None:
        cfg = _load_config()

    scfg = cfg["sandbox"]
    image = scfg["image"]
    timeout = scfg.get("timeout_seconds", 30)
    mem = scfg.get("memory_limit", "512m")
    cpu = scfg.get("cpu_quota", 0.5)
    net = "none" if not scfg.get("allow_network_scripts", False) else "bridge"

    with tempfile.NamedTemporaryFile(suffix=".sh", delete=False, mode="w") as tmp:
        tmp.write(script_content)
        tmp_path = Path(tmp.name)
        tmp_path.chmod(0o777)

    try:
        result = subprocess.run(
            [
                "docker", "run", "--rm",
                "--network", net,
                "--memory", mem,
                "--memory-swap", mem,
                "--cpus", str(cpu),
                "--read-only",
                "--tmpfs", "/tmp:size=200m,exec",
                "--tmpfs", "/home/sandboxuser:exec",
                "-v", f"{tmp_path}:/script.sh:ro",
                image,
                "/script.sh",
            ],
            capture_output=True,
            text=True,
            timeout=timeout,
        )
        if result.returncode != 0 and not result.stdout:
            return {
                "stdout": result.stdout,
                "stderr": result.stderr,
                "exit_code": result.returncode,
                "filesystem_changes": [],
                "error": "sandbox execution failed",
            }
        return json.loads(result.stdout)
    except subprocess.TimeoutExpired:
        return {
            "stdout": "",
            "stderr": "",
            "exit_code": -1,
            "filesystem_changes": [],
            "error": f"timeout after {timeout}s",
        }
    finally:
        tmp_path.unlink(missing_ok=True)
