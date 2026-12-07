# REAL LIFE: OPEN WORLD

An original open-world driving game project with two development tracks:
- **Browser prototype:** a Three.js game launched from the repository-root `index.html`. This is the current path for Android browser testing.
- **Earlier Godot prototype:** retained in the repository as source/reference; Godot is no longer required to try the browser build.

## Browser prototype
The browser build currently includes a compact procedural Punjab-inspired town blockout, one fictional sports car, chase camera, keyboard/touch controls, speed HUD, reset and LOW / MEDIUM / HIGH / ULTRA pixel-density presets. It is an early playable foundation, not a finished GTA VI-scale game and not yet a real mapped Punjab world.

See [WEB_GAME_SETUP.md](WEB_GAME_SETUP.md) for Cloudflare Pages deployment steps and [ROADMAP.md](ROADMAP.md) for the wider development plan.

## Previous Godot prototype
The previous Godot 4 prototype files are retained: `project.godot`, `main.tscn`, `main.gd`, and supporting scripts. You do not need Godot for the browser version.

## World and feature goals
The long-term goal is a real-geography Punjab world, starting with a small Amritsar area and expanding through streamed regional chunks. OpenStreetMap can provide mapped roads, railways, settlements, waterways and points of interest where available. See [WORLD_DESIGN.md](WORLD_DESIGN.md), [AMRITSAR_MAP_SETUP.md](AMRITSAR_MAP_SETUP.md), and [DATA_SOURCES.md](DATA_SOURCES.md).

The requested full feature checklist is tracked in [FEATURE_REQUIREMENTS.md](FEATURE_REQUIREMENTS.md). Requested features are not automatically implemented; each will be marked complete only after implementation and testing.

Police pursuits, restricted areas, arrest and jail are fictional gameplay systems. Ordinary inter-state travel must not itself trigger arrest. Any UPI-style feature will be simulated in-game only and will not collect real UPI PINs, OTPs or bank credentials or initiate real-money transfers.

## Performance and honesty
LOW is the default graphics setting for initial testing on a 4 GB RAM phone. The target is to keep a low profile for 4 GB devices while exploring higher settings on stronger phones. The long-term visual ambition is premium original 3D quality; this project is not equivalent to GTA VI. The browser prototype has not yet been performance-tested on the user's phone.

