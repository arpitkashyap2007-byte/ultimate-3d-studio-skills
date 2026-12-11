# Rigging Skill

## Skill Name
`rigging` — Skeletal Armatures, Bone Hierarchies, IK/FK & LBS Skinning

## Description
Build articulated 3D skeletons, author custom bone chains, automatically bind meshes with inverse-distance skin weights, and pose characters or creatures with real-time Linear Blend Skinning (LBS) and 2-bone IK/FK in Ultimate 3D Studio.

## Version
`2.0.0`

## Instructions
1. Position your character or creature mesh in a clean neutral rest pose (T-pose or A-pose for humanoids; standing neutral stance for quadrupeds) centered at `X = 0` before creating the armature.
2. Start from a built-in rig preset using `create_armature` (`preset: "humanoid"`, `"quadruped"`, or `"empty"` for custom mechanical/creature rigs).
3. Extend custom rigs (tails, wings, ears, tentacles, robotic arms) with `add_bone` specifying exact `head` `[x,y,z]`, `tail` `[x,y,z]`, and `parent` bone name/id.
4. Bind the character mesh to the skeleton using `bind_mesh_to_armature` (automatically computes smooth inverse-distance skinning weights).
5. Test deformations immediately by posing joints with `pose_bone` (`bone`, `rotation: [rx, ry, rz]` in degrees) and visually verifying bend cleanliness via `capture_viewport`.
6. For rigid sub-accessories (helmets, eyes, weapons, armor plates), attach them via `set_parent` rather than soft skinning so they stay rigid without stretching.

## Capabilities
- **Armature Presets (MCP + In-App)**: `empty`, `humanoid`, and `quadruped` skeletal presets.
- **Custom Bone Authoring**: Add arbitrary parented bone chains (`add_bone`) with 3D head/tail coordinates.
- **Automatic Skinning & Live Deformation**: `bind_mesh_to_armature` + real-time Linear Blend Skinning (`pose_bone`) directly updating the OpenGL ES viewport mesh.
- **In-App Rigging Workspace**: 2-bone IK/FK solvers, joint limits, weight visualization, and facial expression controls.

## Required Tools
- `create_armature`
- `add_bone`
- `bind_mesh_to_armature`
- `pose_bone`
- `set_parent`
- `capture_viewport`

## Dependencies
- `python3` (>= 3.8)

## Supported Platforms
- Android (Termux)
- Linux
- Windows
- macOS

## Execution Workflow
1. Prepare and verify the neutral-pose mesh (subdivided enough at elbows/knees/spine to bend cleanly).
2. Call `create_armature` (`name: "HeroRig"`, `preset: "humanoid"`, `position: [0, 0, 0]`).
3. Add any extra specialty bones via `add_bone` (e.g., `Tail_01`, `Tail_02`, `Ear_L`, `Ear_R`).
4. Call `bind_mesh_to_armature` (`mesh: "HeroMesh"`, `armature: "HeroRig"`).
5. Test key joint rotations (`pose_bone`) and inspect from `front` and `side` views using `capture_viewport`.

## Examples
```bash
# Create a quadruped armature, add a tail bone, bind mesh, and test a pose
python3 tools/python/u3ds_mcp_client.py --call create_armature \
  --args '{"name":"FoxRig","preset":"quadruped","position":[0,0,0]}'

python3 tools/python/u3ds_mcp_client.py --call add_bone \
  --args '{"name":"TailTip","parent":"spine","head":[0,0.6,-0.55],"tail":[0,0.72,-1.05]}'

python3 tools/python/u3ds_mcp_client.py --call bind_mesh_to_armature \
  --args '{"mesh":"FoxBody","armature":"FoxRig"}'

python3 tools/python/u3ds_mcp_client.py --call pose_bone \
  --args '{"bone":"TailTip","rotation":[18,22,0]}'
```

## Limitations
- Automatic inverse-distance skinning works best when limbs are cleanly separated in the rest pose (avoid arms pressed tightly against the torso).
- Fine manual vertex weight painting and 2-bone IK pole-target tweaking are performed inside Ultimate 3D Studio's Rigging Workspace UI.
