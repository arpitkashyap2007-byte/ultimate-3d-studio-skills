#!/usr/bin/env bash
set -euo pipefail

# End-to-end example: Capture Timeline frames from Ultimate 3D Studio via MCP v2.0.0
# and encode them to an H.264 MP4 video using FFmpeg.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/../.." && pwd)"

START_FRAME=1
END_FRAME=48
FPS=24
WIDTH=960
HEIGHT=540
FRAMES_DIR="${SCRIPT_DIR}/frames"
OUTPUT="${SCRIPT_DIR}/render_output.mp4"
AUDIO=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --start-frame) START_FRAME="$2"; shift 2 ;;
    --end-frame)   END_FRAME="$2"; shift 2 ;;
    --fps)         FPS="$2"; shift 2 ;;
    --width)       WIDTH="$2"; shift 2 ;;
    --height)      HEIGHT="$2"; shift 2 ;;
    --frames-dir)  FRAMES_DIR="$2"; shift 2 ;;
    --output)      OUTPUT="$2"; shift 2 ;;
    --audio)       AUDIO="$2"; shift 2 ;;
    -h|--help)
      echo "Usage: bash examples/render-video/render_pipeline.sh [--start-frame 1] [--end-frame 48] [--fps 24] [--audio file.wav] [--output out.mp4]"
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      exit 1
      ;;
  esac
done

mkdir -p "${FRAMES_DIR}"

echo "[render-pipeline] Capturing frames ${START_FRAME}..${END_FRAME} (${WIDTH}x${HEIGHT})..."
python3 - "${REPO_ROOT}" "${FRAMES_DIR}" "${START_FRAME}" "${END_FRAME}" "${WIDTH}" "${HEIGHT}" <<'PY'
import sys
from pathlib import Path

repo_root = Path(sys.argv[1])
frames_dir = Path(sys.argv[2])
start_f, end_f = int(sys.argv[3]), int(sys.argv[4])
width, height = int(sys.argv[5]), int(sys.argv[6])

sys.path.insert(0, str(repo_root / "tools" / "python"))
from u3ds_mcp_client import U3dsMcpClient, save_first_image_block

client = U3dsMcpClient()
client.initialize()
client.call_tool("set_shading_mode", {"mode": "RENDERED"})

seq = 1
for frame in range(start_f, end_f + 1):
    client.call_tool("set_current_frame", {"frame": frame})
    result = client.call_tool(
        "capture_viewport",
        {"cameraAngle": "current", "format": "png", "width": width, "height": height},
    )
    out_file = frames_dir / f"frame_{seq:04d}.png"
    if not save_first_image_block(result, out_file):
        raise SystemExit(f"Failed to capture image for frame {frame}")
    print(f"  captured frame {frame} -> {out_file.name}")
    seq += 1
PY

FFMPEG_CMD=(
  bash "${REPO_ROOT}/tools/ffmpeg/render-frames-to-mp4.sh"
  --input-dir "${FRAMES_DIR}"
  --fps "${FPS}"
  --output "${OUTPUT}"
)
if [[ -n "${AUDIO}" ]]; then
  FFMPEG_CMD+=(--audio "${AUDIO}")
fi

"${FFMPEG_CMD[@]}"
echo "[render-pipeline] Video ready at ${OUTPUT}"
