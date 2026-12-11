#!/usr/bin/env python3
"""
Repository integrity validator for ultimate-3d-studio-skills.

Checks:
  1. JSON manifest validity (skills.json, tools.json, dependencies.json, platforms.json)
  2. All 19 SKILL.md files exist, are non-empty, and contain all 11 required sections
  3. Cross-references between skills.json, tools.json, dependencies.json, and platforms.json
  4. No empty files anywhere in the repository
  5. Secret safety check (ensures zero leaked tokens, API keys, or private keys)
"""

from __future__ import annotations

import argparse
import json
import re
import sys
from pathlib import Path
from typing import Any, Dict, List, Set

REQUIRED_SKILL_SECTIONS = [
    "## Skill Name",
    "## Description",
    "## Version",
    "## Instructions",
    "## Capabilities",
    "## Required Tools",
    "## Dependencies",
    "## Supported Platforms",
    "## Execution Workflow",
    "## Examples",
    "## Limitations",
]

SECRET_PATTERNS = [
    ("Google API Key", re.compile(r"AIza[0-9A-Za-z\-_]{35}")),
    ("GitHub Classic PAT", re.compile(r"ghp_[0-9A-Za-z]{30,}")),
    ("GitHub Fine-Grained PAT", re.compile(r"github_pat_[0-9A-Za-z_]{30,}")),
    ("Live U3DS Bearer Token", re.compile(r"u3d_[0-9a-fA-F]{24,}")),
    ("Private Key Block", re.compile(r"-----BEGIN (?:RSA |EC |OPENSSH )?PRIVATE KEY-----")),
]


def load_json(path: Path, errors: List[str]) -> Dict[str, Any]:
    if not path.is_file():
        errors.append(f"Missing manifest: {path}")
        return {}
    try:
        return json.loads(path.read_text(encoding="utf-8"))
    except Exception as exc:
        errors.append(f"Invalid JSON in {path}: {exc}")
        return {}


def main() -> int:
    parser = argparse.ArgumentParser(description="Validate ultimate-3d-studio-skills repository.")
    parser.add_argument("--quiet", action="store_true", help="Suppress verbose pass logs")
    args = parser.parse_args()

    repo_root = Path(__file__).resolve().parents[2]
    errors: List[str] = []

    manifests_dir = repo_root / "manifests"
    skills_manifest = load_json(manifests_dir / "skills.json", errors)
    tools_manifest = load_json(manifests_dir / "tools.json", errors)
    deps_manifest = load_json(manifests_dir / "dependencies.json", errors)
    platforms_manifest = load_json(manifests_dir / "platforms.json", errors)

    # Known tools and dependencies
    known_tools: Set[str] = set()
    for tool in tools_manifest.get("mcpTools", []):
        known_tools.add(tool["name"])
    for ctool in tools_manifest.get("companionTools", []):
        known_tools.add(ctool["name"])
        tool_file = repo_root / ctool["path"]
        if not tool_file.is_file() or tool_file.stat().st_size == 0:
            errors.append(f"Missing or empty companion tool file: {ctool['path']}")

    known_deps: Set[str] = set(deps_manifest.get("packages", {}).keys())
    known_platforms: Set[str] = set()
    for plat in platforms_manifest.get("platforms", []):
        known_platforms.add(plat["id"])
        for key in ("installer", "guide"):
            rel = plat.get(key, "")
            target = repo_root / rel
            if not target.is_file() or target.stat().st_size == 0:
                errors.append(f"Missing or empty platform file ({plat['id']}.{key}): {rel}")

    # Validate every skill in manifest and on disk
    manifest_skills = skills_manifest.get("skills", [])
    if len(manifest_skills) != 19:
        errors.append(f"Expected 19 skills in manifests/skills.json, found {len(manifest_skills)}")

    manifest_skill_ids: Set[str] = set()
    for entry in manifest_skills:
        skill_id = entry["id"]
        manifest_skill_ids.add(skill_id)
        skill_path = repo_root / entry["path"]
        if not skill_path.is_file():
            errors.append(f"Missing skill file: {entry['path']}")
            continue

        content = skill_path.read_text(encoding="utf-8")
        if not content.strip():
            errors.append(f"Empty skill file: {entry['path']}")
            continue

        for heading in REQUIRED_SKILL_SECTIONS:
            if heading not in content:
                errors.append(f"Skill '{skill_id}' missing required section '{heading}'")

        for tool_name in entry.get("requiredTools", []):
            if tool_name not in known_tools:
                errors.append(f"Skill '{skill_id}' references unknown tool '{tool_name}'")

        for dep_name in entry.get("dependencies", []):
            if dep_name not in known_deps:
                errors.append(f"Skill '{skill_id}' references unknown dependency '{dep_name}'")

        for plat_id in entry.get("platforms", []):
            if plat_id not in known_platforms:
                errors.append(f"Skill '{skill_id}' references unknown platform '{plat_id}'")

    # Ensure every directory under skills/ is registered in skills.json
    skills_dir = repo_root / "skills"
    if skills_dir.is_dir():
        for child in sorted(skills_dir.iterdir()):
            if child.is_dir() and child.name not in manifest_skill_ids:
                errors.append(f"Unregistered skill directory on disk: skills/{child.name}")

    # Check all files for emptiness and accidental secrets
    file_count = 0
    for path in sorted(repo_root.rglob("*")):
        if ".git" in path.parts or "__pycache__" in path.parts:
            continue
        if path.is_file():
            file_count += 1
            if path.stat().st_size == 0:
                errors.append(f"Empty file detected: {path.relative_to(repo_root)}")
                continue
            try:
                text = path.read_text(encoding="utf-8")
            except UnicodeDecodeError:
                continue
            for label, pattern in SECRET_PATTERNS:
                if pattern.search(text):
                    errors.append(f"Potential secret ({label}) found in {path.relative_to(repo_root)}")

    if errors:
        print(f"VALIDATION FAILED ({len(errors)} error(s)):", file=sys.stderr)
        for err in errors:
            print(f"  - {err}", file=sys.stderr)
        return 1

    if not args.quiet:
        print(
            f"VALIDATION PASSED: {len(manifest_skills)} skills, "
            f"{len(tools_manifest.get('mcpTools', []))} MCP tools, "
            f"{len(known_platforms)} platforms, {file_count} files verified with 0 secrets."
        )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
