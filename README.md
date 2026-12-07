# REAL LIFE: OPEN WORLD

A procedural 3D city-driving and supercar racing prototype made with Godot 4. It generates a compact city, circuit, vehicles, lighting and touch controls at runtime and uses no paid assets.

## Current prototype
- Compact procedural 3D city circuit and street lights.
- Five original supercars: **Vortex R9**, **Inferno GT**, **Apex Phantom**, **Thunderbolt X**, and **Nebula S**.
- Third-person chase camera, speed display, race timer, checkpoints and Android touch controls.
- Three rival cars positioned at the starting grid (rival driving AI is not implemented yet).

## New world expansion plan
The next major milestone is a real-geography Punjab open world:
1. Start at Sri Guru Ram Dass Jee International Airport, Amritsar.
2. Build a small playable Amritsar region, then expand across Punjab.
3. Add neighboring states as streamed region packs.
4. Add fictional police checkpoint / wanted / arrest / jail gameplay, with respawn at Amritsar airport.
5. Add an airport terminal and passenger flight experience.
6. Add railway stations, platforms, passenger trains and inter-city journeys.

The regional plan is in [WORLD_DESIGN.md](WORLD_DESIGN.md), and the region manifest is in [data/region_manifest.json](data/region_manifest.json).

**Important:** The full real-world Punjab map, airport interior, aircraft, train models and these travel systems are not implemented in the current playable prototype yet. The map must be imported from licensed geographic data and optimized into streamed chunks. Ordinary inter-state travel is legal in real life; police arrest is a fictional mission mechanic.

## Map source and attribution
Use OpenStreetMap for mapped roads, railways, settlements, waterways and points of interest where available. The data is licensed under ODbL and requires attribution. Read [DATA_SOURCES.md](DATA_SOURCES.md) before distributing map data or derived datasets.

## Device target
The intended target is an Android phone with **6 GB RAM and 128 GB total storage**. These are target-device specifications, not the game's install size. The user's current 4 GB RAM phone should be considered for low-graphics testing.

## Graphics and performance
Godot 4 Compatibility renderer is configured for mobile support. The current prototype is a procedural starter, not a finished photorealistic open-world game. Keep map regions small, use level-of-detail, compressed textures, limited shadows and streamed chunks. Do not load all of India at once.

## Open the project
1. Install Godot 4.x or try the experimental Godot Android Editor.
2. Download this repository as ZIP or clone it.
3. Import the folder containing `project.godot`.
4. Open `main.tscn` and press Play.
5. For Android export, install the export templates and configure the Android SDK required by your Godot version.

## Controls
- Accelerate: W / Up / GAS
- Brake and reverse: S / Down / BRAKE
- Steer: A / D or arrow keys / touch arrows
- Change car: NEXT CAR
- Handbrake: Space
