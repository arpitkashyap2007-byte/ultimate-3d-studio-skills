# Android (Termux) Setup Guide

Run `ultimate-3d-studio-skills` natively on your Android phone or tablet alongside **Ultimate 3D Studio** using **Termux** over local loopback (`http://127.0.0.1:8765/mcp`).

## Supported Architectures
- `aarch64` (64-bit ARM — most modern Android devices)
- `armv7l` (32-bit ARM)
- `x86_64` (Android emulators / x86 tablets)

## Packages Installed
- `git`
- `python` (Python 3 — runs the zero-dependency MCP v2.0.0 client and validator)
- `nodejs-lts` (runs the Node.js MCP health check & JS agent tools)
- `ffmpeg` (encodes rendered PNG sequences to MP4 and muxes WAV/AAC audio)

> **Note**: Desktop Blender is **never** installed on Termux because desktop Blender binaries are incompatible with Android. Use `.glb`/`.obj` import/export tools if transferring assets to a desktop PC.

## Quick Install

```bash
pkg update -y && pkg install -y git
git clone https://github.com/<your-username>/ultimate-3d-studio-skills.git
cd ultimate-3d-studio-skills
bash platforms/termux/install-termux.sh --all
```

Install a single skill only:
```bash
bash platforms/termux/install-termux.sh --skill 3d-modeling --skill mcp
```

## Connect to Ultimate 3D Studio on the Same Device

1. Open **Ultimate 3D Studio** -> **AI Studio / MCP Server** and tap **Start Server**.
2. Copy the session Bearer token (`u3d_...`).
3. Switch to Termux and run:
   ```bash
   export U3DS_MCP_URL="http://127.0.0.1:8765/mcp"
   export U3DS_MCP_TOKEN="YOUR_MCP_BEARER_TOKEN"
   python3 ~/.ultimate3dstudio/tools/python/u3ds_mcp_client.py --list-tools
   ```

## Storage Access (Optional)
If you want Termux to read/write exported `.glb`, `.png`, or `.mp4` files in Android shared storage:
```bash
termux-setup-storage
```
