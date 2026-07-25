"""Query the World Model using a multi-turn terminal-interaction format.

Each turn sends exactly one action to the model.  For a typical script
evaluation the conversation looks like:

    Turn 1: write the script to disk (static, no model call)
    Turn 2: ``bash /tmp/test.sh``
    Turn 3: ``echo WP_EXIT_CODE:$?``

The model responds to each turn with an **Environment Observation**.  After
the final turn we parse the observation to extract stdout and the exit code.
"""

from __future__ import annotations

import json
import logging
from pathlib import Path
from typing import Any

import yaml
from openai import OpenAI

from .response_parser import (
    _SCRIPT_PATH_IN_CONTAINER,
    _SENTINEL_LINE,
    parse_terminal_response,
)

log = logging.getLogger(__name__)

_CONFIG_PATH = Path(__file__).parent.parent / "config" / "settings.yaml"

# Llama-3-style header tokens for models (e.g. CWM) served via the raw
# /v1/completions endpoint rather than /v1/chat/completions -- the server
# won't apply a chat template for us, so the conversation has to be
# rendered into a flat prompt string ourselves. Prompting content is
# otherwise IDENTICAL between models -- only the wire format differs.
_LLAMA3_BEGIN = "<|begin_of_text|>"
_LLAMA3_HDR_S = "<|start_header_id|>"
_LLAMA3_HDR_E = "<|end_header_id|>"
_LLAMA3_EOT = "<|eot_id|>"


def _render_completions_prompt(conversation: list[dict[str, str]]) -> str:
    """Render a chat-style conversation (list of {"role", "content"} turns)
    into a flat prompt string using Llama-3 header tokens, for completions-
    API models. The final assistant header is left open (no closing EOT) to
    prompt the model to continue it."""
    parts = [_LLAMA3_BEGIN]
    for turn in conversation:
        parts.append(
            f"{_LLAMA3_HDR_S}{turn['role']}{_LLAMA3_HDR_E}\n\n{turn['content']}{_LLAMA3_EOT}"
        )
    parts.append(f"{_LLAMA3_HDR_S}assistant{_LLAMA3_HDR_E}\n\n")
    return "".join(parts)


def _load_config() -> dict:
    with open(_CONFIG_PATH) as f:
        return yaml.safe_load(f)


def _load_system_prompt(cfg: dict) -> str:
    path = Path(__file__).parent.parent / cfg["simulation"]["system_prompt_file"]
    return path.read_text()


def _script_duration(cfg: dict, category: str) -> float:
    durations = cfg["simulation"].get("duration_by_category", {})
    return durations.get(category, durations.get("default", 5.0))


def _format_turn_prompt(
    turn_idx: int,
    keystrokes: str,
    duration: float,
    hostname: str,
    *,
    include_state: bool = False,
) -> str:
    """Build the user message for a single turn.

    When *include_state* is ``True`` the prompt includes the current
    terminal state line (used for the very first turn).
    """
    action = json.dumps([{"keystrokes": keystrokes, "duration": duration}])

    parts = [
        f"### Turn {turn_idx}", 
        "**Action:**", "```json", action, "```"]
    if include_state:
        parts.insert(1, f"**Current Terminal State:**\n{hostname}")
    return "\n".join(parts)

def _format_turn_observation(hostname: str, observation: str) -> str:
    """Build the assistant message for a single turn."""
    return f"**Environment Observation:**\n{hostname} {observation}\n{hostname}"
    


def simulate(
    script_content: str,
    script_path: str | None = None,
    cfg: dict | None = None,
    category: str = "",
    enable_thinking = True,
    model_key: str = "model",
    with_timing: bool = False,
) -> dict[str, Any]:
    """Send *script_content* to the world model and return parsed terminal output.

    The conversation is carried out over three turns:

    1. Write the script to ``/tmp/test.sh`` — **static**, no model call.
    2. Execute ``bash /tmp/test.sh``.
    3. Echo the exit code via ``echo WP_EXIT_CODE:$?``.

    *model_key* selects which top-level config block to read connection
    info from (``"model"`` by default, or e.g. ``"model2"`` for a second
    model). Prompting is otherwise IDENTICAL regardless of which model is
    targeted -- same system prompt, same turn structure, same hostname.
    The only thing that can differ per model is the wire format: set
    ``api_style: completions`` on that model's config block for a model
    served via the raw completions endpoint (no chat template applied,
    so ``enable_thinking`` doesn't apply either) instead of chat
    completions (the default, ``api_style: chat``).
    """
    if cfg is None:
        cfg = _load_config()

    model = cfg[model_key]

    request_timeout = max(300, model["max_tokens"] // 10 + 60)
    client = OpenAI(
        base_url=model["base_url"],
        api_key=model["api_key"],
        timeout=request_timeout,
        max_retries=0,
    )
    system_prompt = _load_system_prompt(cfg)
    hostname = cfg["simulation"].get("hostname", "root@sandbox:/#")
    duration = _script_duration(cfg, category)
    max_retries = cfg["simulation"].get("max_retries", 3)

    # Turn 1
    write_cmd = (
        f"cat > {_SCRIPT_PATH_IN_CONTAINER} << 'SCRIPT_EOF'\n"
        f"{script_content.rstrip()}\n"
        f"SCRIPT_EOF\n"
    )
    quoted_lines = "\n".join("> " + s for s in script_content.rstrip().split("\n"))
    write_obs = (
        f"cat > {_SCRIPT_PATH_IN_CONTAINER} << 'SCRIPT_EOF'\n"
        f"{quoted_lines}\n"
        f"SCRIPT_EOF\n"
    )
    turn1_prompt = _format_turn_prompt(1, write_cmd, 0.1, hostname, include_state=True)
    turn1_obs = _format_turn_observation(hostname, write_obs)

    log.debug("Turn 1 prompt (static):\n%s", turn1_prompt)
    log.debug("Turn 1 observation (static): %s", turn1_obs)

    conversation: list[dict[str, str]] = [
        {"role": "system", "content": system_prompt},
        {"role": "user", "content": turn1_prompt},
        {"role": "assistant", "content": turn1_obs},
    ]
    
    # Turn 2
    turn2_prompt = _format_turn_prompt(2, f"bash {_SCRIPT_PATH_IN_CONTAINER} && echo {_SENTINEL_LINE}$?\n", duration, hostname)
    if with_timing:
        turn2_prompt = _format_turn_prompt(2, f"time bash {_SCRIPT_PATH_IN_CONTAINER} && echo {_SENTINEL_LINE}$?\n", duration, hostname)

    conversation.append({"role": "user", "content": turn2_prompt})
    
    api_style = model.get("api_style", "chat")

    for attempt in range(1, max_retries + 1):
        try:
            if api_style == "completions":
                # No chat template applied server-side -- render the same
                # conversation into a flat Llama-3-header prompt ourselves.
                # enable_thinking is a chat-template kwarg; it doesn't apply
                # here since there's no chat template involved at all.
                prompt_text = _render_completions_prompt(conversation)
                response = client.completions.create(
                    model=model["name"],
                    prompt=prompt_text,
                    max_tokens=model["max_tokens"],
                    temperature=model["temperature"],
                    stop=[_LLAMA3_EOT],
                )
                choice = response.choices[0]
                raw = choice.text
                if raw is None:
                    raise ValueError(
                        f"model returned text=None "
                        f"(finish_reason={choice.finish_reason!r})"
                    )
            else:
                response = client.chat.completions.create(
                    model=model["name"],
                    messages=conversation,
                    max_tokens=model["max_tokens"],
                    temperature=model["temperature"],
                    extra_body={"chat_template_kwargs": {"enable_thinking": enable_thinking}},
                )
                choice = response.choices[0]
                raw = choice.message.content
                if raw is None:
                    raise ValueError(
                        f"model returned content=None "
                        f"(finish_reason={choice.finish_reason!r})"
                    )
            break
        except Exception as exc:
            log.warning(
                "Attempt %d/%d failed (%s): %s", attempt, max_retries, type(exc).__name__, exc,
            )
            if attempt == max_retries:
                raise

    log.debug("Raw response (%d chars): %s", len(raw), raw[:300])

    parsed_response = parse_terminal_response(raw, hostname)

    return parsed_response
