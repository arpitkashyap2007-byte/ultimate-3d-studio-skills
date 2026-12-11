# 3D Modeling Skill

## Skill Name
`3d-modeling` — Ultimate 3D Studio Core 3D Modeling & Mesh Construction

## Description
Construct, transform, deform, subdivide, merge, and organize multi-part 3D geometry inside Ultimate 3D Studio using its native primitive library, Edit Mode modeling operators, non-destructive modifiers, and MCP v2.0.0 mesh automation tools.

## Version
`2.0.0`

## Instructions
1. Always inspect the existing scene with `get_scene_info` before creating or renaming objects so you avoid name collisions and preserve user work.
2. Start with coarse proportions using primitive meshes (`cube`, `sphere`/`uv_sphere`, `icosphere`, `cylinder`, `plane`, `cone`, `torus`, `circle`, `empty`), then refine silhouettes with `deform_mesh` (`taper`, `bend`, `twist`, `stretch`, `bulge`) and `subdivide_mesh` (levels `1`–`3`).
3. Use `transform_object` with fine scale precision (down to `0.005`) for small mechanical details, trims, bezels, rivets, or anatomy accents.
4. Establish clean hierarchy via `set_parent` before rotating sub-assemblies, or merge final static components via `join_objects`.
5. Enable `smooth_shade` on organic/curved surfaces and keep flat shading on hard-surface architectural faces.
6. Visually verify geometry from `front`, `side`, and `three_quarter` angles using `capture_viewport`, and persist progress with `save_project`.

## Capabilities
- **Native & Procedural Primitives**: Cube, UV Sphere (`sphere`/`uv_sphere`), Icosphere, Cylinder, Cone, Torus, Plane, Circle, Empty Axes (MCP + Editor), plus Editor procedural meshes (Grid, Monkey Head, Capsule, Pyramid, Wedge, Pipe, Staircase, Gear, 3D Text).
- **Edit Mode Mesh Operations (In-App)**: Vertex, Edge, and Face selection with Extrude, Inset, Bevel, Knife Cut, Loop Cut, Vertex/Edge Slide, Bridge Edge Loops, Merge, and Dissolve.
- **Parametric Deformations (MCP + Editor)**: Taper (`taperX`/`taperZ`), Bend (`bendAngle`), Twist (`twistAngle`), Stretch, and Bulge along X, Y, or Z axes.
- **Subdivision & Topology**: Catmull-Clark smooth or midpoint subdivision (1–3 levels), smooth/flat normal toggling, and world-space `join_objects`.
- **Hierarchy & Modifiers**: Parent-child transforms (`set_parent`) with optional `keepWorldTransform`, plus in-app modifier stack (Mirror, Subdivision, Solidify, Bevel, Array, Displace).

## Required Tools
- `get_scene_info`
- `create_primitive`
- `select_object`
- `rename_object`
- `transform_object`
- `duplicate_object`
- `delete_object`
- `set_parent`
- `deform_mesh`
- `taper_bend_twist`
- `subdivide_mesh`
- `smooth_shade`
- `join_objects`
- `save_project`

## Dependencies
- `python3` (>= 3.8, standard library only for MCP client automation)
- Active Ultimate 3D Studio Android app with MCP v2.0.0 server enabled (for external automation)

## Supported Platforms
- Android (Termux)
- Linux
- Windows
- macOS

## Execution Workflow
1. Call `get_scene_info` to check current scene contents and unit bounds.
2. Block out primary silhouettes with `create_primitive` and assign descriptive names (`rename_object` or `name` parameter).
3. Shape parts with `deform_mesh` / `taper_bend_twist` and `subdivide_mesh`.
4. Group logical sub-parts under an `empty` pivot using `set_parent`, or fuse static meshes with `join_objects`.
5. Call `frame_camera` and `capture_viewport` (`three_quarter`, `front`, `side`) to verify alignment and eliminate floating or intersecting parts.
6. Call `save_project` once geometry checks pass.

## Examples
```bash
# Create a tapered, subdivided, smooth-shaded pedestal via the Python MCP client
python3 tools/python/u3ds_mcp_client.py --call create_primitive \
  --args '{"primitive":"cylinder","name":"Pedestal","segments":32,"position":[0,0.5,0],"scale":[0.8,1.0,0.8],"smoothShading":true}'

python3 tools/python/u3ds_mcp_client.py --call deform_mesh \
  --args '{"target":"Pedestal","mode":"taper","amount":-0.25,"axis":"Y"}'

python3 tools/python/u3ds_mcp_client.py --call subdivide_mesh \
  --args '{"target":"Pedestal","levels":1,"smooth":true}'
```

## Limitations
- `subdivide_mesh` is capped at `3` levels per call to protect mobile GPU memory and keep frame rates smooth.
- Minimum object scale in `transform_object` is clamped at `0.005`.
- Component-level interactive tools (Knife, Loop Cut, Bevel edge selection) are executed inside Ultimate 3D Studio's Modeling Workspace rather than via direct vertex-index MCP calls.
