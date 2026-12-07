extends Node3D
## Lightweight fictional airport hub landmark for the first mobile prototype.
## This is a gameplay placeholder, not an accurate reconstruction of the real airport.

func _ready() -> void:
	_build_airport()

func _mat(color: Color, roughness := 0.7, metallic := 0.0) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = roughness
	material.metallic = metallic
	return material

func _box(parent: Node3D, size: Vector3, position: Vector3, material: Material) -> MeshInstance3D:
	var mesh := BoxMesh.new()
	mesh.size = size
	var instance := MeshInstance3D.new()
	instance.mesh = mesh
	instance.position = position
	instance.material_override = material
	parent.add_child(instance)
	return instance

func _build_airport() -> void:
	var concrete := _mat(Color(0.34, 0.38, 0.43), 0.92)
	var dark := _mat(Color(0.055, 0.075, 0.10), 0.82)
	var glass := _mat(Color(0.08, 0.34, 0.48), 0.18, 0.35)
	var white := _mat(Color(0.86, 0.89, 0.91), 0.55)
	var yellow := _mat(Color(1.0, 0.72, 0.08), 0.55)
	var blue := _mat(Color(0.04, 0.22, 0.48), 0.45)
	var airport := Node3D.new()
	airport.name = "AmritsarAirportPrototype"
	add_child(airport)

	# Compact apron and runway markings.
	_box(airport, Vector3(118, 0.12, 72), Vector3(0, -0.17, -20), concrete)
	_box(airport, Vector3(110, 0.08, 13), Vector3(0, -0.07, -43), dark)
	for x in range(-48, 50, 12):
		_box(airport, Vector3(5, 0.025, 0.32), Vector3(x, -0.015, -43), white)
	_box(airport, Vector3(1.2, 0.03, 9), Vector3(-53, -0.015, -43), white)
	_box(airport, Vector3(1.2, 0.03, 9), Vector3(53, -0.015, -43), white)
	for x in [-34.0, -17.0, 0.0, 17.0, 34.0]:
		_box(airport, Vector3(0.35, 0.035, 18), Vector3(x, -0.01, -19), yellow)

	# Passenger terminal, glazed front and roof sign.
	_box(airport, Vector3(48, 9, 13), Vector3(0, 4.5, 4), white)
	_box(airport, Vector3(49, 5.8, 0.45), Vector3(0, 4.1, -2.72), glass)
	_box(airport, Vector3(51, 0.8, 16), Vector3(0, 9.1, 4), blue)
	_box(airport, Vector3(18, 1.0, 0.6), Vector3(0, 10.0, -4.3), yellow)

	# Control tower.
	_box(airport, Vector3(4.5, 14, 4.5), Vector3(30, 7, 1), white)
	_box(airport, Vector3(7.5, 2.8, 7.5), Vector3(30, 15.2, 1), glass)
	_box(airport, Vector3(8.5, 0.5, 8.5), Vector3(30, 16.9, 1), blue)

	# Static original low-poly passenger aircraft parked on the apron.
	var plane := Node3D.new()
	plane.name = "PrototypePassengerAircraft"
	plane.position = Vector3(-18, 0.8, -19)
	airport.add_child(plane)
	_box(plane, Vector3(3.2, 2.0, 20), Vector3(0, 0, 0), white)
	_box(plane, Vector3(31, 0.45, 4.5), Vector3(0, 0.0, 0), white)
	_box(plane, Vector3(10, 0.32, 3.0), Vector3(0, 0.0, 7.0), white)
	_box(plane, Vector3(1.0, 1.1, 4.0), Vector3(0, 0.25, -8.4), blue)
	_box(plane, Vector3(0.18, 0.18, 2.0), Vector3(0, -1.05, 2.0), dark)
	_box(plane, Vector3(0.18, 0.18, 2.0), Vector3(0, -1.05, -5.0), dark)

	var sign_label := Label3D.new()
	sign_label.text = "AMRITSAR AIRPORT  •  GAME PROTOTYPE"
	sign_label.font_size = 42
	sign_label.position = Vector3(0, 11.0, -3.1)
	sign_label.pixel_size = 0.012
	sign_label.modulate = Color(0.88, 0.95, 1.0)
	airport.add_child(sign_label)

	var gate_label := Label3D.new()
	gate_label.text = "TERMINAL  |  DEPARTURES  |  ARRIVALS"
	gate_label.font_size = 26
	gate_label.position = Vector3(0, 7.0, -3.05)
	gate_label.pixel_size = 0.012
	gate_label.modulate = Color(0.12, 0.85, 1.0)
	airport.add_child(gate_label)
