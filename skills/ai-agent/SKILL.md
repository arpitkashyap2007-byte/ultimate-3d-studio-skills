# AI Agent Orchestration Skill

## Skill Name
`ai-agent` — Autonomous 3D Scene Builder & Visual Feedback Loop

## Description
Enable AI agents (local CLI agents, Termux assistants, IDE copilots, or Ultimate 3D Studio's built-in AI Scene Builder) to construct realistic, properly proportioned, shaded, lit, and animated 3D scenes autonomously using a disciplined **Build -> Capture -> Inspect -> Refine** visual feedback loop over MCP v2.0.0.

## Version
`2.0.0`

## Instructions
1. **Never build blind**: After blocking out major geometry, always call `frame_camera` and `capture_viewport` (`three_quarter`, `front`, and `side`) to visually verify silhouettes, ground contact, symmetry, and proportions before adding micro-details or materials.
2. **Plan the hierarchy first**: Start with a named `empty` root (`ModelRoot`) and parent sub-assemblies cleanly via `set_parent` so you can reposition, scale, or animate the whole asset as one unit.
3. **Avoid flat primitive toy looks**:
   - Subdivide (`subdivide_mesh`) and shape (`deform_mesh` / `taper_bend_twist`) key anatomical or architectural forms.
   - Add organic micro-relief (`sculpt_displace`) and enable `smooth_shade` on curved surfaces.
   - Use fine scale precision (down to `0.005`) for eyes, pupils, specular eye glints, buttons, seams, claws, and whiskers.
   - Apply full PBR materials (`set_material_properties`, procedural textures, or `fur_shell_material`) instead of single flat colors.
4. **Light for readability**: Switch to `set_shading_mode("RENDERED")`, set an HDRI (`set_environment_hdri`), and create balanced Key + Fill + Rim lights (`create_light`).
5. **Iterate based on visual evidence**: Compare each `capture_viewport` frame against the user's goal, fix misalignments or floating geometry, animate if requested (`set_timeline_range`, `insert_keyframe`, `play_animation`), and finish with `save_project`.

## Capabilities
- **Full 35-Tool Autonomous Control**: Scene inspection, primitive & deformed mesh creation, `.glb`/`.gltf`/`.obj` import/export, sculpting, PBR & fur materials, studio lighting, HDRI environments, camera framing, offscreen visual feedback, Timeline animation, and armature rigging.
- **Visual Self-Correction**: `capture_viewport` returns standard MCP `image` content blocks (base64 PNG/JPEG) directly readable by multimodal AI agents.
- **In-App AI Studio Workspace**: Integrates seamlessly with Ultimate 3D Studio's built-in AI Scene Builder and sandboxed automation scripts.

## Required Tools
- `get_scene_info`
- `create_primitive`
- `transform_object`
- `set_parent`
- `deform_mesh`
- `subdivide_mesh`
- `sculpt_displace`
- `set_material_properties`
- `fur_shell_material`
- `create_light`
- `set_environment_hdri`
- `frame_camera`
- `capture_viewport`
- `insert_keyframe`
- `save_project`

## Dependencies
- `python3` (>= 3.8)
- `nodejs` (>= 18.0, optional for JS/TS MCP agents)

## Supported Platforms
- Android (Termux)
- Linux
- Windows
- macOS

## Execution Workflow
1. **Discover**: Call `get_scene_info` to understand existing objects, lights, and Timeline state.
2. **Block Out**: Create named root + macro parts with `create_primitive`, `deform_mesh`, and `set_parent`.
3. **Inspect #1**: Run `frame_camera` + `capture_viewport` (`front`, `side`, `three_quarter`); fix proportion or alignment errors.
4. **Detail & Shade**: Subdivide, `sculpt_displace`, add fine details (`scale >= 0.005`), and apply PBR/fur materials.
5. **Light & Animate**: Set HDRI + 3-point lights (`RENDERED` mode) and keyframe Timeline motion if requested.
6. **Inspect #2 & Save**: Run final `capture_viewport` check and call `save_project`.

## Examples
See `examples/create-3d-scene/build_scene.py` for a complete autonomous scene creation + lighting + visual capture pipeline.

## Limitations
- Multimodal visual self-correction requires an agent/client that can decode or inspect the base64 PNG/JPEG returned by `capture_viewport` (or save it to disk via `u3ds_mcp_client.py --save-image`).
- All destructive edits (such as `delete_object` or `join_objects`) should be verified against `get_scene_info` first so user objects are not unintentionally removed.
