# Installation Guide

This guide covers installing `ultimate-3d-studio-skills` on **Android (Termux)**, **Linux**, **Windows**, and **macOS**.

## Prerequisites

- **Ultimate 3D Studio** installed on your Android device (with embedded MCP v2.0.0 server enabled if running live remote/local MCP automation).
- `git` and `python3` (installed automatically by the platform scripts when missing).
- Optional: `node` (v18+), `ffmpeg` (for video/audio assembly), and desktop `blender` (Linux/Windows/macOS only — never installed on Android Termux).

## 1. Universal Installer (Termux, Linux, macOS)

```bash
bash installers/install.sh --all
```

### Installer Flags

| Flag | Description |
| --- | --- |
| `--all` | Install all 19 skills and configure local workspace at `~/.ultimate3dstudio/` |
| `--skill <name>` | Install a single skill (repeatable, e.g. `--skill 3d-modeling --skill mcp`) |
| `--list` | List all available skills from `manifests/skills.json` |
| `--mcp-url <url>` | Set the MCP endpoint URL in `~/.ultimate3dstudio/mcp-config.json` (default: `http://127.0.0.1:8765/mcp`) |
| `--skip-deps` | Skip OS package manager installation |
| `--dry-run` | Print planned actions without modifying files or packages |
| `--yes` | Non-interactive confirmation |

## 2. Platform-Specific Installers

### Android (Termux)
```bash
bash platforms/termux/install-termux.sh --all
```
- Detects Termux environment (`$PREFIX`, `$TERMUX_VERSION`) and CPU architecture (`aarch64`, `armv7l`, `x86_64`).
- Installs Termux-compatible packages via `pkg`: `git`, `python`, `nodejs-lts`, `ffmpeg`.
- Skips desktop Blender automatically.
- Copies skills into `~/.ultimate3dstudio/skills/` and generates `~/.ultimate3dstudio/mcp-config.json` (with placeholder token — never hardcoded secrets).

### Linux (Debian/Ubuntu, Fedora, Arch)
```bash
bash platforms/linux/install-linux.sh --all
```
- Supports `apt-get`, `dnf`, and `pacman`.
- Optionally installs `blender` when `--with-blender` is passed.

### Windows (PowerShell 5.1 / 7+)
```powershell
powershell -ExecutionPolicy Bypass -File platforms\windows\install-windows.ps1 -All
```
- Uses `winget` when available to check/install `Git.Git`, `Python.Python.3.12`, `OpenJS.NodeJS.LTS`, and `Gyan.FFmpeg`.
- Installs skills into `%USERPROFILE%\.ultimate3dstudio\skills\`.

### macOS (Apple Silicon & Intel)
```bash
bash platforms/macos/install-macos.sh --all
```
- Uses Homebrew (`brew`) to install `git`, `python`, `node`, and `ffmpeg`.
- Optionally installs Blender cask when `--with-blender` is passed.

## 3. Configure MCP Authentication

Never hardcode your MCP Bearer token in scripts. Export it in your shell session or add it to your private shell profile:

```bash
export U3DS_MCP_URL="http://127.0.0.1:8765/mcp"
export U3DS_MCP_TOKEN="YOUR_MCP_BEARER_TOKEN"
```

## 4. Verify Installation

```bash
python3 tools/utilities/validate-skills.py
python3 tools/python/u3ds_mcp_client.py --list-tools
```

## 5. Update or Uninstall

```bash
bash installers/update.sh
bash installers/uninstall.sh
```
