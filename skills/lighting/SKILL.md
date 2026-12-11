# Lighting & HDRI Skill

## Skill Name
`lighting` — Studio Lighting, Soft Shadows & IBL HDRI Environments

## Description
Design dramatic studio, product, portrait, and outdoor lighting in Ultimate 3D Studio using up to 6 real-time dynamic lights (`directional`, `point`, `spot`, `hemisphere`, `key`, `rim`, `fill`) with soft shadows and 10 built-in HDRI IBL environment presets.

## Version
`2.0.0`

## Instructions
1. Start every look-dev pass by setting an appropriate HDRI environment with `set_environment_hdri` so metallic and glossy materials have natural reflections (`studio`, `meadow`, `sunset`, `night`, `daylight`, `overcast`, `forest`, `desert`, `neon`, `warm_indoor`).
2. Build classic **3-point studio lighting** with `create_light`:
   - **Key light** (`key` or `directional`/`spot`): positioned 35–45 degrees off-camera, warm-white (`#FFF4E6`), `intensity: 2.2–3.0`, `castShadows: true`, `softShadowRadius: 1.5–2.5`.
   - **Fill light** (`fill` or `point`): opposite side of key, cooler tint (`#CFE4FF`), lower `intensity: 0.7–1.1`, shadows off.
   - **Rim light** (`rim` or `spot`): behind and slightly above subject to carve a crisp silhouette highlight (`#FFFFFF` or accent tint, `intensity: 1.6–2.4`).
3. Use `update_light` to iterate on position, direction, color, intensity, or toggle lights on/off without exceeding the real-time light budget (6 lights max).
4. Inspect lighting in `RENDERED` shading mode (`set_shading_mode`) via `capture_viewport`.

## Capabilities
- **Real-Time Multi-Light Engine**: Up to 6 simultaneous scene lights supporting `directional`, `point`, `spot`, `hemisphere`, and studio shortcuts (`key`, `rim`, `fill`).
- **Shadow Controls**: Per-light `castShadows` toggle and `softShadowRadius` softness tuning, plus `range` and `spotAngle` shaping.
- **Image-Based Lighting (IBL / HDRI)**: 10 curated HDRI presets + custom equirectangular `hdriMap` + `intensity`, `rotation`, `skyTopColor`, `skyHorizonColor`, and `groundColor`.

## Required Tools
- `create_light`
- `update_light`
- `set_environment_hdri`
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
1. Call `set_shading_mode` (`mode: "RENDERED"`).
2. Call `set_environment_hdri` (`preset: "studio"`, `intensity: 0.9`, `rotation: 20`).
3. Add Key, Fill, and Rim lights with `create_light`, aimed at the subject's center.
4. Capture `three_quarter` and `front` previews via `capture_viewport`.
5. Refine exposure, rim separation, and shadow softness with `update_light`.

## Examples
```bash
# Set studio HDRI + 3-point lighting rig
python3 tools/python/u3ds_mcp_client.py --call set_environment_hdri \
  --args '{"preset":"studio","intensity":0.9,"rotation":15}'

python3 tools/python/u3ds_mcp_client.py --call create_light \
  --args '{"type":"key","name":"StudioKey","position":[3.5,4.2,3.0],"target":[0,1,0],"colorHex":"#FFF5E8","intensity":2.6,"castShadows":true,"softShadowRadius":2.0}'

python3 tools/python/u3ds_mcp_client.py --call create_light \
  --args '{"type":"rim","name":"StudioRim","position":[-2.8,3.2,-3.5],"target":[0,1,0],"colorHex":"#B8DCFF","intensity":2.0}'
```

## Limitations
- Ultimate 3D Studio's real-time OpenGL ES lighting pipeline supports up to 6 active lights concurrently; update existing lights with `update_light` instead of spawning excess lights.
- Area light soft reflections are approximated in real-time viewport preview and resolved physically in the CPU Path Tracing renderer.
