#!/usr/bin/env bash
set -euo pipefail

# Clean uninstaller for ultimate-3d-studio-skills
# Removes ~/.ultimate3dstudio without touching system packages or the Android app.

INSTALL_HOME="${U3DS_HOME:-${HOME}/.ultimate3dstudio}"
FORCE=false

while [[ $# -gt 0 ]]; do
  case "$1" in
    --install-dir)
      INSTALL_HOME="$2"
      shift 2
      ;;
    --yes|-y)
      FORCE=true
      shift
      ;;
    -h|--help)
      echo "Usage: bash installers/uninstall.sh [--install-dir DIR] [--yes]"
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      exit 1
      ;;
  esac
done

if [[ ! -d "${INSTALL_HOME}" ]]; then
  echo "[u3ds-uninstall] Nothing to remove (${INSTALL_HOME} does not exist)."
  exit 0
fi

# Guard against accidental root or home deletion
if [[ "${INSTALL_HOME}" == "/" || "${INSTALL_HOME}" == "${HOME}" ]]; then
  echo "Error: Refusing to delete unsafe directory '${INSTALL_HOME}'." >&2
  exit 1
fi

if [[ "${FORCE}" == "false" ]]; then
  read -r -p "Remove '${INSTALL_HOME}'? [y/N] " REPLY
  if [[ ! "${REPLY}" =~ ^[Yy]$ ]]; then
    echo "[u3ds-uninstall] Aborted."
    exit 0
  fi
fi

rm -rf "${INSTALL_HOME}"
echo "[u3ds-uninstall] Removed ${INSTALL_HOME}."
echo "[u3ds-uninstall] System packages (git, python3, node, ffmpeg) were left intact."
