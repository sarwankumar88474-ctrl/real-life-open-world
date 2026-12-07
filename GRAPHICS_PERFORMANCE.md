# Graphics and performance targets

## Visual direction
The long-term launch ambition is a premium, highly detailed original open-world game with realistic lighting, convincing materials, vehicle interiors, environmental effects, dense but believable locations and cinematic presentation. This is an aspiration, not a claim that the current prototype matches GTA VI or any other commercial game. All models, branding, missions, maps and story content must be original or properly licensed.

## Current Android test profile
- Default preset: **LOW**.
- Intended test device: user's current Android phone with 4 GB RAM.
- Keep the active scene compact and avoid loading a full state map or large crowds.
- Reduced 3D render scale, disabled real-time directional shadows.
- Use simple materials, low polygon counts, short view distance and limited NPC/traffic counts.

## Planned launch target
- Target device class: Android phone with 6 GB RAM and 128 GB total storage.
- Provide LOW, MEDIUM, HIGH and ULTRA presets.
- 128 GB is the target phone's total storage capacity, not the planned game download size.
- HIGH/ULTRA settings must be enabled only after profiling on representative hardware.
- Do not promise a frame rate until measured on target devices.

## Presets
| Preset | Render scale | Directional shadows | Intended use |
|---|---:|---|---|
| LOW | 0.65 | Off | Current 4 GB RAM test device |
| MEDIUM | 0.80 | Off | Mid-range Android |
| HIGH | 1.00 | On | Stronger supported devices |
| ULTRA | 1.00 | On | Future high-end target; advanced effects require later implementation |

## Optimization requirements
- Stream world regions and unload distant chunks.
- Use LODs and occlusion; pool repeated traffic and pedestrian objects.
- Compress textures and limit simultaneous high-resolution assets.
- Keep shadow distance and shadow-casting lights limited.
- Scale NPCs, traffic density, weather effects and draw distance by preset.
- Profile memory, frame time, loading time, thermal behavior and battery use.
- Test on the actual 4 GB phone first; do not assume editor performance equals exported APK performance.

## Current implementation status
The current prototype now has a runtime graphics preset button and starts on LOW. The first implementation adjusts 3D render scale and directional shadow enablement. It does not yet implement advanced reflections, high-end post-processing, full LOD streaming, adaptive NPC density or a photorealistic world. Verify all presets in the Godot Android Editor and exported Android build before treating them as device-tested.
