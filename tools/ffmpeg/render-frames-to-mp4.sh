#!/usr/bin/env bash
set -euo pipefail

# Cross-platform FFmpeg frame sequence assembler (Termux, Linux, macOS, Git Bash)
# Converts sequential PNG/JPG renders (e.g. frame_0001.png) into H.264 MP4 with optional audio.

INPUT_DIR=""
PATTERN="frame_%04d.png"
FPS="24"
OUTPUT="render.mp4"
AUDIO=""
CRF="18"

usage() {
  cat <<'EOF'
Usage:
  bash tools/ffmpeg/render-frames-to-mp4.sh --input-dir DIR [OPTIONS]

Options:
  --input-dir DIR     Directory containing sequential rendered frames (required)
  --pattern PATTERN   Input filename pattern (default: frame_%04d.png)
  --fps NUMBER        Output frame rate (default: 24)
  --output FILE       Output MP4 path (default: render.mp4)
  --audio FILE        Optional WAV/MP3/AAC audio track to mux
  --crf NUMBER        H.264 quality factor 14-28 (lower = higher quality, default: 18)
  -h, --help          Show help
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --input-dir)
      INPUT_DIR="$2"
      shift 2
      ;;
    --pattern)
      PATTERN="$2"
      shift 2
      ;;
    --fps)
      FPS="$2"
      shift 2
      ;;
    --output)
      OUTPUT="$2"
      shift 2
      ;;
    --audio)
      AUDIO="$2"
      shift 2
      ;;
    --crf)
      CRF="$2"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage
      exit 1
      ;;
  esac
done

if [[ -z "${INPUT_DIR}" ]]; then
  echo "Error: --input-dir is required." >&2
  usage
  exit 1
fi

if [[ ! -d "${INPUT_DIR}" ]]; then
  echo "Error: Input directory '${INPUT_DIR}' does not exist." >&2
  exit 1
fi

if ! command -v ffmpeg >/dev/null 2>&1; then
  echo "Error: ffmpeg is not installed. Run the platform installer first." >&2
  exit 1
fi

INPUT_SPEC="${INPUT_DIR%/}/${PATTERN}"
FFMPEG_ARGS=(
  -y
  -framerate "${FPS}"
  -i "${INPUT_SPEC}"
)

if [[ -n "${AUDIO}" ]]; then
  if [[ ! -f "${AUDIO}" ]]; then
    echo "Error: Audio file '${AUDIO}' does not exist." >&2
    exit 1
  fi
  FFMPEG_ARGS+=(-i "${AUDIO}" -c:a aac -b:a 192k -shortest)
fi

FFMPEG_ARGS+=(
  -c:v libx264
  -crf "${CRF}"
  -pix_fmt yuv420p
  -movflags +faststart
  "${OUTPUT}"
)

echo "[u3ds-ffmpeg] Encoding ${INPUT_SPEC} -> ${OUTPUT} (${FPS} fps, CRF ${CRF})"
ffmpeg "${FFMPEG_ARGS[@]}"
echo "[u3ds-ffmpeg] Done: ${OUTPUT}"
