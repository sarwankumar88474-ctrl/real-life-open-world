# Punjab and India world design

## World structure
The game world is divided into streamed geographic regions, not one giant loaded scene. Each region has a manifest, map-data version, spawn points, road graph, rail graph, points of interest and asset budget.

### Phase 1 — Amritsar hub
- Start/spawn hub: Sri Guru Ram Dass Jee International Airport, Amritsar.
- Build a compact, playable Amritsar-area map first.
- Add a drivable connection toward the city and surrounding Punjab countryside.
- Airport gameplay loop: enter terminal, check-in, security, departure board, gate, boarding, flight transition and arrival.

### Phase 2 — Punjab
Prioritize Amritsar, Tarn Taran, Gurdaspur, Pathankot, Jalandhar, Kapurthala, Hoshiarpur, Ludhiana, Moga, Firozpur, Faridkot, Bathinda, Sangrur, Patiala and Mohali/Chandigarh. These are planned map targets, not a claim that the game already contains them.

World features: highways, local roads, villages, farms, canals, rivers, bridges, railway tracks, stations, markets, bus stands and mapped landmarks.

### Phase 3 — neighboring regions
Unlock Haryana, Himachal Pradesh, Rajasthan, Jammu & Kashmir, Chandigarh and Delhi as separate streamed region packs. Expand farther across India only after the streaming and memory budget is stable.

## Police, wanted and jail gameplay
- State borders are ordinary legal boundaries in real life. The game's arrest system is a fictional mission/challenge mechanic.
- Police encounters should only trigger when the player enters a marked fictional restricted zone, has a wanted level, or activates a mission—not simply because normal travel crosses a state border.
- Arrest sequence: pursuit ends -> fade to black -> jail scene -> short sentence / release action -> respawn at the Amritsar airport hub.
- Store player garage and mission progress before arrest.

## Airport and aircraft
The first airport version should be a compact custom 3D terminal with check-in counters, security lane, departure screens, gate, jet bridge and apron. Use fictional airline branding unless real branding rights are cleared. Aircraft should be original or properly licensed models. Flight gameplay can begin as a boarding and travel sequence, then grow into a simplified flight experience.

## Trains
Create station scenes with entrance, ticket counter, platform, signs, passenger train, doors and boarding interaction. Use fictional train service names and original rolling-stock models unless asset rights are confirmed. Timetables and service details must be verified before presenting them as real.

## Performance target
Target 6 GB RAM / 128 GB phone storage, while keeping a lower-graphics mode available. The existing user's current phone has 4 GB RAM, so early builds must also be tested with low texture sizes, simple shadows and short view distances.

- Load only the current region and adjacent chunks.
- Use LODs, occlusion, baked lighting where possible, compressed textures and object pooling.
- Keep map data separate from visual assets.
- Never ship a full India raw map extract inside the APK.
