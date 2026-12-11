#!/usr/bin/env bash
set -euo pipefail

# Android Termux Installer for ultimate-3d-studio-skills
# Installs Termux-compatible dependencies ONLY (git, python, nodejs-lts, ffmpeg).
# Never attempts to install desktop Blender on Android.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/../.." && pwd)"
DEPS_ONLY=false
DRY_RUN=false
AUTO_YES=false
PASSTHROUGH_ARGS=()

while [[ $# -gt 0 ]]; do
  case "$1" in
    --deps-only)
      DEPS_ONLY=true
      shift
      ;;
    --dry-run)
      DRY_RUN=true
      PASSTHROUGH_ARGS+=("$1")
      shift
      ;;
    --yes)
      AUTO_YES=true
      PASSTHROUGH_ARGS+=("$1")
      shift
      ;;
    --with-blender)
      echo "[termux] Skipping desktop Blender (unsupported on Android Termux)."
      shift
      ;;
    *)
      PASSTHROUGH_ARGS+=("$1")
      shift
      ;;
  esac
done

ARCH="$(uname -m)"
echo "[termux] Detected architecture: ${ARCH}"

case "${ARCH}" in
  aarch64|arm64|armv7l|armv8l|x86_64)
    ;;
  *)
    echo "[termux] Warning: Unverified Android CPU architecture '${ARCH}'." >&2
    ;;
esac

if [[ -z "${TERMUX_VERSION:-}" && "${PREFIX:-}" != *"com.termux"* ]]; then
  echo "[termux] Notice: Not running inside Termux (\$PREFIX=${PREFIX:-unset})."
  if [[ "${DRY_RUN}" == "false" && "${DEPS_ONLY}" == "true" ]]; then
    echo "[termux] Skipping 'pkg' commands outside Termux."
    exit 0
  fi
fi

PACKAGES=(git python nodejs-lts ffmpeg)

if [[ "${DRY_RUN}" == "true" ]]; then
  echo "[termux][dry-run] Would run: pkg update -y && pkg install -y ${PACKAGES[*]}"
else
  if command -v pkg >/dev/null 2>&1; then
    echo "[termux] Updating Termux package index and installing: ${PACKAGES[*]}"
    pkg update -y
    pkg install -y "${PACKAGES[@]}"
  else
    echo "[termux] Warning: 'pkg' not found; verify git, python3, node, and ffmpeg are installed."
  fi
fi

if [[ "${DEPS_ONLY}" == "true" ]]; then
  exit 0
fi

# Run universal installer to deploy skills and MCP config for localhost Android MCP server
bash "${REPO_ROOT}/installers/install.sh" \
  --skip-deps \
  --mcp-url "http://127.0.0.1:8765/mcp" \
  "${PASSTHROUGH_ARGS[@]}"
