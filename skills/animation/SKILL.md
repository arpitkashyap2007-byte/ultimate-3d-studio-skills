# Animation Skill

## Skill Name
`animation` — Timeline, Keyframes, Dope Sheet & Motion Curves

## Description
Create smooth 3D keyframe animations directly on Ultimate 3D Studio's interactive Timeline (up to 60 FPS), supporting hierarchical parent-child motion, `LINEAR`/`BEZIER`/`STEP` interpolation, Dope Sheet & F-Curve editing, constraints, and real-time viewport playback.

## Version
`2.0.0`

## Instructions
1. Query the current Timeline state (`currentFrame`, `frameStart`, `frameEnd`, `fps`) with `get_scene_info` first.
2. Establish the playback range and frame rate with `set_timeline_range` (e.g. `startFrame: 1`, `endFrame: 120`, `fps: 24` or `30`).
3. Ensure animated limbs, wheels, doors, or cameras are parented around proper pivot points using `set_parent` before keyframing rotations.
4. For each key pose: call `set_current_frame`, update the object's transform with `transform_object`, and record it with `insert_keyframe` (`properties: ["position", "rotation", "scale"]`, `interpolation: "BEZIER"` for organic easing or `"LINEAR"` for mechanical loops).
5. Scrub key frames (`set_current_frame`) and inspect them visually with `capture_viewport`, then start real-time preview with `play_animation`.

## Capabilities
- **Timeline Controls (MCP + UI)**: Configure `startFrame`, `endFrame`, `fps` (`1`–`60`), scrub frames, and toggle looping playback (`play_animation`).
- **Keyframe Channels**: Independent `position`, `rotation`, and `scale` tracks with `LINEAR`, `BEZIER`, and `STEP` interpolation, plus targeted `delete_keyframe`.
- **In-App Animation Suite**: Dope Sheet summary view, F-Curve Graph Editor, object constraints (Track To, Follow Path, Copy Transforms), and skeletal pose animation.
- **Hierarchical Evaluation**: Scrubbing any frame immediately evaluates parent-child transform chains across the entire scene.

## Required Tools
- `get_scene_info`
- `set_parent`
- `set_timeline_range`
- `set_current_frame`
- `transform_object`
- `insert_keyframe`
- `delete_keyframe`
- `play_animation`
- `capture_viewport`

## Dependencies
- `python3` (>= 3.8)

## Supported Platforms
- Android (Termux)
- Linux
- Windows
- macOS

## Execution Workflow
1. Call `set_timeline_range` (`startFrame: 1`, `endFrame: 90`, `fps: 30`).
2. Call `set_current_frame` (`frame: 1`), set start pose via `transform_object`, and call `insert_keyframe` (`interpolation: "BEZIER"`).
3. Repeat for mid-poses (e.g., frame `45`) and return-to-start loop pose (frame `90`).
4. Call `set_current_frame` on frames `1`, `30`, `60` and run `capture_viewport` to verify smooth arcs with zero clipping.
5. Call `play_animation` (`playing: true`, `loop: true`) to preview live in Ultimate 3D Studio's viewport.

## Examples
See `examples/animate-scene/animate_turntable.py` for a runnable 360-degree turntable + gentle hover animation script.

## Limitations
- Playback FPS is clamped between `1` and `60`.
- Complex F-Curve handle tangent fine-tuning is edited interactively in Ultimate 3D Studio's Graph Editor panel; MCP selects per-keyframe interpolation mode (`LINEAR`, `BEZIER`, `STEP`).
