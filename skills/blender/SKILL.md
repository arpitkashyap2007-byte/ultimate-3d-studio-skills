# Blender Interop Skill

## Skill Name
`blender` — Blender Round-Trip Mesh & Scene Interchange

## Description
Exchange 3D models, PBR materials, textures, and node hierarchies seamlessly between Ultimate 3D Studio (Android) and desktop Blender (Linux, Windows, macOS) using binary `.glb`, `.gltf`, and Wavefront `.obj` + `.mtl` formats.

## Version
`2.0.0`

## Instructions
1. Prefer binary **`.glb`** (glTF 2.0) for round-trip transfers because it preserves node hierarchies, smooth normals, UVs, and embedded PBR textures (albedo, metallic-roughness, normal, AO, emissive) in a single portable file.
2. Use `export_mesh` from Ultimate 3D Studio with `axisUp: "Y_UP"` (glTF standard) so Blender's glTF importer automatically converts to Blender's Z-up coordinate system.
3. On desktop platforms (Linux, Windows, macOS), run `tools/blender/import-u3ds-glb.py` via Blender's CLI to load exported `.glb` assets into a clean `.blend` scene without manual clicks.
4. When bringing high-detail sculpted or modeled assets from Blender back into Ultimate 3D Studio, export as `.glb` (with modifiers applied and meshes triangulated or clean quads) and load via `import_mesh` using a local app-storage path or base64 payload.
5. Never attempt to install desktop Blender inside Android Termux; on Termux use only `.glb`/`.obj` transfer + MCP `import_mesh`/`export_mesh`.

## Capabilities
- **Export from Ultimate 3D Studio**: Export selected `targetIds` or the full scene to `.glb` or `.obj` with configurable `scale`, `axisUp` (`Y_UP` or `Z_UP`), file output path, and optional base64 response.
- **Import into Ultimate 3D Studio**: Parse `.glb`, `.gltf` (including node hierarchies and embedded PBR textures), and `.obj` + `.mtl` from storage paths or base64 payloads with placement transforms.
- **Desktop Blender Automation**: Headless or GUI `.glb` import into Blender using `tools/blender/import-u3ds-glb.py` (`bpy.ops.import_scene.gltf`).

## Required Tools
- `import_mesh`
- `export_mesh`
- `get_scene_info`
- `frame_camera`
- `capture_viewport`
- `blender_import_glb` (`tools/blender/import-u3ds-glb.py`, desktop only)

## Dependencies
- `python3` (>= 3.8)
- `blender` (3.6+ or 4.x, optional — desktop Linux/Windows/macOS only)

## Supported Platforms
- Linux (full round-trip + desktop Blender automation)
- Windows (full round-trip + desktop Blender automation)
- macOS (full round-trip + desktop Blender automation)
- Android Termux (MCP `.glb`/`.obj` import/export only; desktop Blender is not supported on Android)

## Execution Workflow
1. Export your Ultimate 3D Studio scene via `export_mesh` (`format: "glb"`, `axisUp: "Y_UP"`).
2. Transfer or decode the `.glb` file onto your desktop workstation.
3. Open or convert the `.glb` in Blender via `blender --background --python tools/blender/import-u3ds-glb.py -- --input model.glb --output scene.blend`.
4. Perform advanced desktop sculpting, UV packing, or Cycles rendering in Blender, then export back to `.glb`.
5. Call `import_mesh` in Ultimate 3D Studio to bring the refined mesh into the mobile viewport, followed by `frame_camera` and `capture_viewport`.

## Examples
```bash
# Export current scene from Ultimate 3D Studio as GLB
python3 tools/python/u3ds_mcp_client.py --call export_mesh \
  --args '{"format":"glb","filename":"studio_export.glb","axisUp":"Y_UP","includeBase64":false}'

# Import into desktop Blender (Linux/macOS/Windows only)
blender --background --python tools/blender/import-u3ds-glb.py -- \
  --input studio_export.glb --output studio_scene.blend
```

## Limitations
- Desktop Blender cannot run natively in Android Termux and is intentionally excluded from `platforms/termux/install-termux.sh`.
- Blender-specific procedural shader nodes that cannot be represented in glTF 2.0 Principled BSDF should be baked to PBR image textures before exporting `.glb` back to Ultimate 3D Studio.
- Keep imported mobile meshes reasonable in triangle count (recommended under 100k triangles per asset) for smooth interactive Android OpenGL ES viewport performance.
