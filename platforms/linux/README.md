# Linux Setup Guide

Install `ultimate-3d-studio-skills` on Ubuntu, Debian, Fedora, Arch Linux, and compatible distributions.

## Install

```bash
bash platforms/linux/install-linux.sh --all
```

Include optional desktop Blender for `.glb` round-trip workflows:
```bash
bash platforms/linux/install-linux.sh --all --with-blender
```

## Connecting Linux to Ultimate 3D Studio on Android

### Option A: USB Port Forwarding (Recommended — works without LAN exposure)
```bash
adb forward tcp:8765 tcp:8765
export U3DS_MCP_URL="http://127.0.0.1:8765/mcp"
export U3DS_MCP_TOKEN="YOUR_MCP_BEARER_TOKEN"
python3 ~/.ultimate3dstudio/tools/python/u3ds_mcp_client.py --list-tools
```

### Option B: Trusted Local Wi-Fi (LAN Mode)
Enable LAN mode in Ultimate 3D Studio's MCP Server settings, then point `U3DS_MCP_URL` at your phone's local IP:
```bash
export U3DS_MCP_URL="http://192.168.1.42:8765/mcp"
export U3DS_MCP_TOKEN="YOUR_MCP_BEARER_TOKEN"
```
