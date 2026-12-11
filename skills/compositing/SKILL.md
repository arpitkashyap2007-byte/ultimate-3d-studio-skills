# Compositing & VFX Skill

## Skill Name
`compositing` — Node-Based Compositing, Chroma Key, 2D Tracking & Post-FX

## Description
Polish rendered stills and animation sequences using Ultimate 3D Studio's 18-node Compositing & VFX Engine (chroma keying, 2D motion tracking, color grading, glow/bloom, blur, vignettes, and blend passes) plus cross-platform FFmpeg post-processing pipelines.

## Version
`2.0.0`

## Instructions
1. Capture clean, noise-free base frames first in `RENDERED` mode (`set_shading_mode` + `capture_viewport`) or via the CPU Path Tracer before applying heavy post-FX.
2. In Ultimate 3D Studio's **Compositing Workspace**, chain nodes from input render passes to the final Composite output using the 18-node compositor (Color Balance, Exposure, Curves, Hue/Saturation, Glare/Bloom, Blur, Sharpen, Vignette, Chroma Key, 2D Motion Track, Mix/Alpha Over).
3. For green/blue screen VFX plates, set Chroma Key tolerance and spill suppression before combining with rendered 3D foreground elements.
4. For automated CLI color grading, fade-ins/outs, or frame compositing on Termux/Linux/Windows/macOS, pipe exported PNG sequences through `tools/ffmpeg/render-frames-to-mp4.sh` with FFmpeg video filters (`-vf`).

## Capabilities
- **In-App 18-Node Compositor**: Non-destructive node graph for color grading, glare/bloom, lens effects, alpha-over compositing, chroma key extraction, and 2D motion tracking.
- **CLI Post-Processing (FFmpeg)**: Batch frame-sequence grading, scaling, watermarking, fade transitions, and H.264 MP4 encoding across Android Termux and desktop OSes.

## Required Tools
- `set_shading_mode`
- `capture_viewport`
- `ffmpeg_render_frames` (`tools/ffmpeg/render-frames-to-mp4.sh`)

## Dependencies
- `python3` (>= 3.8)
- `ffmpeg`

## Supported Platforms
- Android (Termux)
- Linux
- Windows
- macOS

## Execution Workflow
1. Render or capture source frames in PNG format (`capture_viewport` or Path Tracer).
2. Open the **Compositing Workspace** in Ultimate 3D Studio to apply chroma key, tracking, bloom, and color grading.
3. Export processed frames or assemble them externally with `tools/ffmpeg/render-frames-to-mp4.sh`.
4. Review final playback luminance and contrast across mobile and desktop displays.

## Examples
```bash
# Capture a clean PNG pass and run FFmpeg subtle contrast/vignette post-pass
python3 tools/python/u3ds_mcp_client.py --call capture_viewport \
  --args '{"cameraAngle":"three_quarter","format":"png","width":1280,"height":720}' \
  --save-image frame_0001.png

ffmpeg -y -i frame_0001.png -vf "eq=contrast=1.06:saturation=1.08,vignette=PI/6" frame_0001_graded.png
```

## Limitations
- Interactive 18-node Compositor graph wiring and 2D motion tracking marker placement are performed inside Ultimate 3D Studio's Compositing Workspace UI.
- Real-time viewport `capture_viewport` returns RGB/RGBA frames without separate deep EXR Z-depth/cryptomatte channels.
