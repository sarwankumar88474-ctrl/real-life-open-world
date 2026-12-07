# Development roadmap

This roadmap sequences the requested features into deliverable milestones. It does not imply that future milestones already exist.

## Milestone 0 — Stable mobile foundation
- Keep the current procedural city, five named prototype cars, touch controls and airport landmark.
- Import and run the project in the user's Godot 4.7.2 Android Editor.
- Fix parse/runtime errors and verify scene loading.
- Add a settings scaffold for graphics quality and input selection.

## Milestone 1 — Amritsar playable slice
- Acquire a small OpenStreetMap extract around Amritsar and validate its projection/scale.
- Render mapped roads and selected waterways/land-use features.
- Add a controllable third-person character and vehicle enter/exit.
- Create a compact drivable route from an airport-inspired hub toward a city area.
- Add basic save data and one simple mission.

## Milestone 2 — Driving and life systems
- Improve vehicle physics, camera modes, dashboard, fuel and damage.
- Add traffic and pedestrian AI in limited numbers.
- Add garage/dealership, vehicle customization and player money.
- Add basic shops, home ownership, clothing, food and sleep loops.

## Milestone 3 — Punjab region streaming
- Split the state into regional chunks with bounded memory budgets.
- Add mapped roads, villages, fields, rivers, canals and bridges where source data supports them.
- Add weather and day/night cycle.
- Expand from Amritsar to further Punjab regions after profiling.

## Milestone 4 — Public services and missions
- Add wanted levels, police AI, pursuits, roadblocks, fictional restricted-zone missions, jail and escape.
- Respawn at the Amritsar hub and preserve progress.
- Add ambulance/fire-service traffic and mission roles.

## Milestone 5 — Transport network
- Expand airport terminal interactions, check-in, boarding and simplified flight simulation.
- Add railway stations, train boarding and inter-city rail travel.
- Add buses and bus routes.
- Use original or licensed transport assets and clearly label simulated timetables.

## Milestone 6 — Economy and localization
- Add in-game bank, ATM and simulated UPI-style payments.
- Never collect real UPI PINs, OTPs, bank passwords or card credentials.
- Add localization architecture and translated interface strings; start with English and Punjabi.
- Add shops/restaurants, jobs, businesses, pets and original radio/music.

## Milestone 7 — Optimization and multiplayer
- Profile on target Android hardware; tune LOD, chunk streaming, texture memory, shadows and crowd counts.
- Add controller support and quality presets.
- Consider online multiplayer only after stable offline gameplay, authoritative server design, moderation and security planning.

## Performance principles
- Target 6 GB RAM / 128 GB total storage, with low settings for 4 GB RAM testing.
- Storage capacity is the phone's total capacity, not a requirement that the game occupy 128 GB.
- Build and profile in small increments; no promise of photorealism or full-state coverage until assets, data and performance are verified.
