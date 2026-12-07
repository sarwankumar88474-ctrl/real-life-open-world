# REAL LIFE: OPEN WORLD

A Godot 4 mobile-oriented 3D driving prototype. The current demo builds a compact procedural city, five original supercars, touch HUD and a lightweight fictional airport landmark at runtime.

## Current prototype
- Procedural 3D city circuit, simple buildings, street lights and road markings.
- Five original cars: **Vortex R9**, **Inferno GT**, **Apex Phantom**, **Thunderbolt X**, and **Nebula S**.
- Third-person chase camera, speed display, race timer, checkpoints and touch controls.
- Three static rival cars at the starting grid.
- A low-poly Amritsar airport-inspired landmark placeholder with terminal block, control tower, apron markings and static aircraft. It is not a detailed real airport reconstruction or a working flight simulator.

## Player-selected requirements
The full requested checklist is tracked in [FEATURE_REQUIREMENTS.md](FEATURE_REQUIREMENTS.md). The delivery sequence is in [ROADMAP.md](ROADMAP.md). Requested features are not automatically implemented; each will be marked complete only after implementation and testing.

Additional requests include a simulated in-game UPI-style payment system, ATMs and multi-language support. The game will not collect real UPI PINs, OTPs or bank credentials, or initiate real-money transfers.

## World and map data
The long-term goal is a real-geography Punjab world, starting with a small Amritsar area and expanding through streamed regional chunks. OpenStreetMap can provide mapped roads, railways, settlements, waterways and points of interest where available. See [WORLD_DESIGN.md](WORLD_DESIGN.md), [AMRITSAR_MAP_SETUP.md](AMRITSAR_MAP_SETUP.md), and [DATA_SOURCES.md](DATA_SOURCES.md).

Police pursuits, restricted areas, arrest and jail are fictional gameplay systems. Ordinary inter-state travel must not itself trigger arrest.

## Graphics ambition and Android testing
The long-term visual goal is a premium original open-world experience with detailed vehicles, environments and cinematic effects. This is a development ambition, not a claim of equivalence to GTA VI. The current prototype is much simpler. The graphics button starts on LOW for testing on the user's 4 GB RAM phone and cycles LOW, MEDIUM, HIGH and ULTRA. See [GRAPHICS_PERFORMANCE.md](GRAPHICS_PERFORMANCE.md) for the actual settings and limitations.

## Device target and performance
Target Android devices with **6 GB RAM and 128 GB total phone storage**. These are device specifications, not the game's install size. Keep a low-graphics profile for testing on 4 GB RAM devices. Use Godot 4 Compatibility renderer, regional map streaming, LOD, compressed textures and bounded NPC counts.

## Open the project
1. Download this repository as ZIP or clone it.
2. Import the folder containing `project.godot` into Godot 4.x.
3. Open `main.tscn` and press Play.
4. For Android export, install matching export templates and configure the Android SDK required by your Godot version.

## Controls
- Accelerate: W / Up / GAS
- Brake/reverse: S / Down / BRAKE
- Steer: A / D or arrow keys / touch arrows
- Change car: NEXT CAR
- Handbrake: Space
