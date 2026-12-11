# Character Creation Skill

## Skill Name
`character-creation` — Humanoid & Creature Modeling, Micro-Details & Fur

## Description
Build expressive 3D characters, stylized avatars, and realistic animals in Ultimate 3D Studio using the in-app Humanoid Character Generator, organic mesh deformation, fine-scale micro-details (scale down to `0.005`), volumetric fur shell shaders, and hierarchical limb parenting.

## Version
`2.0.0`

## Instructions
1. Always design characters around a clean root hierarchy (`CharacterRoot` empty) with logical parent-child relationships (`Torso` -> `Head` -> `Eyes`/`Ears`/`Snout`, `Torso` -> `UpperArm` -> `LowerArm`, `Torso` -> `UpperLeg` -> `LowerLeg`, `Torso` -> `Tail`) using `set_parent` so joints rotate cleanly.
2. Avoid rigid primitive silhouettes: apply `deform_mesh` (`taper`, `bend`, `bulge`) and `subdivide_mesh` + `smooth_shade` to torsos, heads, snouts, ears, and limbs.
3. Use `transform_object` with small scales (`0.005`–`0.05`) for realistic eye pupils, specular eye glints, nostrils, claws, teeth, and whiskers.
4. For furry creatures or hair volumes, apply `sculpt_displace` (`mode: "fur_bump"`, optional `combDirection`) and enable `fur_shell_material` with contrasting root (`baseColorHex`) and tip (`furTipColor`) colors.
5. Inspect proportions after every major anatomical milestone using `capture_viewport` from `front`, `side`, and `three_quarter` angles to catch eye misalignment, detached limbs, or awkward scaling immediately.

## Capabilities
- **In-App Character Generator**: Parametric humanoid body generator with proportion sliders, facial expression presets, and quick rig integration.
- **Organic Assembly via MCP v2.0.0**: Subdivided smooth primitives, parametric tapering/bending/bulging, surface bump displacement, and fine detail placement (`scale >= 0.005`).
- **Fur & Skin Shading**: `fur_shell_material` (volumetric multi-layer fur shells), `proceduralShader: "subsurface"` for soft skin/ear scatter, and `proceduralTexture: "skin_pores"` / `"fur_grain"` / `"scales"`.
- **Ready for Rigging & Animation**: Compatible with `create_armature` (`humanoid` / `quadruped`), `bind_mesh_to_armature`, and `pose_bone`.

## Required Tools
- `create_primitive`
- `transform_object`
- `set_parent`
- `deform_mesh`
- `subdivide_mesh`
- `smooth_shade`
- `sculpt_displace`
- `join_objects`
- `fur_shell_material`
- `set_material_properties`
- `capture_viewport`

## Dependencies
- `python3` (>= 3.8)

## Supported Platforms
- Android (Termux)
- Linux
- Windows
- macOS

## Execution Workflow
1. Create a `CharacterRoot` (`empty`) at `[0, 0, 0]`.
2. Build torso, hips, and head with subdivided spheres/cylinders shaped via `deform_mesh` (`taper`, `bulge`, `bend`).
3. Parent head and limbs under torso via `set_parent` (`keepWorldTransform: true`).
4. Add facial details (sclera, iris, pupil, corneal glint spheres with `roughness: 0.04`, nose, mouth, ears) parented under the head.
5. Apply skin, fabric, eye, or `fur_shell_material` PBR settings and switch viewport to `MATERIAL_PREVIEW` or `RENDERED`.
6. Run `capture_viewport` (`front`, `side`, `three_quarter`) to verify symmetry and contact with the ground plane, then fix any offsets before rigging or animation.

## Examples
See `examples/create-character/character_rig.py` for an end-to-end scripted character assembly and humanoid rig workflow.

## Limitations
- Volumetric `fur_shell_material` renders extra shell passes; keep `furDensity` balanced when animating multiple furry characters simultaneously on mobile GPUs.
- Facial blendshape / expression sliders live in Ultimate 3D Studio's Character & Rigging panel; MCP expressions can be achieved by animating parented eyelids, brows, jaw, and ear sub-objects.
