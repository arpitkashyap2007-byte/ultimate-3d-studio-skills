# Ultimate 3D Studio Skills

Official portable AI skills, MCP v2.0.0 tool definitions, 3D production workflows, and cross-platform environment installers for **Ultimate 3D Studio**.

## Overview

`ultimate-3d-studio-skills` packages the real capabilities, built-in Model Context Protocol (MCP) v2.0.0 tools, modeling/sculpting/rendering workflows, and automation utilities of **Ultimate 3D Studio** into a standalone, portable repository that works across:

- **Android (Termux)** — native `aarch64` / `armv7l` / `x86_64` companion scripts & MCP client workflows (no desktop Blender required)
- **Linux** — full MCP automation, FFmpeg video assembly, Python/Node.js bridges, and optional Blender interop
- **Windows** — PowerShell installer, MCP automation scripts, FFmpeg pipeline, and optional Blender interop
- **macOS** — Homebrew-assisted installer for Apple Silicon & Intel Macs, MCP tools, and optional Blender interop

> **Privacy & Security**: This repository contains zero API keys, zero Bearer tokens, zero Firebase credentials, and zero user project data. All runtime credentials are supplied via local environment variables (`U3DS_MCP_URL`, `U3DS_MCP_TOKEN`).

## Quick Install

### Linux / macOS / Android Termux
```bash
git clone https://github.com/<your-username>/ultimate-3d-studio-skills.git
cd ultimate-3d-studio-skills
bash installers/install.sh --all
```

Install a specific skill only:
```bash
bash installers/install.sh --skill 3d-modeling
```

### Windows (PowerShell)
```powershell
git clone https://github.com/<your-username>/ultimate-3d-studio-skills.git
cd ultimate-3d-studio-skills
powershell -ExecutionPolicy Bypass -File platforms\windows\install-windows.ps1 -All
```

See [INSTALL.md](INSTALL.md) and [docs/installation.md](docs/installation.md) for full platform details.

## Included Skills (19)

| Skill | Category | Primary Engine / Interface | Platforms |
| --- | --- | --- | --- |
| [`3d-modeling`](skills/3d-modeling/SKILL.md) | Modeling | 22+ primitives, Edit Mode, modifiers, deformers, MCP v2.0.0 | All |
| [`blender`](skills/blender/SKILL.md) | Interop | `.glb`/`.gltf`/`.obj`+`.mtl` round-trip bridge & Blender Python import | Linux, Windows, macOS (Termux: export/import only) |
| [`landscape-generation`](skills/landscape-generation/SKILL.md) | Environment | 16 biomes, terrain heightfields, rivers, foliage, ocean, sky/weather | All |
| [`character-creation`](skills/character-creation/SKILL.md) | Character | Humanoid generator, proportions, facial expressions, fur & organic sculpt | All |
| [`animation`](skills/animation/SKILL.md) | Animation | Timeline, keyframes (`LINEAR`/`BEZIER`/`STEP`), Dope Sheet, F-Curve, constraints | All |
| [`sculpting`](skills/sculpting/SKILL.md) | Sculpting | 16+ brushes, symmetry, Dyntopo, Voxel Remesh, layers, `sculpt_displace` | All |
| [`uv-editing`](skills/uv-editing/SKILL.md) | Texturing | Seams, UV unwrap projections, island packing, stretch diagnostics | All |
| [`texture-painting`](skills/texture-painting/SKILL.md) | Texturing | 3D paint canvas, procedural textures, multi-pass PBR map baking | All |
| [`materials`](skills/materials/SKILL.md) | Shading | Principled BSDF, 20-node shader graph, PBR maps, fur shell shader | All |
| [`lighting`](skills/lighting/SKILL.md) | Lighting | Point/Sun/Spot/Area lights (up to 6 real-time) & 10 IBL HDRI presets | All |
| [`rendering`](skills/rendering/SKILL.md) | Rendering | CPU BVH Monte Carlo Path Tracer, ACES tone mapping, denoiser, render queue | All |
| [`geometry-nodes`](skills/geometry-nodes/SKILL.md) | Procedural | Procedural node graphs (Wave Grid, Spiral Tower, Crystal Cluster, Twisted Pillar, Dome) | All |
| [`compositing`](skills/compositing/SKILL.md) | Post-FX | 18-node compositor, chroma key, 2D motion tracking, color grading | All |
| [`video-editing`](skills/video-editing/SKILL.md) | Video | Multi-track Video Sequencer, H.264 MP4 export, FFmpeg batch frame assembly | All |
| [`audio-editing`](skills/audio-editing/SKILL.md) | Audio | Multi-track audio strips, fades, sync with Timeline, WAV export | All |
| [`rigging`](skills/rigging/SKILL.md) | Rigging | Armatures (`empty`/`humanoid`/`quadruped`), bones, 2-bone IK/FK, LBS skinning | All |
| [`physics`](skills/physics/SKILL.md) | Simulation | Rigid body, cloth, hair/fur strand simulation, particle emitters | All |
| [`ai-agent`](skills/ai-agent/SKILL.md) | AI Automation | AI Scene Builder, visual feedback loop (`capture_viewport`), autonomous 3D assembly | All |
| [`mcp`](skills/mcp/SKILL.md) | Protocol | Embedded MCP v2.0.0 server (`2024-11-05`), 35 tools, Bearer token auth | All |

## Repository Layout

```text
ultimate-3d-studio-skills/
├── README.md
├── LICENSE
├── CHANGELOG.md
├── CONTRIBUTING.md
├── INSTALL.md
├── manifests/
│   ├── skills.json
│   ├── tools.json
│   ├── dependencies.json
│   └── platforms.json
├── skills/                 # 19 portable SKILL.md modules
├── installers/             # Universal install, update, uninstall, publish scripts
├── platforms/              # Termux, Linux, Windows, macOS installers & guides
├── tools/                  # Python MCP client, Node check, FFmpeg, Blender, validator
├── examples/               # 5 end-to-end runnable workflows
└── docs/                   # Platform, MCP, skills, and troubleshooting guides
```

## Connecting to Ultimate 3D Studio MCP Server

1. Open **Ultimate 3D Studio** on Android and open **AI Studio / MCP Server** settings.
2. Start the embedded MCP v2.0.0 server (default: `http://127.0.0.1:8765/mcp` on-device or `http://<device-ip>:8765/mcp` when LAN mode is enabled).
3. Copy your session Bearer token (`u3d_...`) and export it locally:
   ```bash
   export U3DS_MCP_URL="http://127.0.0.1:8765/mcp"
   export U3DS_MCP_TOKEN="YOUR_MCP_BEARER_TOKEN"
   ```
4. Verify connectivity and list all 35 MCP v2.0.0 tools:
   ```bash
   python3 tools/python/u3ds_mcp_client.py --list-tools
   ```

## Validation

Run the built-in validator to verify all manifests, `SKILL.md` specifications, and scripts:

```bash
python3 tools/utilities/validate-skills.py
```

## License

Released under the [MIT License](LICENSE).
