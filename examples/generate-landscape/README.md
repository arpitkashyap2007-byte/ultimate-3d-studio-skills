# Example: Generate an Alpine Lake Landscape

Declarative MCP v2.0.0 tool sequence (`landscape_workflow.json`) that creates a displaced mountain terrain, reflective lake water plane, warm sunset HDRI, directional sun light, and framing shot.

## Run Step-by-Step

```bash
export U3DS_MCP_URL="http://127.0.0.1:8765/mcp"
export U3DS_MCP_TOKEN="YOUR_MCP_BEARER_TOKEN"

python3 - <<'PY'
import json, sys
from pathlib import Path

sys.path.insert(0, "tools/python")
from u3ds_mcp_client import U3dsMcpClient, save_first_image_block

steps = json.loads(Path("examples/generate-landscape/landscape_workflow.json").read_text())["steps"]
client = U3dsMcpClient()
client.initialize()

for step in steps:
    print(f"-> {step['tool']}")
    res = client.call_tool(step["tool"], step["arguments"])
    if step["tool"] == "capture_viewport":
        save_first_image_block(res, Path("examples/generate-landscape/alpine_preview.png"))
PY
```
