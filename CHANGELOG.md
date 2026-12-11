# Changelog

All notable changes to `ultimate-3d-studio-skills` are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [2.0.0] - 2026-12-10

### Added
- Complete portable skill suite containing 19 structured `SKILL.md` modules aligned with Ultimate 3D Studio's native engines and MCP v2.0.0 server.
- Machine-readable manifests (`manifests/skills.json`, `manifests/tools.json`, `manifests/dependencies.json`, `manifests/platforms.json`) covering all 35 MCP v2.0.0 tools and companion CLI utilities.
- Universal cross-platform installers (`installers/install.sh`, `installers/update.sh`, `installers/uninstall.sh`, `installers/publish-to-github.sh`) plus dedicated platform scripts for Android Termux, Linux, Windows PowerShell, and macOS.
- Zero-dependency Python 3 MCP v2.0.0 client (`tools/python/u3ds_mcp_client.py`), Node.js connectivity check (`tools/nodejs/mcp-bridge-check.mjs`), FFmpeg video assembly helper (`tools/ffmpeg/render-frames-to-mp4.sh`), Blender `.glb` import script (`tools/blender/import-u3ds-glb.py`), and repository validator (`tools/utilities/validate-skills.py`).
- Five runnable end-to-end examples: `create-3d-scene`, `generate-landscape`, `create-character`, `animate-scene`, and `render-video`.
- Full documentation suite under `docs/` covering installation, Termux, desktop platforms, skill authoring, MCP v2.0.0 usage, and troubleshooting.
