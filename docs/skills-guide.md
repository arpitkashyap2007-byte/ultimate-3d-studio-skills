# Portable Skills Authoring & Usage Guide

Each folder under `skills/<skill-id>/SKILL.md` is a self-contained instruction specification designed for both human technical artists and autonomous AI agents.

## How AI Agents Consume These Skills

1. **Discovery**: Read `manifests/skills.json` to map a user's goal (e.g., character sculpting, lighting, keyframe animation, video assembly) to one or more skill IDs.
2. **Tool Verification**: Cross-check `requiredTools` against `manifests/tools.json` and the live `tools/list` output from Ultimate 3D Studio's MCP v2.0.0 server.
3. **Instruction Loading**: Load the matching `skills/<skill-id>/SKILL.md` into the agent's context before issuing MCP tool calls.
4. **Visual Verification**: Follow the `Execution Workflow` and inspect outputs with `capture_viewport` before declaring completion.

## Standard `SKILL.md` Schema

Every skill file must define all 11 standard sections:
- `## Skill Name`
- `## Description`
- `## Version`
- `## Instructions`
- `## Capabilities`
- `## Required Tools`
- `## Dependencies`
- `## Supported Platforms`
- `## Execution Workflow`
- `## Examples`
- `## Limitations`

## Validating Custom Edits

After adding or updating a skill, run:
```bash
python3 tools/utilities/validate-skills.py
```
