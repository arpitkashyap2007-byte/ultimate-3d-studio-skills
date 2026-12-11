# Sculpting Skill

## Skill Name
`sculpting` — Organic Digital Sculpting & Procedural Surface Displacement

## Description
Sculpt high-detail organic geometry, terrain outcrops, creatures, and surface micro-relief using Ultimate 3D Studio's 16+ interactive sculpt brushes, symmetry planes, Dyntopo/Voxel Remesh, sculpt layers, and MCP v2.0.0 procedural displacement.

## Version
`2.0.0`

## Instructions
1. Ensure the target mesh has adequate vertex density before sculpting by running `subdivide_mesh` (`levels: 2` or `3`, `smooth: true`) or using Voxel Remesh / Dyntopo inside the Sculpting Workspace.
2. Use `smooth_shade` (`enabled: true`) so organic light falloff reads clearly while sculpting.
3. For programmatic surface relief via MCP, call `sculpt_displace` with an appropriate noise mode:
   - `fbm`: natural organic skin bumps, hills, clay irregularity
   - `ridge`: sharp rocky crevices, bark, horns, mountain ridges
   - `fur_bump`: directional fur/hair clump elevation (pair with `combDirection`, e.g. `[0, -1, -0.3]`)
   - `cellular`: scales, hammered metal, stone cobbles, reptile hide
4. Start with subtle `strength` (`0.02`–`0.08`) and inspect silhouette impact via `capture_viewport` before layering finer high-frequency passes.

## Capabilities
- **In-App Sculpt Engine**: 16+ sculpt brushes (Draw, Clay Strips, Grab, Inflate, Crease, Pinch, Flatten, Smooth, Scrape, Snake Hook, Thumb, Elastic Deform, Mask, Face Set), X/Y/Z mirror symmetry, Dyntopo, Voxel Remesh, Multiresolution, Sculpt Layers, and Alpha Stencils.
- **MCP Procedural Sculpting**: `sculpt_displace` along vertex normals with configurable `strength`, `frequency`/`noiseScale`, `octaves`, `seed`, `mode` (`fbm`, `ridge`, `fur_bump`, `cellular`), and `combDirection`.
- **Deformation Synergy**: Combine with `deform_mesh` (`taper`, `bend`, `twist`, `bulge`, `stretch`) for secondary form adjustments.

## Required Tools
- `subdivide_mesh`
- `sculpt_displace`
- `deform_mesh`
- `smooth_shade`
- `capture_viewport`

## Dependencies
- `python3` (>= 3.8)

## Supported Platforms
- Android (Termux)
- Linux
- Windows
- macOS

## Execution Workflow
1. Create or select the base organic form (e.g., `uv_sphere` or `icosphere`).
2. Subdivide with `subdivide_mesh` (`levels: 2`, `smooth: true`) and enable `smooth_shade`.
3. Apply macro silhouette shaping with `deform_mesh`.
4. Apply medium-frequency `sculpt_displace` (`strength: 0.05`, `frequency: 3.5`, `mode: "fbm"` or `"fur_bump"`).
5. Switch to `MATERIAL_PREVIEW` or `RENDERED` and inspect grazing-angle highlights using `capture_viewport`.

## Examples
```bash
python3 tools/python/u3ds_mcp_client.py --call sculpt_displace \
  --args '{"target":"Boulder","mode":"ridge","strength":0.09,"frequency":2.8,"octaves":4,"seed":17}'
```

## Limitations
- Applying `sculpt_displace` permanently modifies vertex positions; duplicate the base mesh (`duplicate_object`) first if you want a non-destructive backup.
- Freehand brush strokes (Grab, Snake Hook, Clay Strips, Masking, Alpha Stencils) are interactive touch/stylus tools inside the Sculpting Workspace UI rather than MCP strokes.
