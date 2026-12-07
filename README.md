# REAL LIFE: OPEN WORLD

A procedural 3D city-driving and supercar racing prototype made with Godot 4. It generates its city, circuit, vehicles, lighting and touch controls at runtime and uses no paid assets.

## Included
- Compact 3D city circuit, road markings, skyline buildings and street lights.
- Five original fictional supercar names: **Vortex R9**, **Inferno GT**, **Apex Phantom**, **Thunderbolt X**, and **Nebula S**.
- NEXT CAR selector, third-person chase camera, speed display, race timer and checkpoint counter.
- Three rival cars positioned at the starting grid. Rival driving AI is not implemented yet.
- Android touch steering, brake and accelerator buttons, plus keyboard controls for desktop testing.

## Controls
- Accelerate: W / Up / GAS
- Brake and reverse: S / Down / BRAKE
- Steer: A / D or arrow keys / touch arrows
- Change car: NEXT CAR
- Handbrake: Space

## Open the project
1. Install Godot 4 on a computer, or try the experimental Godot Android Editor.
2. Import the folder containing project.godot.
3. Open main.tscn and press Play.
4. For Android export, use the Compatibility renderer and configure the Android export templates and SDK required by your Godot version.

## Device target
The intended target device is an Android phone with **6 GB RAM and 128 GB total storage**. Those are target-device preferences, not the game's install size. This procedural starter is small; it does not need 128 GB of game storage. Keep several GB free for editor files, APK builds and future assets.

## Graphics and performance
This starter uses Godot's Compatibility renderer for broader mobile support. It is a playable foundation, not a finished photorealistic open-world game. Cars and buildings are procedural meshes. Future milestones can add detailed original vehicle models, improved materials, traffic AI, race opponents, missions, sound, weather and graphics settings. Start with modest shadow quality and test frame rate before increasing visual effects.

## Files
- project.godot — project configuration and renderer settings.
- main.tscn — main scene.
- main.gd — procedural city, cars, driving, camera and touch UI.
