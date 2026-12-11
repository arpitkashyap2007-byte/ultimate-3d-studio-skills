# Troubleshooting Guide

## 1. Connection Refused (`127.0.0.1:8765`)
- Verify the **MCP Server** toggle is turned **ON** inside Ultimate 3D Studio -> **AI Studio / MCP Server**.
- If connecting from a PC over USB, confirm you ran `adb forward tcp:8765 tcp:8765`.
- If connecting over Wi-Fi, verify **LAN Mode** is enabled in the app and both devices are on the same local subnet without AP isolation.

## 2. HTTP 401 Unauthorized
- Your `U3DS_MCP_TOKEN` does not match the active session token in Ultimate 3D Studio.
- Copy the fresh `u3d_...` token from the app and re-export `U3DS_MCP_TOKEN` in your terminal.
- Check for trailing spaces or missing `Bearer ` prefix if calling the HTTP endpoint manually.

## 3. `capture_viewport` Returns Blank or Stale Frame on Android
- Keep Ultimate 3D Studio's viewport visible (foreground or Android Split Screen) when capturing frames from Termux so Android's OpenGL ES surface remains active.
- Ensure you called `frame_camera` so the subject is inside the camera frustum.

## 4. `ffmpeg: command not found`
- Run the platform installer (`bash platforms/termux/install-termux.sh --deps-only` on Termux, or your OS package manager) to install FFmpeg.

## 5. Desktop Blender Script Fails on Android Termux
- Desktop Blender (`bpy`) is intentionally unsupported on Android Termux. Use `export_mesh` (`.glb`) on Android and run `tools/blender/import-u3ds-glb.py` on a Linux, Windows, or macOS machine.

## 6. Validator Reports Errors After Custom Edits
- Run `python3 tools/utilities/validate-skills.py` to see exact missing sections, unknown tool names, or accidental secret patterns.
