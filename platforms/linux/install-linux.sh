#!/usr/bin/env bash
set -euo pipefail

# Linux Installer for ultimate-3d-studio-skills
# Supports apt-get (Debian/Ubuntu), dnf (Fedora/RHEL), and pacman (Arch).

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

SUDO=""
if [[ "${EUID:-$(id -u)}" -ne 0 ]] && command -v sudo >/dev/null 2>&1; then
  SUDO="sudo"
fi

install_packages() {
  if command -v apt-get >/dev/null 2>&1; then
    local pkgs=(git python3 nodejs npm ffmpeg)
    [[ "${WITH_BLENDER}" == "true" ]] && pkgs+=(blender)
    if [[ "${DRY_RUN}" == "true" ]]; then
      echo "[linux][dry-run] Would run: ${SUDO} apt-get update && ${SUDO} apt-get install -y ${pkgs[*]}"
    else
      ${SUDO} apt-get update
      ${SUDO} apt-get install -y "${pkgs[@]}"
    fi
  elif command -v dnf >/dev/null 2>&1; then
    local pkgs=(git python3 nodejs ffmpeg)
    [[ "${WITH_BLENDER}" == "true" ]] && pkgs+=(blender)
    if [[ "${DRY_RUN}" == "true" ]]; then
      echo "[linux][dry-run] Would run: ${SUDO} dnf install -y ${pkgs[*]}"
    else
      ${SUDO} dnf install -y "${pkgs[@]}"
    fi
  elif command -v pacman >/dev/null 2>&1; then
    local pkgs=(git python nodejs npm ffmpeg)
    [[ "${WITH_BLENDER}" == "true" ]] && pkgs+=(blender)
    if [[ "${DRY_RUN}" == "true" ]]; then
      echo "[linux][dry-run] Would run: ${SUDO} pacman -S --needed --noconfirm ${pkgs[*]}"
    else
      ${SUDO} pacman -S --needed --noconfirm "${pkgs[@]}"
    fi
  else
    echo "[linux] No supported package manager (apt-get/dnf/pacman) detected. Please install git, python3, nodejs, and ffmpeg manually."
  fi
}

install_packages

if [[ "${DEPS_ONLY}" == "true" ]]; then
  exit 0
fi

bash "${REPO_ROOT}/installers/install.sh" --skip-deps "${PASSTHROUGH_ARGS[@]}"
