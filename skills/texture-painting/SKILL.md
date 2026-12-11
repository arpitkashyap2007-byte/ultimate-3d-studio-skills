# Texture Painting Skill

## Skill Name
`texture-painting` — 3D Texture Painting, Procedural Patterns & PBR Map Baking

## Description
Paint color and surface detail directly onto 3D models and bake high-resolution PBR maps (Normal, Ambient Occlusion, Diffuse, Roughness, Metallic, Combined, Displacement) using Ultimate 3D Studio's Texture Paint & Map Baker engine and MCP v2.0.0 material map tools.

## Version
`2.0.0`

## Instructions
1. Ensure the target object has clean, non-overlapping UVs before painting or baking maps (see the `uv-editing` skill).
2. Use Ultimate 3D Studio's **Texture Paint Workspace** to paint directly onto the 3D surface or 2D UV canvas with adjustable brush radius, hardness, opacity, and symmetry.
3. Use the in-app **Texture Baker** to bake **Normal**, **AO**, **Diffuse**, **Roughness**, **Metallic**, **Combined**, and **Displacement** maps from sculpted or layered materials.
4. When automating texture assignment via MCP v2.0.0, bind external or freshly generated image maps using `set_material_properties` (`albedoMapPath`/`albedoMapBase64`, `normalMapPath`/`normalMapBase64`, `roughnessMapPath`/`roughnessMapBase64`, `aoMapPath`/`aoMapBase64`), or generate instant procedural maps via `proceduralTexture` (`noise`, `fur_grain`, `wood`, `marble`, `scales`, `skin_pores`, `fabric`).
5. Always switch the viewport to `MATERIAL_PREVIEW` or `RENDERED` (`set_shading_mode`) before running `capture_viewport` so texture maps are visible in the preview.

## Capabilities
- **3D Paint Canvas (In-App)**: Real-time viewport painting, color swatches, soft/hard brushes, undo/redo, and layered texture editing.
- **PBR Map Baker (In-App)**: Bakes `Normal`, `AO`, `Diffuse`, `Roughness`, `Metallic`, `Combined`, and `Displacement` maps.
- **MCP PBR Texture Binding**: Supports file paths or inline base64 PNG/JPEG maps for `albedoMap`, `normalMap`, `roughnessMap`, and `aoMap`, plus 7 built-in procedural surface generators.

## Required Tools
- `set_material_properties`
- `set_shading_mode`
- `capture_viewport`
- `export_mesh`

## Dependencies
- `python3` (>= 3.8)

## Supported Platforms
- Android (Termux)
- Linux
- Windows
- macOS

## Execution Workflow
1. Verify clean UV layout on the target mesh.
2. Paint albedo/roughness detail in the **Texture Paint Workspace** or author image maps externally.
3. Bake supplementary Normal and Ambient Occlusion maps in the **Texture Baker**.
4. Bind maps via `set_material_properties` and set viewport mode to `RENDERED` via `set_shading_mode`.
5. Inspect texture seams and specular response with `capture_viewport`, then export embedded textures via `export_mesh` (`format: "glb"`).

## Examples
```bash
# Apply procedural wood grain with dual-tone contrast and inspect in Material Preview
python3 tools/python/u3ds_mcp_client.py --call set_material_properties \
  --args '{"target":"TableTop","baseColorHex":"#6E472B","proceduralTexture":"wood","proceduralSecondaryColor":"#4A2D19","proceduralScale":5.0,"proceduralStrength":0.7,"roughness":0.42}'

python3 tools/python/u3ds_mcp_client.py --call set_shading_mode \
  --args '{"mode":"MATERIAL_PREVIEW"}'
```

## Limitations
- Very large 4K+ base64 payloads sent over HTTP MCP can increase memory usage on mobile devices; prefer 1024x1024 or 2048x2048 PNG/JPEG maps or local app-storage paths (`albedoMapPath`).
- Freehand brush painting strokes are executed interactively in Ultimate 3D Studio's Texture Paint Workspace UI.
