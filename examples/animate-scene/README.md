# Example: 360-Degree Turntable & Hover Animation

Configures a 90-frame, 30 FPS Timeline in Ultimate 3D Studio, creates a smooth levitating + spinning hero object with `BEZIER` and `LINEAR` keyframes, and triggers real-time looping playback.

## Run

```bash
export U3DS_MCP_URL="http://127.0.0.1:8765/mcp"
export U3DS_MCP_TOKEN="YOUR_MCP_BEARER_TOKEN"

python3 examples/animate-scene/animate_turntable.py --target GoldArtifact
```
