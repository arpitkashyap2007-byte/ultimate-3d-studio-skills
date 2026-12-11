# Android Termux Guide

Running `ultimate-3d-studio-skills` inside **Termux** lets you control Ultimate 3D Studio locally on the same Android phone or tablet — no PC or Wi-Fi required.

## 1. Install Termux Packages & Skills

```bash
pkg update -y && pkg install -y git
git clone https://github.com/<your-username>/ultimate-3d-studio-skills.git
cd ultimate-3d-studio-skills
bash platforms/termux/install-termux.sh --all
```

The Termux installer:
- Detects your CPU architecture (`aarch64`, `armv7l`, or `x86_64`).
- Installs only Android-compatible packages: `git`, `python`, `nodejs-lts`, and `ffmpeg`.
- Explicitly skips desktop Blender.
- Writes `~/.ultimate3dstudio/mcp-config.json` configured for `http://127.0.0.1:8765/mcp`.

## 2. Start Ultimate 3D Studio's Embedded MCP Server

1. Open **Ultimate 3D Studio**.
2. Go to **AI Studio / MCP Server**.
3. Tap **Start Server** (keep it in localhost mode `127.0.0.1:8765` for maximum security).
4. Copy the generated Bearer token (`u3d_...`).

## 3. Authenticate & Run Your First Script

```bash
export U3DS_MCP_URL="http://127.0.0.1:8765/mcp"
export U3DS_MCP_TOKEN="YOUR_MCP_BEARER_TOKEN"

python3 ~/.ultimate3dstudio/tools/python/u3ds_mcp_client.py --list-tools
python3 examples/create-3d-scene/build_scene.py
```

## 4. Keep Android from Suspending Ultimate 3D Studio

When switching between Termux and Ultimate 3D Studio:
- Use Android **Split Screen** or **Freeform Window** mode so Ultimate 3D Studio's OpenGL ES viewport stays live while Termux runs scripts and calls `capture_viewport`.
- Disable aggressive battery optimization for Termux and Ultimate 3D Studio if running long multi-frame video render pipelines.
