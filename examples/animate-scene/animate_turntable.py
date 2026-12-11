#!/usr/bin/env python3
"""
End-to-end example: Keyframe a smooth 90-frame 360-degree turntable + gentle hover
directly on Ultimate 3D Studio's Timeline via MCP v2.0.0.
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO_ROOT / "tools" / "python"))

from u3ds_mcp_client import U3dsMcpClient  # noqa: E402


def main() -> int:
    parser = argparse.ArgumentParser(description="Keyframe a 360-degree turntable animation.")
    parser.add_argument("--target", default="TurntableHero", help="Target object name (created if missing)")
    parser.add_argument("--fps", type=int, default=30, help="Timeline FPS (default: 30)")
    args = parser.parse_args()

    client = U3dsMcpClient()
    client.initialize()

    # Create target object if not already present
    scene_info = client.call_tool("get_scene_info", {})
    scene_text = str(scene_info)
    if args.target not in scene_text:
        client.call_tool(
            "create_primitive",
            {
                "primitive": "icosphere",
                "name": args.target,
                "position": [0, 1.2, 0],
                "scale": [0.7, 0.7, 0.7],
                "smoothShading": True,
            },
        )
        client.call_tool(
            "set_material_properties",
            {"target": args.target, "baseColorHex": "#4F8EF7", "metallic": 0.75, "roughness": 0.22},
        )

    # Configure 3-second seamless loop (90 frames @ 30 FPS)
    client.call_tool("set_timeline_range", {"startFrame": 1, "endFrame": 90, "fps": args.fps})

    keyframes = [
        (1, [0, 1.20, 0], [0, 0, 0]),
        (30, [0, 1.38, 0], [0, 120, 0]),
        (60, [0, 1.12, 0], [0, 240, 0]),
        (90, [0, 1.20, 0], [0, 360, 0]),
    ]

    for frame, pos, rot in keyframes:
        client.call_tool("set_current_frame", {"frame": frame})
        client.call_tool("transform_object", {"target": args.target, "position": pos, "rotation": rot})
        client.call_tool(
            "insert_keyframe",
            {
                "target": args.target,
                "frame": frame,
                "properties": ["position", "rotation"],
                "interpolation": "BEZIER",
            },
        )

    client.call_tool("set_current_frame", {"frame": 1})
    client.call_tool("play_animation", {"playing": True, "loop": True})
    print(f"Animated '{args.target}' across frames 1..90 at {args.fps} FPS and started looping playback.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
