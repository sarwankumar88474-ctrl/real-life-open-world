# REAL LIFE: OPEN WORLD

A Godot 4 mobile-oriented 3D driving prototype. The current demo builds its city, five original supercars, touch HUD, and a lightweight fictional airport landmark procedurally at runtime.

## Current prototype features
- Compact procedural 3D city circuit, buildings, street lights and road markings.
- Five original supercars: **Vortex R9**, **Inferno GT**, **Apex Phantom**, **Thunderbolt X**, and **Nebula S**.
- Third-person chase camera, speed display, race timer, checkpoints and Android touch controls.
- Three rival cars at the starting grid (rival driving AI is not implemented yet).
- **Amritsar airport environment placeholder:** terminal block, control tower, runway/apron markings and a static original low-poly passenger aircraft. This is a game prototype, not an accurate airport reconstruction or a functioning flight simulator.

## World expansion plan
The long-term target is a real-geography Punjab open world, beginning around Amritsar:
1. Import a small OpenStreetMap road extract around Amritsar and verify the scale.
2. Build an explorable Amritsar region and expand Punjab in streamed chunks.
3. Add villages, highways, bridges, railway corridors and stations where mapped data is available.
4. Add fictional wanted-level, restricted-zone, police pursuit and jail missions; respawn at the Amritsar hub.
5. Expand airport gameplay with terminal interactions, boarding and simplified flight transitions.
6. Add passenger trains and inter-city journeys.

See [WORLD_DESIGN.md](WORLD_DESIGN.md), [AMRITSAR_MAP_SETUP.md](AMRITSAR_MAP_SETUP.md), and [data/region_manifest.json](data/region_manifest.json).

**Not implemented yet:** full Punjab coverage, detailed real-world buildings, walkable character, traffic AI, police AI, jail mission, interactive terminal, working aircraft flight, railway gameplay, save system and Android APK export. These are future milestones, not current features. The real airport interior and precise geography need appropriate source data and assets.

## Map source and attribution
Use OpenStreetMap for mapped roads, railways, settlements, waterways and points of interest where available. OSM data is licensed under ODbL and requires attribution. Read [DATA_SOURCES.md](DATA_SOURCES.md) before distributing map data or derived datasets.

## Device target
The intended target is an Android phone with **6 GB RAM and 128 GB total storage**. These are target-device specifications, not the game's install size. Test with low graphics on a 4 GB RAM phone and stream only nearby map chunks.

## Performance approach
- Godot 4 Compatibility renderer.
- Small regional map packages rather than a whole-state/world import.
- Low-cost procedural geometry, LOD, limited shadows and compressed textures.
- Keep high graphics as an optional setting after testing on target hardware.

## Open the project
1. Download this repository as ZIP or clone it.
2. In Godot, import the folder containing `project.godot`.
3. Open `main.tscn` and press Play.
4. For Android export, install matching Godot export templates and configure the Android SDK required by your Godot version.

## Controls
- Accelerate: W / Up / GAS
- Brake and reverse: S / Down / BRAKE
- Steer: A / D or arrow keys / touch arrows
- Change car: NEXT CAR
- Handbrake: Space
