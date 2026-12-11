# Geometry Nodes Skill

## Skill Name
`geometry-nodes` — Procedural Geometry Networks & Parametric Structures

## Description
Generate parametric architectural, organic, and abstract 3D structures using Ultimate 3D Studio's built-in Geometry Nodes Engine (`Wave Grid`, `Spiral Tower`, `Crystal Cluster`, `Twisted Pillar`, `Dome`) and scriptable procedural duplication/deformation chains over MCP v2.0.0.

## Version
`2.0.0`

## Instructions
1. Use Ultimate 3D Studio's **Geometry Nodes Workspace** for interactive parametric node graphs and the 5 built-in procedural generators:
   - **Wave Grid**: undulating architectural roofs, terrain ripples, kinetic tiles
   - **Spiral Tower**: twisted helical skyscrapers and sculptural columns
   - **Crystal Cluster**: multi-shard mineral formations and stylized rocks
   - **Twisted Pillar**: fluted classical or sci-fi structural columns
   - **Dome**: geodesic domes, pavilions, and sci-fi habitats
2. When building parametric structures programmatically via MCP v2.0.0, combine `create_primitive`, `duplicate_object`, loop-driven `transform_object`, `deform_mesh` (`twist`, `bend`, `taper`, `bulge`), `subdivide_mesh`, and `join_objects` to bake deterministic procedural assemblies.
3. Keep procedural counts modular and parent repeated elements under a single `empty` root (`set_parent`) or bake them into one clean mesh via `join_objects`.

## Capabilities
- **In-App Geometry Nodes Engine**: Procedural node presets (`Wave Grid`, `Spiral Tower`, `Crystal Cluster`, `Twisted Pillar`, `Dome`) with live parameter sliders and real-time mesh regeneration.
- **Scripted Procedural Generation (MCP + Python)**: Deterministic algorithmic repetition, radial/spiral arrays, parametric twist/taper/bend deformations, and world-space mesh merging (`join_objects`).

## Required Tools
- `create_primitive`
- `duplicate_object`
- `deform_mesh`
- `taper_bend_twist`
- `subdivide_mesh`
- `join_objects`
- `capture_viewport`

## Dependencies
- `python3` (>= 3.8)

## Supported Platforms
- Android (Termux)
- Linux
- Windows
- macOS

## Execution Workflow
1. Choose either an in-app Geometry Nodes preset (Workspace -> Geometry Nodes) or a Python MCP generator script.
2. Instantiate base generator geometry (`create_primitive`) and apply procedural deformation (`taper_bend_twist` / `deform_mesh`).
3. Duplicate and transform radially or along a curve/helix using deterministic math in Python (`u3ds_mcp_client.py`).
4. Optionally merge static procedural elements into a single optimized mesh with `join_objects`.
5. Assign materials, frame camera, and inspect with `capture_viewport`.

## Examples
```bash
# Build a twisted procedural monolith via MCP
python3 tools/python/u3ds_mcp_client.py --call create_primitive \
  --args '{"primitive":"cube","name":"TwistedMonolith","scale":[0.7,3.2,0.7],"position":[0,1.6,0]}'

python3 tools/python/u3ds_mcp_client.py --call subdivide_mesh \
  --args '{"target":"TwistedMonolith","levels":2,"smooth":false}'

python3 tools/python/u3ds_mcp_client.py --call taper_bend_twist \
  --args '{"target":"TwistedMonolith","twistAngle":180,"taperX":-0.35,"taperZ":-0.35,"axis":"Y"}'
```

## Limitations
- Node graph canvas editing for the 5 built-in Geometry Nodes generators is performed inside Ultimate 3D Studio's Geometry Nodes Workspace UI.
- High-instance procedural scenes should merge static parts with `join_objects` to keep draw calls low on mobile GPUs.
