#!/usr/bin/env python3
"""
End-to-end example: Build a lit PBR showcase scene in Ultimate 3D Studio via MCP v2.0.0.
"""

from __future__ import annotations

import sys
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO_ROOT / "tools" / "python"))

from u3ds_mcp_client import U3dsMcpClient, save_first_image_block  # noqa: E402


def main() -> int:
    client = U3dsMcpClient()
    init = client.initialize()
    print(f"Connected to {init.get('serverInfo', {}).get('name')} v{init.get('serverInfo', {}).get('version')}")

    # 1. Create scene root and studio floor
    client.call_tool("create_primitive", {"primitive": "empty", "name": "ShowcaseRoot", "position": [0, 0, 0]})
    client.call_tool(
        "create_primitive",
        {"primitive": "plane", "name": "StudioFloor", "position": [0, 0, 0], "scale": [8, 1, 8]},
    )
    client.call_tool(
        "set_material_properties",
        {"target": "StudioFloor", "baseColorHex": "#232730", "metallic": 0.0, "roughness": 0.65},
    )

    # 2. Tapered marble pedestal
    client.call_tool(
        "create_primitive",
        {
            "primitive": "cylinder",
            "name": "MarblePedestal",
            "position": [0, 0.5, 0],
            "scale": [0.75, 1.0, 0.75],
            "segments": 32,
            "smoothShading": True,
        },
    )
    client.call_tool("deform_mesh", {"target": "MarblePedestal", "mode": "taper", "amount": -0.18, "axis": "Y"})
    client.call_tool(
        "set_material_properties",
        {
            "target": "MarblePedestal",
            "baseColorHex": "#EAE6DF",
            "proceduralTexture": "marble",
            "proceduralSecondaryColor": "#8C8A84",
            "proceduralScale": 4.0,
            "roughness": 0.25,
        },
    )
    client.call_tool("set_parent", {"child": "MarblePedestal", "parent": "ShowcaseRoot", "keepWorldTransform": True})

    # 3. Sculpted gold torus knot artifact
    client.call_tool(
        "create_primitive",
        {
            "primitive": "torus",
            "name": "GoldArtifact",
            "position": [0, 1.45, 0],
            "rotation": [25, 30, 0],
            "scale": [0.65, 0.65, 0.65],
            "smoothShading": True,
        },
    )
    client.call_tool("subdivide_mesh", {"target": "GoldArtifact", "levels": 1, "smooth": True})
    client.call_tool("deform_mesh", {"target": "GoldArtifact", "mode": "twist", "amount": 90, "axis": "Y"})
    client.call_tool(
        "set_material_properties",
        {"target": "GoldArtifact", "baseColorHex": "#D9AE3B", "metallic": 0.96, "roughness": 0.18},
    )
    client.call_tool("set_parent", {"child": "GoldArtifact", "parent": "ShowcaseRoot", "keepWorldTransform": True})

    # 4. Studio HDRI + 3-point lighting
    client.call_tool("set_shading_mode", {"mode": "RENDERED"})
    client.call_tool("set_environment_hdri", {"preset": "studio", "intensity": 1.0, "rotation": 20})
    client.call_tool(
        "create_light",
        {
            "type": "key",
            "name": "KeyLight",
            "position": [3.2, 4.0, 2.8],
            "target": [0, 1.1, 0],
            "colorHex": "#FFF4E4",
            "intensity": 2.6,
            "castShadows": True,
            "softShadowRadius": 2.0,
        },
    )
    client.call_tool(
        "create_light",
        {
            "type": "rim",
            "name": "RimLight",
            "position": [-2.8, 3.0, -3.2],
            "target": [0, 1.2, 0],
            "colorHex": "#B6DCFF",
            "intensity": 2.0,
        },
    )

    # 5. Frame and capture visual verification image
    client.call_tool("frame_camera", {"target": "GoldArtifact", "cameraAngle": "three_quarter", "padding": 1.8})
    capture = client.call_tool(
        "capture_viewport",
        {"cameraAngle": "current", "format": "png", "width": 768, "height": 768},
    )
    out_file = Path(__file__).resolve().parent / "preview.png"
    if save_first_image_block(capture, out_file):
        print(f"Captured showcase preview -> {out_file}")

    client.call_tool("save_project", {})
    print("Scene saved.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
