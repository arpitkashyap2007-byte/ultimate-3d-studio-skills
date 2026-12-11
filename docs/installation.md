# Detailed Installation Guide

`ultimate-3d-studio-skills` deploys portable skill definitions (`SKILL.md`), JSON manifests, and companion MCP/FFmpeg/Blender utilities into `~/.ultimate3dstudio` (or `%USERPROFILE%\.ultimate3dstudio` on Windows) without modifying your Android project or polluting system directories.

## Choosing Your Installer

| Platform | Command |
| --- | --- |
| Android (Termux) | `bash platforms/termux/install-termux.sh --all` |
| Linux | `bash platforms/linux/install-linux.sh --all` |
| macOS | `bash platforms/macos/install-macos.sh --all` |
| Windows | `powershell -ExecutionPolicy Bypass -File platforms\windows\install-windows.ps1 -All` |
| Auto-detect (Unix/Termux) | `bash installers/install.sh --all` |

## Selective Skill Installation

Install only the skills you need:
```bash
bash installers/install.sh --list
bash installers/install.sh --skill 3d-modeling --skill materials --skill mcp
```

On Windows:
```powershell
powershell -ExecutionPolicy Bypass -File platforms\windows\install-windows.ps1 -Skill 3d-modeling,materials,mcp
```

## Dry-Run Mode

Preview every package manager command and file copy without changing your system:
```bash
bash installers/install.sh --all --dry-run
```

## Updating & Uninstalling

- **Update** (pulls latest commits if cloned via Git and refreshes `~/.ultimate3dstudio`):
  ```bash
  bash installers/update.sh
  ```
- **Uninstall** (removes `~/.ultimate3dstudio` while keeping system packages intact):
  ```bash
  bash installers/uninstall.sh
  ```
