#!/usr/bin/env bash
set -euo pipefail

# Universal Installer for ultimate-3d-studio-skills
# Automatically detects Android Termux, Linux, or macOS and installs selected or all skills.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
INSTALL_HOME="${U3DS_HOME:-${HOME}/.ultimate3dstudio}"
MCP_URL="http://127.0.0.1:8765/mcp"
INSTALL_ALL=false
SKIP_DEPS=false
DRY_RUN=false
AUTO_YES=false
WITH_BLENDER=false
SELECTED_SKILLS=()

usage() {
  cat <<'EOF'
Ultimate 3D Studio Skills — Universal Installer

Usage:
  bash installers/install.sh [OPTIONS]

Options:
  --all               Install all 19 portable skills (default if no --skill given)
  --skill <name>      Install a specific skill (may be repeated)
  --list              List all available skills and exit
  --mcp-url <url>     MCP endpoint URL for mcp-config.json (default: http://127.0.0.1:8765/mcp)
  --install-dir <dir> Target install directory (default: ~/.ultimate3dstudio)
  --with-blender      Install desktop Blender (Linux/macOS only; ignored on Android Termux)
  --skip-deps         Skip OS package installation
  --dry-run           Preview actions without modifying files or packages
  --yes               Skip interactive confirmations
  -h, --help          Show this help message
EOF
}

detect_platform() {
  if [[ -n "${TERMUX_VERSION:-}" ]] || [[ "${PREFIX:-}" == *"com.termux"* ]]; then
    echo "termux"
  elif [[ "$(uname -s)" == "Darwin" ]]; then
    echo "macos"
  elif [[ "$(uname -s)" == "Linux" ]]; then
    echo "linux"
  else
    echo "unknown"
  fi
}

list_skills() {
  echo "Available Ultimate 3D Studio skills:"
  for dir in "${REPO_ROOT}/skills"/*; do
    if [[ -f "${dir}/SKILL.md" ]]; then
      echo "  - $(basename "${dir}")"
    fi
  done
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --all)
      INSTALL_ALL=true
      shift
      ;;
    --skill)
      if [[ $# -lt 2 ]]; then
        echo "Error: --skill requires a skill name." >&2
        exit 1
      fi
      SELECTED_SKILLS+=("$2")
      shift 2
      ;;
    --list)
      list_skills
      exit 0
      ;;
    --mcp-url)
      if [[ $# -lt 2 ]]; then
        echo "Error: --mcp-url requires a URL." >&2
        exit 1
      fi
      MCP_URL="$2"
      shift 2
      ;;
    --install-dir)
      if [[ $# -lt 2 ]]; then
        echo "Error: --install-dir requires a path." >&2
        exit 1
      fi
      INSTALL_HOME="$2"
      shift 2
      ;;
    --with-blender)
      WITH_BLENDER=true
      shift
      ;;
    --skip-deps)
      SKIP_DEPS=true
      shift
      ;;
    --dry-run)
      DRY_RUN=true
      shift
      ;;
    --yes)
      AUTO_YES=true
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Error: Unknown option '$1'" >&2
      usage
      exit 1
      ;;
  esac
done

if [[ ${#SELECTED_SKILLS[@]} -eq 0 ]]; then
  INSTALL_ALL=true
fi

PLATFORM="$(detect_platform)"
ARCH="$(uname -m)"
echo "[u3ds-install] Platform: ${PLATFORM} (${ARCH})"
echo "[u3ds-install] Target directory: ${INSTALL_HOME}"

if [[ "${PLATFORM}" == "unknown" ]]; then
  echo "Error: Unsupported shell platform. On Windows, run platforms/windows/install-windows.ps1" >&2
  exit 1
fi

# Delegate dependency setup to the appropriate platform installer unless skipped
if [[ "${SKIP_DEPS}" == "false" ]]; then
  PLATFORM_ARGS=("--deps-only")
  if [[ "${DRY_RUN}" == "true" ]]; then
    PLATFORM_ARGS+=("--dry-run")
  fi
  if [[ "${AUTO_YES}" == "true" ]]; then
    PLATFORM_ARGS+=("--yes")
  fi
  if [[ "${WITH_BLENDER}" == "true" && "${PLATFORM}" != "termux" ]]; then
    PLATFORM_ARGS+=("--with-blender")
  elif [[ "${WITH_BLENDER}" == "true" && "${PLATFORM}" == "termux" ]]; then
    echo "[u3ds-install] Note: Desktop Blender is not supported on Android Termux and will be skipped."
  fi

  case "${PLATFORM}" in
    termux)
      bash "${REPO_ROOT}/platforms/termux/install-termux.sh" "${PLATFORM_ARGS[@]}"
      ;;
    linux)
      bash "${REPO_ROOT}/platforms/linux/install-linux.sh" "${PLATFORM_ARGS[@]}"
      ;;
    macos)
      bash "${REPO_ROOT}/platforms/macos/install-macos.sh" "${PLATFORM_ARGS[@]}"
      ;;
  esac
fi

# Resolve skill list
TO_INSTALL=()
if [[ "${INSTALL_ALL}" == "true" ]]; then
  for dir in "${REPO_ROOT}/skills"/*; do
    if [[ -f "${dir}/SKILL.md" ]]; then
      TO_INSTALL+=("$(basename "${dir}")")
    fi
  done
else
  for skill in "${SELECTED_SKILLS[@]}"; do
    if [[ ! -f "${REPO_ROOT}/skills/${skill}/SKILL.md" ]]; then
      echo "Error: Unknown skill '${skill}'. Run with --list to see valid skills." >&2
      exit 1
    fi
    TO_INSTALL+=("${skill}")
  done
fi

if [[ "${DRY_RUN}" == "true" ]]; then
  echo "[dry-run] Would create ${INSTALL_HOME}/{skills,manifests,tools,examples}"
  echo "[dry-run] Would install ${#TO_INSTALL[@]} skill(s): ${TO_INSTALL[*]}"
  echo "[dry-run] Would write ${INSTALL_HOME}/mcp-config.json pointing to ${MCP_URL}"
  exit 0
fi

mkdir -p "${INSTALL_HOME}/skills" "${INSTALL_HOME}/manifests" "${INSTALL_HOME}/tools"

for skill in "${TO_INSTALL[@]}"; do
  mkdir -p "${INSTALL_HOME}/skills/${skill}"
  cp -f "${REPO_ROOT}/skills/${skill}/SKILL.md" "${INSTALL_HOME}/skills/${skill}/SKILL.md"
done

cp -f "${REPO_ROOT}/manifests/"*.json "${INSTALL_HOME}/manifests/"
cp -R "${REPO_ROOT}/tools/." "${INSTALL_HOME}/tools/"

CONFIG_FILE="${INSTALL_HOME}/mcp-config.json"
if [[ ! -f "${CONFIG_FILE}" ]]; then
  cat > "${CONFIG_FILE}" <<EOF
{
  "mcpServers": {
    "ultimate-3d-studio": {
      "transport": "http",
      "url": "${MCP_URL}",
      "protocolVersion": "2024-11-05",
      "headers": {
        "Authorization": "Bearer \${U3DS_MCP_TOKEN}"
      }
    }
  }
}
EOF
  echo "[u3ds-install] Created ${CONFIG_FILE}"
else
  echo "[u3ds-install] Preserved existing ${CONFIG_FILE}"
fi

# Record source repo path for update.sh
printf '%s\n' "${REPO_ROOT}" > "${INSTALL_HOME}/.source-repo"

echo "[u3ds-install] Installed ${#TO_INSTALL[@]} skill(s) into ${INSTALL_HOME}/skills"

# Verify installation
if command -v python3 >/dev/null 2>&1; then
  echo "[u3ds-install] Running repository validation..."
  python3 "${REPO_ROOT}/tools/utilities/validate-skills.py" --quiet
  echo "[u3ds-install] Verification passed."
else
  echo "[u3ds-install] Warning: python3 not found in PATH; skipped automated validator."
fi

cat <<EOF

Next steps:
  1. Start the MCP v2.0.0 server inside Ultimate 3D Studio on Android.
  2. Export your local session token (never commit tokens to Git):
       export U3DS_MCP_URL="${MCP_URL}"
       export U3DS_MCP_TOKEN="YOUR_MCP_BEARER_TOKEN"
  3. Test connection:
       python3 "${INSTALL_HOME}/tools/python/u3ds_mcp_client.py" --list-tools
EOF
