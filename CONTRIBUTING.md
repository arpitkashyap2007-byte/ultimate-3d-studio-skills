# Contributing to Ultimate 3D Studio Skills

Thank you for helping improve `ultimate-3d-studio-skills`!

## Ground Rules

1. **Ground Every Skill in Real Capabilities**: Only document tools, engines, primitives, shaders, and workflows that genuinely exist in Ultimate 3D Studio or verified companion tools (`python3`, `node`, `ffmpeg`, desktop `blender`). Do not invent fictional MCP endpoints or parameters.
2. **Never Commit Secrets**: Never add API keys, Bearer tokens (`u3d_...`), Firebase configs, passwords, or private local paths. Always use environment variables (`U3DS_MCP_URL`, `U3DS_MCP_TOKEN`) and placeholders.
3. **Preserve Cross-Platform Safety**:
   - Shell scripts must use `set -euo pipefail`, quote all variable expansions, and remain compatible with both GNU/Linux and Android Termux (`$PREFIX`).
   - Never add desktop-only binaries (such as desktop Blender) to the Android Termux installer.
4. **Keep Manifests and Docs in Sync**: Whenever you add or modify a skill or MCP tool, update:
   - `skills/<skill-name>/SKILL.md`
   - `manifests/skills.json`
   - `manifests/tools.json` (if tool schemas changed)
   - `manifests/dependencies.json` and `manifests/platforms.json` (if runtime requirements changed)

## Required Sections in Every `SKILL.md`

Every `SKILL.md` file must include all 11 standard headings:
1. `## Skill Name` (or top `#` header + metadata)
2. `## Description`
3. `## Version`
4. `## Instructions`
5. `## Capabilities`
6. `## Required Tools`
7. `## Dependencies`
8. `## Supported Platforms`
9. `## Execution Workflow`
10. `## Examples`
11. `## Limitations`

## Validation Before Submitting a Pull Request

Run the automated checks from the repository root:

```bash
python3 tools/utilities/validate-skills.py
bash -n installers/*.sh platforms/termux/*.sh platforms/linux/*.sh platforms/macos/*.sh tools/ffmpeg/*.sh
python3 -m py_compile tools/python/u3ds_mcp_client.py tools/utilities/validate-skills.py tools/blender/import-u3ds-glb.py
node --check tools/nodejs/mcp-bridge-check.mjs
```

All checks must pass with exit code `0`.
