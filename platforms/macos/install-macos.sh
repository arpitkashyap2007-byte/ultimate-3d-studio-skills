#!/usr/bin/env bash
set -euo pipefail

# macOS Installer for ultimate-3d-studio-skills (Apple Silicon & Intel)

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/../.." && pwd)"
DEPS_ONLY=false
DRY_RUN=false
WITH_BLENDER=false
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
    --with-blender)
      WITH_BLENDER=true
      shift
      ;;
    *)
      PASSTHROUGH_ARGS+=("$1")
      shift
      ;;
  esac
done

echo "[macos] Architecture: $(uname -m)"

if command -v brew >/dev/null 2>&1; then
  PKGS=(git python node ffmpeg)
  if [[ "${DRY_RUN}" == "true" ]]; then
    echo "[macos][dry-run] Would run: brew install ${PKGS[*]}"
    if [[ "${WITH_BLENDER}" == "true" ]]; then
      echo "[macos][dry-run] Would run: brew install --cask blender"
    fi
  else
    echo "[macos] Installing packages via Homebrew: ${PKGS[*]}"
    brew install "${PKGS[@]}"
    if [[ "${WITH_BLENDER}" == "true" ]]; then
      echo "[macos] Installing desktop Blender cask..."
      brew install --cask blender
    fi
  fi
else
  echo "[macos] Homebrew not found. Install Homebrew from https://brew.sh or install git, python3, node, and ffmpeg manually."
fi

if [[ "${DEPS_ONLY}" == "true" ]]; then
  exit 0
fi

bash "${REPO_ROOT}/installers/install.sh" --skip-deps "${PASSTHROUGH_ARGS[@]}"
