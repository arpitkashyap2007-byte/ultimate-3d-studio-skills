# Landscape Generation Skill

## Skill Name
`landscape-generation` — Terrain, Biomes, Water & Atmospheric Environments

## Description
Create natural 3D landscapes using Ultimate 3D Studio's Landscape Generator (16 biomes, terrain sculpting, rivers, foliage scattering, ocean water), Environment Engine (sky/weather/time-of-day), and MCP v2.0.0 procedural displacement and HDRI tools.

## Version
`2.0.0`

## Instructions
1. In the app's **Landscape Workspace**, select a biome preset (16 biomes including Alpine, Forest, Desert, Canyon, Tundra, Meadow, Volcanic, Coastal, and Island) to generate the base heightfield, river channels, ocean plane, and foliage scatter.
2. When building or augmenting terrain via MCP v2.0.0, create a subdivided ground plane (`create_primitive` -> `subdivide_mesh` up to 3 levels) and displace elevations organically with `sculpt_displace` (`mode: "fbm"` for rolling hills or `"ridge"` for mountain peaks).
3. Layer distinct landscape features—terrain mesh, boulders, water surface (low roughness, high reflectivity/IOR `1.33`), stylized trees/rocks—and organize them under an `empty` root via `set_parent`.
4. Pair every terrain with matching sky and lighting using `set_environment_hdri` (`meadow`, `sunset`, `daylight`, `overcast`, `forest`, `desert`, `night`) and a directional sun `create_light` with shadows enabled.
5. Verify horizon composition and scale cues using `frame_camera` and `capture_viewport`.

## Capabilities
- **In-App Landscape Generator**: 16 biome presets, heightfield terrain brushes, river carving, ocean water simulation, and procedural foliage scattering.
- **In-App Environment Engine**: Dynamic sky dome, time-of-day sun angle, fog density, and weather controls.
- **MCP Procedural Terrain**: Multi-level `subdivide_mesh` + `sculpt_displace` (`fbm`, `ridge`, `cellular`) with configurable `frequency`, `octaves`, `strength`, and `seed`.
- **HDRI & Natural Lighting**: 10 HDRI presets (`studio`, `meadow`, `sunset`, `night`, `daylight`, `overcast`, `forest`, `desert`, `neon`, `warm_indoor`) plus custom sky/horizon/ground tinting.

## Required Tools
- `create_primitive`
- `subdivide_mesh`
- `sculpt_displace`
- `deform_mesh`
- `set_material_properties`
- `set_environment_hdri`
- `create_light`
- `frame_camera`
- `capture_viewport`

## Dependencies
- `python3` (>= 3.8)

## Supported Platforms
- Android (Termux)
- Linux
- Windows
- macOS

## Execution Workflow
1. Create a wide ground `plane` (`scale: [12, 1, 12]`) and subdivide it (`levels: 3`, `smooth: true`).
2. Apply `sculpt_displace` with `mode: "ridge"` or `"fbm"` to form mountains and valleys, then apply `smooth_shade`.
3. Add a flat `plane` at water level (`y: 0.05`) with deep blue-teal albedo, `roughness: 0.06`, `ior: 1.33`, and `alpha: 0.85`.
4. Scatter rock/tree hero props (tapered trunks + displaced foliage spheres or `.glb` assets via `import_mesh`).
5. Apply `set_environment_hdri` (`preset: "sunset"` or `"meadow"`) and a warm directional sun light via `create_light`.
6. Frame the vista with `frame_camera` and inspect with `capture_viewport`.

## Examples
See `examples/generate-landscape/landscape_workflow.json` for a complete step-by-step alpine lake scene recipe, or run:
```bash
python3 tools/python/u3ds_mcp_client.py --call set_environment_hdri \
  --args '{"preset":"sunset","intensity":1.2,"rotation":35}'
```

## Limitations
- Very high foliage instance counts on entry-level mobile GPUs should be balanced with moderate mesh density to sustain 30–60 FPS viewport interaction.
- In-app river carving and biome foliage scattering presets are triggered from Ultimate 3D Studio's Landscape Workspace UI; MCP builds custom terrain via mesh subdivision, displacement, and instanced props.
