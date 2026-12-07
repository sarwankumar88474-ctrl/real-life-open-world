# Amritsar map import — first real-world map slice

This project now includes a Godot XML importer that converts OpenStreetMap highway ways into simple 3D road strips around an Amritsar geographic origin.

## Download a small Amritsar extract on Android

1. Open the [OpenStreetMap export map](https://www.openstreetmap.org/export).
2. Search for **Amritsar, Punjab, India**.
3. Zoom to a small area around the airport and city. Start with roughly 5–8 km across; do not export the whole Punjab state yet.
4. Export as OSM XML.
5. Save the downloaded file as `amritsar.osm` inside the project's `data` folder (same folder as `region_manifest.json`).
6. Open the project in Godot and run it. The OSM importer script can be attached to a Node3D child named `OSMMapImporter` in `main.tscn`.

The importer uses a local origin near central Amritsar (31.6340 N, 74.8723 E). A very large export may consume too much memory; keep this first download small.

## What this importer currently renders
- OSM ways tagged `highway=*`
- Approximate road widths based on road class
- Real mapped road alignment, projected to local metres

## Not included yet
- Buildings, land parcels, terrain elevation, road intersections/traffic lights, road collision, navigation, railway meshes, airport terminal geometry or photorealistic textures.
- This is a first map-data test, not a complete real-world Punjab game world.

## Add the importer to the scene
In Godot:
1. Open `main.tscn`.
2. Select the root node and add a child **Node3D**.
3. Rename it `OSMMapImporter`.
4. Attach `scripts/osm_map_importer.gd`.
5. Ensure `materials/osm_road.tres` exists (included in this repository).
6. Save and run.

## Attribution
Display: `© OpenStreetMap contributors — https://www.openstreetmap.org/copyright`

OSM data is licensed under ODbL. Read https://www.openstreetmap.org/copyright before redistributing extracts or derived databases.
