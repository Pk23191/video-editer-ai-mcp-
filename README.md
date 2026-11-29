# Nexora Clip Studio

This workspace pins 15 upstream repositories as Git submodules. The `mcp-servers`, `ai-models`, and `editing-engines` directories mirror the cloud workspace layout.

## Get the workspace

```bash
git clone https://github.com/Pk23191/video-editer-ai-mcp-.git
cd video-editer-ai-mcp-
git submodule update --init mcp-servers/mcp-video
```

To fetch all pinned components, run `git submodule update --init`. Each upstream project documents its own runtime requirements.

## Run the video editing MCP server

Install Python 3.11 or later, uv, FFmpeg, and FFprobe. Then run:

```bash
./scripts/setup-mcp-video.sh
./.venv/bin/mcp-video
```

Configure your MCP client to launch the absolute path to `.venv/bin/mcp-video` as a local stdio server. Pass absolute paths to media files. Keep source uploads in `attachments/` and renders in `output/` if storing them in this workspace.
