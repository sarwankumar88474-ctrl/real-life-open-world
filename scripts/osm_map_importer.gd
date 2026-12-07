extends Node3D
## Loads a small OpenStreetMap XML extract and draws mapped roads.
## Put the downloaded Amritsar extract at res://data/amritsar.osm.
## Coordinates are projected to local metres around Amritsar.

const MAP_FILE := "res://data/amritsar.osm"
const ORIGIN_LAT := 31.7096 # Approximate airport-area origin
const ORIGIN_LON := 74.7973
const ROAD_MATERIAL := preload("res://materials/osm_road.tres")

var node_positions: Dictionary = {}
var road_ways: Array = []
var map_loaded := false

func _ready() -> void:
	_add_attribution()
	if not FileAccess.file_exists(MAP_FILE):
		push_warning("OSM map not found. Download the Amritsar extract and save it as data/amritsar.osm. The procedural demo city remains active.")
		return
	var parser := XMLParser.new()
	var err := parser.open(MAP_FILE)
	if err != OK:
		push_error("Could not open OSM XML: %s" % error_string(err))
		return
	var current_way: Dictionary = {}
	while parser.read() == OK:
		match parser.get_node_type():
			XMLParser.NODE_ELEMENT:
				match parser.get_node_name():
					"node":
						var id := parser.get_named_attribute_value("id")
						var lat := parser.get_named_attribute_value("lat").to_float()
						var lon := parser.get_named_attribute_value("lon").to_float()
						node_positions[id] = _project(lat, lon)
					"way":
						current_way = {"refs": [], "highway": ""}
					"nd":
						if not current_way.is_empty():
							current_way["refs"].append(parser.get_named_attribute_value("ref"))
					"tag":
						if not current_way.is_empty() and parser.get_named_attribute_value("k") == "highway":
							current_way["highway"] = parser.get_named_attribute_value("v")
			XMLParser.NODE_ELEMENT_END:
				if parser.get_node_name() == "way" and not current_way.is_empty():
					if current_way["highway"] != "":
						road_ways.append(current_way)
					current_way = {}
	parser.close()
	_build_roads()
	map_loaded = true
	print("Amritsar OSM road network loaded: ", road_ways.size(), " mapped road ways.")

func _project(lat: float, lon: float) -> Vector3:
	var metres_per_degree_lat := 111132.0
	var metres_per_degree_lon := 111320.0 * cos(deg_to_rad(ORIGIN_LAT))
	var x := (lon - ORIGIN_LON) * metres_per_degree_lon
	var z := -(lat - ORIGIN_LAT) * metres_per_degree_lat
	return Vector3(x, 0.06, z)

func _road_width(kind: String) -> float:
	match kind:
		"motorway", "trunk":
			return 12.0
		"primary":
			return 9.0
		"secondary":
			return 7.0
		"tertiary":
			return 5.5
		"residential", "unclassified":
			return 4.0
		"service":
			return 2.8
		"footway", "path", "cycleway":
			return 1.2
		_:
			return 3.0

func _build_roads() -> void:
	var road_root := Node3D.new()
	road_root.name = "OpenStreetMapRoads"
	add_child(road_root)
	for way in road_ways:
		var points: Array[Vector3] = []
		for ref in way["refs"]:
			if node_positions.has(ref):
				points.append(node_positions[ref])
		if points.size() < 2:
			continue
		var width := _road_width(way["highway"])
		for i in range(points.size() - 1):
			_add_road_segment(road_root, points[i], points[i + 1], width)

func _add_road_segment(parent: Node3D, a: Vector3, b: Vector3, width: float) -> void:
	var direction := Vector2(b.x - a.x, b.z - a.z)
	if direction.length_squared() < 0.01:
		return
	var side := Vector3(-direction.y, 0, direction.x).normalized() * width * 0.5
	var p1 := a - side
	var p2 := a + side
	var p3 := b + side
	var p4 := b - side
	var arrays := []
	arrays.resize(Mesh.ARRAY_MAX)
	var vertices := PackedVector3Array([p1, p2, p3, p1, p3, p4])
	var normals := PackedVector3Array()
	for i in range(6):
		normals.append(Vector3.UP)
	arrays[Mesh.ARRAY_VERTEX] = vertices
	arrays[Mesh.ARRAY_NORMAL] = normals
	var mesh := ArrayMesh.new()
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
	var instance := MeshInstance3D.new()
	instance.mesh = mesh
	instance.material_override = ROAD_MATERIAL
	parent.add_child(instance)


func _add_attribution() -> void:
	var layer := CanvasLayer.new()
	layer.name = "MapAttribution"
	add_child(layer)
	var label := Label.new()
	label.text = "Map data © OpenStreetMap contributors"
	label.position = Vector2(12, 680)
	label.add_theme_font_size_override("font_size", 12)
	label.add_theme_color_override("font_color", Color(0.92, 0.94, 0.98, 0.9))
	layer.add_child(label)
