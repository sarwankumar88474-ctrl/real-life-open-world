# Browser build setup

The repository now contains a browser-playable Three.js prototype at the repository root: `index.html`.

## Run locally
Open `index.html` from a local web server (ES modules may be blocked when opening a file directly). The page loads Three.js from jsDelivr, so an internet connection is required.

## Deploy with Cloudflare Pages
1. Open Cloudflare Dashboard → Workers & Pages → Create application → Pages → Connect to Git.
2. Connect the GitHub account that owns `sarwankumar88474-ctrl/real-life-open-world` and select this repository.
3. Set the production branch to `main`.
4. Leave the build command blank (the project is plain static HTML).
5. Set the build output directory to `.` (repository root), then deploy.
6. Open the generated `*.pages.dev` address on your Android phone.

Cloudflare must be explicitly authorized to access this GitHub repository. Once connected, pushes to the production branch trigger deployments automatically.

## Current browser prototype
- Procedural, fictional Punjab-inspired town blockout (not imported real Punjab map data).
- One original sports car, chase camera, keyboard and touch driving controls.
- LOW / MEDIUM / HIGH / ULTRA pixel-density presets.
- Reset control and speed display.

## Not implemented yet
Real OpenStreetMap Punjab data, streamed map regions, detailed buildings, pedestrians, traffic AI, police, missions, airport/rail gameplay, interiors, multiplayer, save system, weather, seasons and production-grade vehicle physics are future milestones. This is an early prototype and has not yet been tested across Android browsers or devices.

The existing Godot source files remain in the repository as the previous prototype; the root `index.html` is the browser entry point.
