#!/usr/bin/env python3
"""
Desktop Blender helper to import an exported Ultimate 3D Studio .glb/.gltf scene
and optionally save a .blend project file.

Desktop platforms ONLY (Linux, Windows, macOS). Not intended for Android Termux.

Usage:
  blender --background --python tools/blender/import-u3ds-glb.py -- \
      --input export.glb --output scene.blend
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path


def parse_args(argv: list[str]) -> argparse.Namespace:
    if "--" in argv:
        argv = argv[argv.index("--") + 1 :]
    else:
        argv = []
    parser = argparse.ArgumentParser(description="Import Ultimate 3D Studio GLB into Blender.")
    parser.add_argument("--input", required=True, help="Path to exported .glb or .gltf file")
    parser.add_argument("--output", help="Optional .blend output file path")
    parser.add_argument(
        "--keep-default-scene",
        action="store_true",
        help="Do not clear Blender's default startup cube/light/camera",
    )
    return parser.parse_args(argv)


def main() -> int:
    try:
        import bpy  # type: ignore
    except ImportError:
        print(
            "This script must be executed inside desktop Blender:\n"
            "  blender --background --python tools/blender/import-u3ds-glb.py -- --input model.glb --output out.blend",
            file=sys.stderr,
        )
        return 1

    args = parse_args(sys.argv)
    input_path = Path(args.input).resolve()
    if not input_path.is_file():
        print(f"Error: Input file not found: {input_path}", file=sys.stderr)
        return 2

    if not args.keep_default_scene:
        bpy.ops.wm.read_factory_settings(use_empty=True)

    bpy.ops.import_scene.gltf(filepath=str(input_path))
    print(f"[u3ds-blender] Imported {input_path} ({len(bpy.data.objects)} objects)")

    if args.output:
        output_path = Path(args.output).resolve()
        output_path.parent.mkdir(parents=True, exist_ok=True)
        bpy.ops.wm.save_as_mainfile(filepath=str(output_path))
        print(f"[u3ds-blender] Saved Blender project to {output_path}")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
