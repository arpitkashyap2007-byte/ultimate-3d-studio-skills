#!/usr/bin/env python3
"""
End-to-end example: Build a stylized furry fox bust/body with micro-detail eyes
and bind it to an armature rig in Ultimate 3D Studio via MCP v2.0.0.
"""

from __future__ import annotations

import sys
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO_ROOT / "tools" / "python"))

from u3ds_mcp_client import U3dsMcpClient, save_first_image_block  # noqa: E402


def main() -> int:
    client = U3dsMcpClient()
    client.initialize()

    # Root empty + torso
    client.call_tool("create_primitive", {"primitive": "empty", "name": "FoxRoot", "position": [0, 0, 0]})
    client.call_tool(
        "create_primitive",
        {
            "primitive": "sphere",
            "name": "FoxTorso",
            "position": [0, 0.65, 0],
            "scale": [0.42, 0.36, 0.68],
            "smoothShading": True,
        },
    )
    client.call_tool("subdivide_mesh", {"target": "FoxTorso", "levels": 2, "smooth": True})
    client.call_tool(
        "sculpt_displace",
        {
            "target": "FoxTorso",
            "mode": "fur_bump",
            "strength": 0.025,
            "frequency": 5.5,
            "combDirection": [0, -0.4, -0.9],
        },
    )
    client.call_tool(
        "fur_shell_material",
        {
            "target": "FoxTorso",
            "enabled": True,
            "furLength": 0.055,
            "furDensity": 0.85,
            "baseColorHex": "#B94E18",
            "furTipColor": "#F2A65A",
            "roughness": 0.82,
        },
    )
    client.call_tool("set_parent", {"child": "FoxTorso", "parent": "FoxRoot", "keepWorldTransform": True})

    # Head + snout + ears
    client.call_tool(
        "create_primitive",
        {
            "primitive": "sphere",
            "name": "FoxHead",
            "position": [0, 1.02, 0.56],
            "scale": [0.28, 0.25, 0.30],
            "smoothShading": True,
        },
    )
    client.call_tool(
        "fur_shell_material",
        {
            "target": "FoxHead",
            "enabled": True,
            "furLength": 0.04,
            "furDensity": 0.8,
            "baseColorHex": "#C2551C",
            "furTipColor": "#F5B06B",
            "roughness": 0.8,
        },
    )
    client.call_tool("set_parent", {"child": "FoxHead", "parent": "FoxTorso", "keepWorldTransform": True})

    # Fine-detail eyes with glossy corneas and tiny specular pupils
    for side, x_pos in (("L", -0.105), ("R", 0.105)):
        eye_name = f"FoxEye_{side}"
        pupil_name = f"FoxPupil_{side}"
        client.call_tool(
            "create_primitive",
            {
                "primitive": "sphere",
                "name": eye_name,
                "position": [x_pos, 1.07, 0.80],
                "scale": [0.042, 0.042, 0.036],
                "smoothShading": True,
            },
        )
        client.call_tool(
            "set_material_properties",
            {"target": eye_name, "baseColorHex": "#C87D22", "metallic": 0.0, "roughness": 0.06},
        )
        client.call_tool("set_parent", {"child": eye_name, "parent": "FoxHead", "keepWorldTransform": True})

        client.call_tool(
            "create_primitive",
            {
                "primitive": "sphere",
                "name": pupil_name,
                "position": [x_pos, 1.07, 0.832],
                "scale": [0.015, 0.022, 0.012],
                "smoothShading": True,
            },
        )
        client.call_tool(
            "set_material_properties",
            {"target": pupil_name, "baseColorHex": "#0A0A0D", "metallic": 0.0, "roughness": 0.03},
        )
        client.call_tool("set_parent", {"child": pupil_name, "parent": eye_name, "keepWorldTransform": True})

    # Create quadruped armature, bind torso, and pose spine gently
    client.call_tool("create_armature", {"name": "FoxRig", "preset": "quadruped", "position": [0, 0, 0]})
    client.call_tool("bind_mesh_to_armature", {"mesh": "FoxTorso", "armature": "FoxRig"})
    client.call_tool("pose_bone", {"bone": "spine", "rotation": [5, 10, 0]})

    client.call_tool("set_shading_mode", {"mode": "RENDERED"})
    client.call_tool("set_environment_hdri", {"preset": "meadow", "intensity": 1.0})
    client.call_tool("frame_camera", {"target": "FoxHead", "cameraAngle": "three_quarter", "padding": 2.2})
    shot = client.call_tool("capture_viewport", {"cameraAngle": "current", "format": "png", "width": 768, "height": 768})

    out_path = Path(__file__).resolve().parent / "fox_preview.png"
    if save_first_image_block(shot, out_path):
        print(f"Saved character preview -> {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
