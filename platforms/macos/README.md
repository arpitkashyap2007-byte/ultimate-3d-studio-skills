# macOS Setup Guide

Install `ultimate-3d-studio-skills` on Apple Silicon (`arm64`) or Intel (`x86_64`) Macs using Homebrew.

## Install

```bash
bash platforms/macos/install-macos.sh --all
```

Include optional desktop Blender:
```bash
bash platforms/macos/install-macos.sh --all --with-blender
```

## Connect to Ultimate 3D Studio on Android

```bash
# Over USB (recommended)
adb forward tcp:8765 tcp:8765
export U3DS_MCP_URL="http://127.0.0.1:8765/mcp"
export U3DS_MCP_TOKEN="YOUR_MCP_BEARER_TOKEN"

python3 ~/.ultimate3dstudio/tools/python/u3ds_mcp_client.py --list-tools
```
