# MCP v2.0.0 Server Integration Skill

## Skill Name
`mcp` — Ultimate 3D Studio Embedded MCP v2.0.0 Protocol & Tool Bridge

## Description
Connect external AI agents, Termux scripts, Python tools, and desktop MCP clients to Ultimate 3D Studio's embedded Model Context Protocol (MCP) v2.0.0 server (`protocolVersion: "2024-11-05"`) using JSON-RPC 2.0 over HTTP with 256-bit Bearer token authentication and all 35 native 3D tools.

## Version
`2.0.0`

## Instructions
1. Launch **Ultimate 3D Studio** on Android and start the embedded MCP Server from **AI Studio / MCP Settings**:
   - Local on-device / Termux mode: `http://127.0.0.1:8765/mcp`
   - LAN desktop mode (optional toggle): `http://<android-device-ip>:8765/mcp` (or forward over USB via `adb forward tcp:8765 tcp:8765`)
2. Never hardcode or commit the `u3d_...` Bearer token. Always pass it via environment variables:
   ```bash
   export U3DS_MCP_URL="http://127.0.0.1:8765/mcp"
   export U3DS_MCP_TOKEN="YOUR_MCP_BEARER_TOKEN"
   ```
3. Perform the standard MCP JSON-RPC 2.0 handshake first:
   - `initialize` -> confirms `serverInfo.version == "2.0.0"` and `protocolVersion == "2024-11-05"`
   - `tools/list` -> discovers all 35 registered tools and their JSON schemas
   - `tools/call` -> invokes any tool by `name` and `arguments`
4. Respect per-tool permission categories enforced by the server (`scene_read`, `mesh_create_delete`, `transform_write`, `material_edit`, `project_export`).
5. Validate connectivity quickly using `tools/python/u3ds_mcp_client.py --list-tools` or `node tools/nodejs/mcp-bridge-check.mjs`.

## Capabilities
- **Standard MCP JSON-RPC 2.0 Transport**: HTTP POST to `/mcp` with `Content-Type: application/json` and `Authorization: Bearer <u3d_token>` (constant-time token verification).
- **35 Registered Native Tools**: Complete coverage of scene queries, primitives, transforms, parenting, deformations, sculpting, mesh import/export (`.glb`/`.gltf`/`.obj`), PBR & fur materials, studio lighting, HDRI, camera framing, offscreen viewport PNG/JPEG capture, Timeline animation, and skeletal rigging.
- **Zero-Dependency Reference Clients**: Included Python 3 stdlib client (`tools/python/u3ds_mcp_client.py`) and Node.js 18+ health checker (`tools/nodejs/mcp-bridge-check.mjs`).

## Required Tools
- `get_scene_info`
- `capture_viewport`
- `u3ds_mcp_client` (`tools/python/u3ds_mcp_client.py`)
- `mcp_bridge_check` (`tools/nodejs/mcp-bridge-check.mjs`)

## Dependencies
- `python3` (>= 3.8, standard library only)
- `nodejs` (>= 18.0, optional for Node.js bridge check)

## Supported Platforms
- Android (Termux)
- Linux
- Windows
- macOS

## Execution Workflow
1. Start the MCP Server inside Ultimate 3D Studio and copy the generated Bearer token.
2. Export `U3DS_MCP_URL` and `U3DS_MCP_TOKEN` in your terminal.
3. Run `python3 tools/python/u3ds_mcp_client.py --ping` (or `node tools/nodejs/mcp-bridge-check.mjs`) to verify `2.0.0` handshake and tool count (`35`).
4. Call tools via CLI (`--call <tool> --args '<json>'`) or import `U3dsMcpClient` from `tools/python/u3ds_mcp_client.py` in your automation scripts.

## Examples
```bash
# Verify server handshake and print all 35 tools
export U3DS_MCP_URL="http://127.0.0.1:8765/mcp"
export U3DS_MCP_TOKEN="YOUR_MCP_BEARER_TOKEN"

python3 tools/python/u3ds_mcp_client.py --list-tools
node tools/nodejs/mcp-bridge-check.mjs

# Query active scene info
python3 tools/python/u3ds_mcp_client.py --call get_scene_info --args '{}'
```

## Limitations
- Ultimate 3D Studio must remain active (foreground or allowed background service) while external MCP clients send requests.
- For security, LAN mode should only be enabled on trusted local Wi-Fi networks, and Bearer tokens should be rotated whenever switching hosts.
