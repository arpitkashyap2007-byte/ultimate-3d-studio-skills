#!/usr/bin/env bash
set -euo pipefail

# Updater for ultimate-3d-studio-skills
# Pulls latest repository changes (if git checkout) and refreshes ~/.ultimate3dstudio.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
INSTALL_HOME="${U3DS_HOME:-${HOME}/.ultimate3dstudio}"

echo "[u3ds-update] Updating from ${REPO_ROOT}..."

if [[ -d "${REPO_ROOT}/.git" ]] && command -v git >/dev/null 2>&1; then
  echo "[u3ds-update] Pulling latest git commits..."
  git -C "${REPO_ROOT}" pull --ff-only
else
  echo "[u3ds-update] Non-git directory detected; syncing local files directly."
fi

bash "${REPO_ROOT}/installers/install.sh" --all --skip-deps --install-dir "${INSTALL_HOME}"
echo "[u3ds-update] Update complete."
