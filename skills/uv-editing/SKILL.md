# UV Editing Skill

## Skill Name
`uv-editing` — UV Unwrapping, Seams, Island Packing & Stretch Diagnostics

## Description
Create distortion-free 2D UV texture layouts on 3D meshes in Ultimate 3D Studio's UV Editing Workspace so image textures, painted maps, normal maps, and `.glb`/`.obj` exports map cleanly without stretching or seams.

## Version
`2.0.0`

## Instructions
1. Finalize major silhouette modeling and subdivision before laying out final UVs so vertex topology stays stable.
2. In Ultimate 3D Studio's **UV Editing Workspace**, place seams along hidden or natural material boundaries (inner arms, under chin, hard mechanical bevel corners).
3. Choose the projection strategy matching your geometry:
   - **Smart / Angle-Based Unwrap** for general props and hard-surface models.
   - **Box / Cubic Projection** for walls, crates, and architecture.
   - **Cylindrical / Spherical Projection** for bottles, limbs, trunks, and globes.
4. Run **Island Packing** with clean margin padding to prevent mipmap bleeding, then inspect the **Stretch Diagnostic** overlay (minimize red high-stretch faces).
5. Verify texture alignment in the 3D viewport using `set_material_properties` (with `proceduralTexture` or an image `albedoMap`) and inspect with `capture_viewport`.

## Capabilities
- **In-App UV Engine**: Edge seam marking, projection unwrapping (Unwrap, Smart UV, Box, Cylindrical, Spherical), UV island packing with margin control, transform tools (move/rotate/scale islands), and live UV stretch heat-map diagnostics.
- **glTF / OBJ UV Preservation**: All generated or imported UV coordinates are preserved across `import_mesh` and `export_mesh` (`.glb`, `.gltf`, `.obj`).
- **Visual Verification**: Pair with `set_material_properties` (`albedoMap` or `proceduralTexture: "fabric"`/`"wood"`) and `capture_viewport` to check checker/grain continuity.

## Required Tools
- `get_scene_info`
- `select_object`
- `set_material_properties`
- `export_mesh`
- `import_mesh`
- `capture_viewport`

## Dependencies
- `python3` (>= 3.8)

## Supported Platforms
- Android (Termux)
- Linux
- Windows
- macOS

## Execution Workflow
1. Select the target mesh (`select_object`) and open the **UV Editing Workspace** in Ultimate 3D Studio.
2. Mark UV seams along natural creases and run unwrap + pack islands.
3. Inspect the stretch overlay and adjust seams where distortion appears.
4. Assign a test PBR texture via `set_material_properties` and check across `front`, `side`, and `back` angles with `capture_viewport`.
5. Export the UV-mapped mesh via `export_mesh` (`format: "glb"`) if transferring to external texturing tools or desktop Blender.

## Examples
```bash
# Test UV continuity by applying a high-contrast procedural fabric pattern
python3 tools/python/u3ds_mcp_client.py --call set_material_properties \
  --args '{"target":"Jacket","proceduralTexture":"fabric","proceduralScale":8.0,"baseColorHex":"#2E4057","proceduralSecondaryColor":"#D8E2DC"}'
```

## Limitations
- Interactive seam selection and UV island dragging are performed in Ultimate 3D Studio's UV Editing Workspace UI; MCP does not directly mutate individual UV coordinates, though it preserves UVs on import/export and tests them visually.
- Single primary UV channel (`TEXCOORD_0`) is exported in `.glb` and `.obj`.
