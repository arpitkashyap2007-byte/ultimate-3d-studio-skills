# Windows Setup Guide

Install `ultimate-3d-studio-skills` on Windows 10/11 (PowerShell 5.1 or PowerShell 7+).

## Install All Skills

```powershell
powershell -ExecutionPolicy Bypass -File platforms\windows\install-windows.ps1 -All
```

Install specific skills only:
```powershell
powershell -ExecutionPolicy Bypass -File platforms\windows\install-windows.ps1 -Skill 3d-modeling,mcp
```

Include optional desktop Blender:
```powershell
powershell -ExecutionPolicy Bypass -File platforms\windows\install-windows.ps1 -All -WithBlender
```

## Connect to Ultimate 3D Studio on Android

### Option A: USB Port Forwarding
```powershell
adb forward tcp:8765 tcp:8765
$env:U3DS_MCP_URL = "http://127.0.0.1:8765/mcp"
$env:U3DS_MCP_TOKEN = "YOUR_MCP_BEARER_TOKEN"
python "$env:USERPROFILE\.ultimate3dstudio\tools\python\u3ds_mcp_client.py" --list-tools
```

### Option B: Local Wi-Fi (LAN Mode)
```powershell
$env:U3DS_MCP_URL = "http://192.168.1.42:8765/mcp"
$env:U3DS_MCP_TOKEN = "YOUR_MCP_BEARER_TOKEN"
python "$env:USERPROFILE\.ultimate3dstudio\tools\python\u3ds_mcp_client.py" --list-tools
```
