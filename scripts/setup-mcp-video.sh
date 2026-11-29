#!/usr/bin/env bash
set -euo pipefail
root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
command -v uv >/dev/null
command -v ffmpeg >/dev/null
command -v ffprobe >/dev/null
cd "$root/mcp-servers/mcp-video"
UV_PROJECT_ENVIRONMENT="$root/.venv" uv sync --locked --no-dev
