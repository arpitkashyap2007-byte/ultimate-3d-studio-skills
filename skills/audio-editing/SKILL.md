# Audio Editing Skill

## Skill Name
`audio-editing` — Multi-Track Audio Sync, Mixing & WAV/AAC Export

## Description
Synchronize sound effects, voiceovers, and music strips to 3D animation timelines in Ultimate 3D Studio's Video/Audio Sequencer (with native WAV export) and perform cross-platform audio mixing, normalization, and muxing with FFmpeg.

## Version
`2.0.0`

## Instructions
1. Align audio timing strictly to the scene's animation frame rate (`set_timeline_range`, e.g. `24` or `30` FPS) so footsteps, impacts, and camera cuts land on exact frames.
2. Inside Ultimate 3D Studio's **Video Editing Workspace**, place dialogue, SFX, and background music on separate audio tracks, adjust per-strip volume gain and fade-in/fade-out envelopes, and export clean uncompressed **WAV** or muxed **MP4**.
3. When automating video + audio delivery externally (Termux/Linux/Windows/macOS), pass `--audio soundtrack.wav` to `tools/ffmpeg/render-frames-to-mp4.sh` to mux AAC audio (`192k`) synchronized with the rendered video frames.
4. Keep peak loudness below `-1.0 dBTP` to prevent clipping on mobile speakers.

## Capabilities
- **In-App Audio Sequencer**: Multi-track audio strips synced to animation Timeline frames, volume/fade controls, real-time playback preview, and native WAV export.
- **FFmpeg Audio Utilities**: WAV/MP3/AAC transcoding, loudness normalization (`loudnorm`), trimming to animation duration, and video/audio muxing.

## Required Tools
- `set_timeline_range`
- `play_animation`
- `ffmpeg_render_frames` (`tools/ffmpeg/render-frames-to-mp4.sh`)

## Dependencies
- `ffmpeg`

## Supported Platforms
- Android (Termux)
- Linux
- Windows
- macOS

## Execution Workflow
1. Match Timeline duration in Ultimate 3D Studio (`set_timeline_range`) to the target audio cue length (e.g., `120` frames at `24` FPS = `5.0` seconds).
2. Place and trim audio strips in Ultimate 3D Studio's Sequencer or normalize external WAV assets with FFmpeg.
3. Preview animation + audio timing (`play_animation`).
4. Export master WAV from Ultimate 3D Studio or mux the soundtrack with rendered frames via `tools/ffmpeg/render-frames-to-mp4.sh --audio track.wav`.

## Examples
```bash
# Normalize a WAV soundtrack to broadcast loudness and trim to 5 seconds
ffmpeg -y -i raw_audio.wav -t 5 -af "loudnorm=I=-16:TP=-1.5:LRA=11" mastered_audio.wav

# Mux rendered frames with the mastered WAV soundtrack
bash tools/ffmpeg/render-frames-to-mp4.sh \
  --input-dir ./frames \
  --fps 24 \
  --audio mastered_audio.wav \
  --output final_with_audio.mp4
```

## Limitations
- MCP v2.0.0 does not expose direct audio strip waveform editing tools; interactive audio placement and WAV export happen in Ultimate 3D Studio's Video/Audio Sequencer, while automated mixing/muxing uses FFmpeg.
