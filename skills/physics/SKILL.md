# Physics & Simulation Skill

## Skill Name
`physics` — Rigid Body, Cloth, Hair/Fur & Particle Simulation

## Description
Simulate physical motion and secondary dynamics in Ultimate 3D Studio using the native Physics, Cloth, Hair/Fur, and Particle Engine integrated with the interactive Timeline and volumetric fur shell rendering.

## Version
`2.0.0`

## Instructions
1. Ensure clean real-world object scales (`1 unit = 1 meter`) and non-intersecting initial resting positions before enabling physics simulations so collisions stay stable.
2. In Ultimate 3D Studio's **Scene / Physics Properties**, assign the appropriate simulation type:
   - **Rigid Body**: Active (falling/colliding props) vs Passive (ground plane, walls, table). Configure mass, friction, and bounciness/restitution.
   - **Cloth**: Subdivide cloth planes (`subdivide_mesh` levels `2`–`3`) for smooth folds, pin top vertices if hanging, and add collider objects.
   - **Hair / Fur**: Pair in-app strand grooming/physics with `fur_shell_material` for lush rendered fur volume.
   - **Particles**: Configure emitter rate, velocity, gravity, lifetime, and size variation for sparks, rain, snow, dust, or embers.
3. Set the simulation playback window with `set_timeline_range` and step or preview live with `play_animation`, inspecting mid-simulation frames via `capture_viewport`.

## Capabilities
- **Rigid Body Dynamics (In-App)**: Gravity, active/passive colliders, friction, restitution, and velocity damping.
- **Cloth Simulation (In-App)**: Vertex-grid cloth solver with pinning, stiffness, damping, and collision response.
- **Hair, Fur & Particles (In-App + MCP)**: Strand simulation, emitter systems, and MCP-configurable `fur_shell_material` (`furLength`, `furDensity`, `furTipColor`).
- **Timeline Integration**: Synchronize physics simulation frames directly with `set_timeline_range` and `play_animation`.

## Required Tools
- `get_scene_info`
- `create_primitive`
- `fur_shell_material`
- `set_timeline_range`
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
1. Prepare collider geometry (e.g., ground `plane` at `y = 0`) and subdivided active/cloth meshes (`create_primitive`, `subdivide_mesh`).
2. Configure Rigid Body, Cloth, Hair, or Particle parameters inside Ultimate 3D Studio's Physics panel.
3. Set Timeline range (`set_timeline_range`: e.g. frames `1`–`150`, `30` FPS).
4. Start live simulation playback (`play_animation`, `playing: true`).
5. Inspect motion frames with `capture_viewport` and adjust mass/damping/stiffness until motion feels weighty and stable.

## Examples
```bash
# Prepare a subdivided cloth sheet above a collider sphere for in-app cloth sim
python3 tools/python/u3ds_mcp_client.py --call create_primitive \
  --args '{"primitive":"sphere","name":"ColliderBall","position":[0,0.6,0],"scale":[0.6,0.6,0.6],"smoothShading":true}'

python3 tools/python/u3ds_mcp_client.py --call create_primitive \
  --args '{"primitive":"plane","name":"ClothSheet","position":[0,1.6,0],"scale":[2.0,1.0,2.0]}'

python3 tools/python/u3ds_mcp_client.py --call subdivide_mesh \
  --args '{"target":"ClothSheet","levels":3,"smooth":false}'
```

## Limitations
- Physics solver toggles (Rigid Body mass/friction, Cloth stiffness/pinning, Particle emitter rates) are configured inside Ultimate 3D Studio's Physics & Simulation UI; MCP prepares the geometry, fur shells, and Timeline playback.
- Keep cloth subdivision at level `2`–`3` on mobile hardware to preserve interactive simulation frame rates.
