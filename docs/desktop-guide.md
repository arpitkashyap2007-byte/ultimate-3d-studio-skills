# Desktop Guide (Linux, Windows & macOS)

Connect your Linux, Windows, or macOS workstation to **Ultimate 3D Studio** on Android to drive 3D builds from desktop AI agents, edit exported `.glb` models in desktop Blender, or encode high-bitrate videos with FFmpeg.

## Connecting to Your Android Device

### Method 1: USB Tunnel via ADB (Most Secure & Fastest)
1. Enable USB Debugging on your Android device and connect via USB.
2. Start Ultimate 3D Studio's MCP server in default localhost mode (`127.0.0.1:8765`).
3. Forward port `8765` on your computer:
   ```bash
   adb forward tcp:8765 tcp:8765
   ```
4. Export environment variables:
   - Linux/macOS:
     ```bash
     export U3DS_MCP_URL="http://127.0.0.1:8765/mcp"
     export U3DS_MCP_TOKEN="YOUR_MCP_BEARER_TOKEN"
     ```
   - Windows PowerShell:
     ```powershell
     $env:U3DS_MCP_URL = "http://127.0.0.1:8765/mcp"
     $env:U3DS_MCP_TOKEN = "YOUR_MCP_BEARER_TOKEN"
     ```

### Method 2: Trusted Local Wi-Fi (LAN Mode)
1. Enable **LAN Binding (`0.0.0.0:8765`)** in Ultimate 3D Studio's MCP settings on a trusted home/studio Wi-Fi network.
2. Set `U3DS_MCP_URL` to `http://<android-lan-ip>:8765/mcp`.

## Optional Desktop Blender Round-Trip

Install Blender during setup (`--with-blender` on Linux/macOS or `-WithBlender` on Windows), then convert any exported Ultimate 3D Studio `.glb` into a `.blend` project:

```bash
blender --background --python tools/blender/import-u3ds-glb.py -- \
  --input studio_export.glb --output studio_scene.blend
```

To send edits back to Ultimate 3D Studio, export `.glb` from Blender and call `import_mesh` via `u3ds_mcp_client.py`.
