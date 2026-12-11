# Materials & Shading Skill

## Skill Name
`materials` — Physically Based Rendering (PBR), Shader Graph & Fur Shells

## Description
Create realistic metals, glass, wood, stone, skin, emissive surfaces, and multi-layer animal fur in Ultimate 3D Studio using Principled BSDF, the 20-node Shader Graph, PBR texture maps, procedural surface shaders, and volumetric `fur_shell_material`.

## Version
`2.0.0`

## Instructions
1. Follow physically plausible PBR ranges:
   - **Dielectrics** (wood, skin, cloth, plastic, fur, stone): `metallic: 0.0`, `roughness: 0.35–0.92`, `ior: 1.45–1.55`.
   - **Metals** (gold, steel, chrome, copper): `metallic: 0.85–1.0`, `roughness: 0.08–0.38`, realistic tinted `baseColorHex`.
   - **Glass / Water / Cornea**: `metallic: 0.0`, `roughness: 0.02–0.08`, `alpha: 0.15–0.85`, `ior: 1.33` (water) or `1.50` (glass).
   - **Emissive Lights / Eyes / Holograms**: set `emissiveColorHex` + `emissiveStrength` (`1.0–5.0`).
2. Avoid flat plastic looks by adding micro-variation via PBR texture maps (`albedoMap`, `normalMap`, `roughnessMap`, `aoMap`) or `proceduralTexture` (`noise`, `fur_grain`, `wood`, `marble`, `scales`, `skin_pores`, `fabric`).
3. Use `proceduralShader` for specialized optical effects:
   - `fur_shell` / `fur_shell_material`: multi-layer volumetric fur shells with `furLength`, `furDensity`, and `furTipColor`.
   - `noise_fur`: lightweight procedural fur shading.
   - `subsurface`: soft light scattering for skin, wax, ears, jade, and foliage.
4. Always enable `set_shading_mode` (`MATERIAL_PREVIEW` or `RENDERED`) and pair materials with an HDRI (`set_environment_hdri`) before judging reflectivity via `capture_viewport`.

## Capabilities
- **Principled BSDF & Material Library**: Full PBR scalar parameters (`baseColorHex`, `metallic`, `roughness`, `alpha`, `ior`, `doubleSided`, `emissiveColor`, `emissiveStrength`).
- **20-Node Shader Graph (In-App)**: Node-based shading workspace connecting texture generators, color ramps, math/mix nodes, normal/bump nodes, and Principled BSDF output.
- **PBR Texture Maps**: Albedo, Normal, Roughness, and Ambient Occlusion via storage paths or inline base64.
- **Procedural Textures & Shaders**: 7 procedural surface patterns + 4 procedural shaders (`none`, `fur_shell`, `noise_fur`, `subsurface`) + dedicated `fur_shell_material` tool.

## Required Tools
- `set_material_properties`
- `fur_shell_material`
- `smooth_shade`
- `set_shading_mode`
- `capture_viewport`

## Dependencies
- `python3` (>= 3.8)

## Supported Platforms
- Android (Termux)
- Linux
- Windows
- macOS

## Execution Workflow
1. Select or target the mesh and enable `smooth_shade` for curved materials.
2. Set core PBR values (`baseColorHex`, `metallic`, `roughness`, `ior`, `emissiveColorHex`) with `set_material_properties`.
3. Add surface detail via texture maps, `proceduralTexture`, or `fur_shell_material`.
4. Switch viewport to `RENDERED` via `set_shading_mode` and ensure HDRI reflections are active.
5. Capture `three_quarter` view with `capture_viewport` and fine-tune roughness/color contrast.

## Examples
```bash
# Realistic volumetric golden fox fur using fur_shell_material
python3 tools/python/u3ds_mcp_client.py --call fur_shell_material \
  --args '{"target":"FoxBody","enabled":true,"furLength":0.06,"furDensity":0.85,"baseColorHex":"#B8541A","furTipColor":"#F0A35E","roughness":0.78,"proceduralScale":12.0}'

# Brushed warm gold metallic material
python3 tools/python/u3ds_mcp_client.py --call set_material_properties \
  --args '{"target":"Crown","baseColorHex":"#D4AF37","metallic":0.95,"roughness":0.22,"proceduralTexture":"noise","proceduralScale":14.0,"proceduralStrength":0.15}'
```

## Limitations
- Custom 20-node Shader Graph wiring is authored in Ultimate 3D Studio's Shading Workspace UI; MCP directly controls the Principled BSDF slots, texture maps, procedural presets, and fur shell parameters.
- Double-sided alpha-blended geometry should be used carefully to avoid depth-sorting artifacts in real-time OpenGL ES preview.
