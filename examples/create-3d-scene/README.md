# Example: Create a Lit 3D Showcase Scene

Builds a stylized studio pedestal with a sculpted metallic artifact, applies PBR materials, configures a studio HDRI + 3-point lighting rig, frames the camera, and captures a visual inspection PNG via Ultimate 3D Studio's MCP v2.0.0 server.

## Run

```bash
export U3DS_MCP_URL="http://127.0.0.1:8765/mcp"
export U3DS_MCP_TOKEN="YOUR_MCP_BEARER_TOKEN"

python3 examples/create-3d-scene/build_scene.py
```

Output preview is saved to `examples/create-3d-scene/preview.png`.
