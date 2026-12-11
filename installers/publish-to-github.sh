#!/usr/bin/env bash
set -euo pipefail

# Publishes the standalone ultimate-3d-studio-skills folder to a NEW public GitHub repository.
# Requires either GitHub CLI (`gh auth login`) OR a personal access token in `GITHUB_TOKEN`.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
REPO_NAME="${REPO_NAME:-ultimate-3d-studio-skills}"
REPO_DESC="Official portable AI skills, tools, workflows, MCP integrations and environment installers for Ultimate 3D Studio."

echo "[publish] Validating repository before publishing..."
python3 "${REPO_ROOT}/tools/utilities/validate-skills.py"

if [[ ! -d "${REPO_ROOT}/.git" ]]; then
  echo "[publish] Initializing standalone Git repository in ${REPO_ROOT}..."
  git -C "${REPO_ROOT}" init -b main
fi

git -C "${REPO_ROOT}" add -A
if ! git -C "${REPO_ROOT}" diff --cached --quiet; then
  git -C "${REPO_ROOT}" commit -m "chore: initial release of ultimate-3d-studio-skills v2.0.0"
fi

if command -v gh >/dev/null 2>&1 && gh auth status >/dev/null 2>&1; then
  echo "[publish] Using authenticated GitHub CLI (gh)..."
  if gh repo view "${REPO_NAME}" >/dev/null 2>&1; then
    OWNER="$(gh api user -q .login)"
    REMOTE_URL="https://github.com/${OWNER}/${REPO_NAME}.git"
    git -C "${REPO_ROOT}" remote remove origin 2>/dev/null || true
    git -C "${REPO_ROOT}" remote add origin "${REMOTE_URL}"
    git -C "${REPO_ROOT}" push -u origin main
  else
    (
      cd "${REPO_ROOT}"
      gh repo create "${REPO_NAME}" \
        --public \
        --description "${REPO_DESC}" \
        --source . \
        --remote origin \
        --push
    )
  fi
  echo "[publish] Published successfully via GitHub CLI."
  exit 0
fi

if [[ -n "${GITHUB_TOKEN:-}" ]]; then
  echo "[publish] Using GITHUB_TOKEN with GitHub REST API..."
  OWNER="$(python3 - <<'PY'
import json, os, urllib.request
req = urllib.request.Request(
    "https://api.github.com/user",
    headers={
        "Authorization": f"Bearer {os.environ['GITHUB_TOKEN']}",
        "Accept": "application/vnd.github+json",
        "User-Agent": "ultimate-3d-studio-skills-publisher",
    },
)
with urllib.request.urlopen(req, timeout=20) as resp:
    print(json.loads(resp.read().decode("utf-8"))["login"])
PY
)"
  python3 - "${REPO_NAME}" "${REPO_DESC}" <<'PY'
import json, os, sys, urllib.error, urllib.request
name, desc = sys.argv[1], sys.argv[2]
payload = json.dumps({"name": name, "description": desc, "private": False}).encode("utf-8")
req = urllib.request.Request(
    "https://api.github.com/user/repos",
    data=payload,
    method="POST",
    headers={
        "Authorization": f"Bearer {os.environ['GITHUB_TOKEN']}",
        "Accept": "application/vnd.github+json",
        "Content-Type": "application/json",
        "User-Agent": "ultimate-3d-studio-skills-publisher",
    },
)
try:
    with urllib.request.urlopen(req, timeout=20) as resp:
        info = json.loads(resp.read().decode("utf-8"))
        print(f"[publish] Created repository: {info['html_url']}")
except urllib.error.HTTPError as exc:
    body = exc.read().decode("utf-8", errors="replace")
    if exc.code == 422 and "already exists" in body:
        print("[publish] Repository already exists; pushing updates to main...")
    else:
        raise SystemExit(f"GitHub API error ({exc.code}): {body}")
PY
  REMOTE_URL="https://github.com/${OWNER}/${REPO_NAME}.git"
  git -C "${REPO_ROOT}" remote remove origin 2>/dev/null || true
  git -C "${REPO_ROOT}" remote add origin "${REMOTE_URL}"
  git -C "${REPO_ROOT}" -c "http.extraHeader=Authorization: Bearer ${GITHUB_TOKEN}" push -u origin main
  echo "[publish] Published to https://github.com/${OWNER}/${REPO_NAME}"
  exit 0
fi

cat >&2 <<'EOF'
Error: No GitHub authorization found.
To publish ultimate-3d-studio-skills automatically, do one of the following:
  Option A (recommended): Install GitHub CLI and authenticate:
      gh auth login
      bash installers/publish-to-github.sh
  Option B: Export a GitHub Personal Access Token (repo scope) in your terminal:
      export GITHUB_TOKEN="YOUR_GITHUB_PAT"
      bash installers/publish-to-github.sh
EOF
exit 1
