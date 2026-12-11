# Video Editing Skill

## Skill Name
`video-editing` — Multi-Track Video Sequencer & Frame-to-MP4 Pipeline

## Description
Cut, arrange, and export animated 3D shots into finished H.264 MP4 videos using Ultimate 3D Studio's built-in multi-track Video Sequencer and the cross-platform FFmpeg frame-assembly pipeline (`tools/ffmpeg/render-frames-to-mp4.sh`).

## Version
`2.0.0`

## Instructions
1. Lock your Timeline frame range and FPS first using `set_timeline_range` (`startFrame`, `endFrame`, `fps`: typically `24` or `30`) so rendered frames and video sequencer strips stay frame-accurate.
2. Inside Ultimate 3D Studio's **Video Editing Workspace**, assemble rendered image sequences, camera clips, transitions, and audio tracks on the multi-track sequencer, then export directly to **H.264 MP4**.
3. For automated batch capture & video rendering over MCP (on Termux, Linux, Windows, or macOS):
   - Step through frames `startFrame..endFrame` using `set_current_frame` + `capture_viewport` (`format: "png"`), saving sequentially as `frame_0001.png`, `frame_0002.png`, etc.
   - Encode the sequence into a universally playable `yuv420p` H.264 MP4 using `tools/ffmpeg/render-frames-to-mp4.sh`.
4. Always use `-pix_fmt yuv420p` and `-movflags +faststart` (built into the helper script) so exported videos play cleanly on Android, iOS, browsers, and desktop players.

## Capabilities
- **In-App Video Sequencer**: Multi-track timeline editing, clip trimming/splitting, transitions, audio strip alignment, and native H.264 MP4 export.
- **Automated Frame-Sequence Capture (MCP + Python)**: Deterministic per-frame stepping (`set_current_frame`) and offscreen PNG rendering (`capture_viewport`).
- **Cross-Platform FFmpeg Encoding**: Portable H.264 MP4 encoding with optional audio muxing on Termux, Linux, Windows, and macOS.

## Required Tools
- `set_timeline_range`
- `set_current_frame`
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
1. Configure animation bounds via `set_timeline_range` (`startFrame: 1`, `endFrame: 60`, `fps: 24`).
2. Render frames `0001..0060` into a local directory (`frames/frame_%04d.png`) using `examples/render-video/render_pipeline.sh` or Ultimate 3D Studio's Video Sequencer.
3. Encode frames (plus optional soundtrack) into `output.mp4` via `bash tools/ffmpeg/render-frames-to-mp4.sh --input-dir frames --fps 24 --output output.mp4`.
4. Verify duration, resolution, and playback compatibility.

## Examples
See `examples/render-video/render_pipeline.sh` for a complete frame capture + FFmpeg H.264 MP4 encoding pipeline.

## Limitations
- Frame-by-frame MCP viewport capture speed depends on resolution and Android GPU throughput; use `720p` (`1280x720`) or `768x768` for rapid previews before running `1080p` final passes.
- Complex multi-clip cuts and crossfade transitions are edited interactively in Ultimate 3D Studio's Video Editing Workspace.
