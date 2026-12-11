# Rendering Skill

## Skill Name
`rendering` — Viewport Capture, Camera Framing & CPU BVH Path Tracing

## Description
Compose camera shots, switch viewport shading modes, capture high-clarity screenshots over MCP (`capture_viewport`), and render photorealistic images in Ultimate 3D Studio's CPU BVH Monte Carlo Path Tracing Engine with ACES tone mapping, denoising, and Render Queue management.

## Version
`2.0.0`

## Instructions
1. Frame the subject cleanly before rendering using `frame_camera` (`target`, `cameraAngle`: `three_quarter` / `front` / `side` / `top` / `back`, `padding: 1.25–1.45`) or explicit `position` + `lookAt` + `fov`.
2. Fine-tune camera orbit distance, yaw, and pitch with `set_camera_target`.
3. Choose the right shading mode via `set_shading_mode`:
   - `SOLID`: fast clay geometry inspection
   - `MATERIAL_PREVIEW`: quick PBR albedo + HDRI check
   - `RENDERED`: full multi-light, shadows, PBR, fur shells, and HDRI viewport render
4. Capture offscreen PNG/JPEG frames programmatically with `capture_viewport` (`width`, `height`, `format`: `"png"` or `"jpeg"`).
5. For final photorealistic stills with global illumination, soft area shadows, and reflections, run the **Path Tracing Engine** in Ultimate 3D Studio's Render Properties / Render Queue (configure sample count, bounce depth, ACES Filmic tone mapping, and denoiser).

## Capabilities
- **Real-Time Viewport Capture (MCP)**: Offscreen OpenGL ES frame capture returning PNG or JPEG image blocks at custom resolutions from any camera angle.
- **Camera Control**: Auto-framing (`frame_camera`) and orbital aiming (`set_camera_target`) with adjustable field of view (`fov`).
- **CPU BVH Monte Carlo Path Tracer (In-App)**: Physically accurate indirect global illumination, soft shadows, reflections/refractions, ACES Filmic tone mapping, and built-in denoiser.
- **Production Pipeline (In-App)**: Batch Render Queue, performance profiler, and versioned project snapshots.

## Required Tools
- `set_shading_mode`
- `frame_camera`
- `set_camera_target`
- `capture_viewport`
- `set_environment_hdri`
- `save_project`

## Dependencies
- `python3` (>= 3.8)
- `ffmpeg` (optional, for assembling rendered PNG sequences into MP4 video)

## Supported Platforms
- Android (Termux)
- Linux
- Windows
- macOS

## Execution Workflow
1. Ensure lighting (`create_light`, `set_environment_hdri`) and materials are finalized.
2. Call `set_shading_mode` (`mode: "RENDERED"`).
3. Call `frame_camera` (`cameraAngle: "three_quarter"`, `padding: 1.3`).
4. Capture high-res PNG via `capture_viewport` (`format: "png"`, `width: 1024`, `height: 1024`).
5. Save the project (`save_project`) and optionally queue a high-sample CPU Path Trace render inside Ultimate 3D Studio's Render panel.

## Examples
```bash
# Frame the hero object and save a 1024x1024 PNG render locally
python3 tools/python/u3ds_mcp_client.py --call frame_camera \
  --args '{"cameraAngle":"three_quarter","padding":1.3}'

python3 tools/python/u3ds_mcp_client.py --call capture_viewport \
  --args '{"cameraAngle":"current","format":"png","width":1024,"height":1024}' \
  --save-image render_preview.png
```

## Limitations
- CPU Monte Carlo Path Tracing is compute-intensive on mobile CPUs; start with 16–32 samples + denoiser for look-dev and raise to 64–128+ samples for final stills.
- `capture_viewport` captures the active OpenGL ES viewport renderer; full CPU BVH Path Tracing passes are triggered from the in-app Render Properties / Render Queue UI.
