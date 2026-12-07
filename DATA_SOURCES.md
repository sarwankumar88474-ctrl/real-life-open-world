# Real-world map data plan

## Primary geographic source: OpenStreetMap

Use OpenStreetMap data for:
- Road centerlines and road classifications
- Railway lines, stations and railway-related points of interest
- Settlements, place names and administrative boundaries where mapped
- Rivers, lakes, land-use polygons and selected points of interest
- Airport boundaries and mapped airport features where available

Sources:
- OpenStreetMap copyright and ODbL: https://www.openstreetmap.org/copyright
- Geofabrik regional extracts: https://download.geofabrik.de/
- Geofabrik India downloads: https://download.geofabrik.de/asia/india/

Attribution must be visible in the game, for example:
"© OpenStreetMap contributors"
and link to https://www.openstreetmap.org/copyright where the platform permits.

OSM data is not a guarantee that every building, road condition, business, timetable or airport interior is complete or current. Do not claim exact real-world fidelity where the source data does not support it.

## Mobile data strategy

- Do not bundle the entire India PBF extract in the Android app.
- Build regional packages and split the world into small spatial chunks.
- Start with an Amritsar-area playable slice, then expand across Punjab.
- Load nearby chunks and unload distant chunks.
- Simplify distant road/building meshes and use level-of-detail models.
- Cache only a limited number of chunks on device.
- Keep high-resolution textures optional.

## Real-world transport

Airport terminals, airline branding, aircraft liveries, train designs, schedules and station interiors may have separate intellectual-property or data-licensing restrictions. Use original fictional airline/train brands and properly licensed or custom-made assets unless permission for real branding/assets is confirmed.

## Gameplay rule

State-border checkpoints, police pursuits, arrest and jail are fictional gameplay systems. The game should not imply that ordinary inter-state travel is illegal in real India. Use an explicitly fictional wanted/restricted-zone mechanic or mission context.
