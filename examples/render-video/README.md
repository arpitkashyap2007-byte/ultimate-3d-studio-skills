# Example: Render Animated Frames to H.264 MP4 Video

Steps through Ultimate 3D Studio's Timeline frame-by-frame via MCP v2.0.0 (`set_current_frame` + `capture_viewport`), saves numbered PNGs, and encodes them into a universally playable `yuv420p` H.264 MP4 using `tools/ffmpeg/render-frames-to-mp4.sh`.

## Run

```bash
export U3DS_MCP_URL="http://127.0.0.1:8765/mcp"
export U3DS_MCP_TOKEN="YOUR_MCP_BEARER_TOKEN"

bash examples/render-video/render_pipeline.sh \
  --start-frame 1 \
  --end-frame 48 \
  --fps 24 \
  --output studio_turntable.mp4
```

Optional audio soundtrack:
```bash
bash examples/render-video/render_pipeline.sh \
  --start-frame 1 \
  --end-frame 48 \
  --fps 24 \
  --audio soundtrack.wav \
  --output studio_turntable.mp4
```
