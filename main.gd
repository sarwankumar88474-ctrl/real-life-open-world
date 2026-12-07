extends Node3D

const CAR_NAMES := ["Vortex R9", "Inferno GT", "Apex Phantom", "Thunderbolt X", "Nebula S"]
const CAR_COLORS := [Color(0.05,0.75,1.0), Color(1.0,0.16,0.08), Color(0.72,0.2,1.0), Color(1.0,0.68,0.05), Color(0.08,0.95,0.48)]
const ROAD_WIDTH := 18.0
const WORLD_SIZE := 190.0

var car: Node3D
var camera: Camera3D
var speed := 0.0
var heading := 0.0
var selected_car := 0
var race_time := 0.0
var checkpoint := 0
var hud: Label
var info: Label
var car_label: Label
var city_root: Node3D
var car_root: Node3D
var sun_light: DirectionalLight3D
var quality_levels := ["LOW", "MEDIUM", "HIGH", "ULTRA"]
var quality_index := 0
var quality_button: Button

func _ready() -> void:
	_setup_input()
	_build_world()
	_build_player_car()
	_build_camera()
	_build_hud()
	_apply_quality()
	_build_opponents()
	_update_car_label()

func _setup_input() -> void:
	for action in ["accelerate", "brake", "steer_left", "steer_right", "handbrake"]:
		if not InputMap.has_action(action):
			InputMap.add_action(action)
	var keys := {"accelerate":[KEY_W, KEY_UP], "brake":[KEY_S, KEY_DOWN], "steer_left":[KEY_A, KEY_LEFT], "steer_right":[KEY_D, KEY_RIGHT], "handbrake":[KEY_SPACE]}
	for action in keys:
		for keycode in keys[action]:
			var event := InputEventKey.new()
			event.physical_keycode = keycode
			InputMap.action_add_event(action, event)

func _material(color: Color, roughness := 0.65, metallic := 0.0) -> StandardMaterial3D:
	var mat := StandardMaterial3D.new()
	mat.albedo_color = color
	mat.roughness = roughness
	mat.metallic = metallic
	return mat

func _box(parent: Node3D, size: Vector3, pos: Vector3, mat: Material) -> MeshInstance3D:
	var mesh := BoxMesh.new()
	mesh.size = size
	var instance := MeshInstance3D.new()
	instance.mesh = mesh
	instance.material_override = mat
	instance.position = pos
	parent.add_child(instance)
	return instance

func _build_world() -> void:
	city_root = Node3D.new()
	city_root.name = "ProceduralCity"
	add_child(city_root)
	_box(city_root, Vector3(WORLD_SIZE,0.5,WORLD_SIZE), Vector3(0,-0.45,0), _material(Color(0.075,0.19,0.13)))
	var asphalt := _material(Color(0.075,0.085,0.105),0.92)
	var line_mat := _material(Color(0.92,0.83,0.48),0.75)
	_box(city_root, Vector3(150,0.16,ROAD_WIDTH), Vector3(0,-0.12,-62), asphalt)
	_box(city_root, Vector3(150,0.16,ROAD_WIDTH), Vector3(0,-0.12,62), asphalt)
	_box(city_root, Vector3(ROAD_WIDTH,0.16,150), Vector3(-68,-0.12,0), asphalt)
	_box(city_root, Vector3(ROAD_WIDTH,0.16,150), Vector3(68,-0.12,0), asphalt)
	for x in range(-65,70,10):
		_box(city_root, Vector3(4,0.025,0.22), Vector3(x,-0.025,-62), line_mat)
		_box(city_root, Vector3(4,0.025,0.22), Vector3(x,-0.025,62), line_mat)
	for z in range(-65,70,10):
		_box(city_root, Vector3(0.22,0.025,4), Vector3(-68,-0.025,z), line_mat)
		_box(city_root, Vector3(0.22,0.025,4), Vector3(68,-0.025,z), line_mat)
	for i in range(10):
		_box(city_root, Vector3(1.5,0.035,1.8), Vector3(-7.5+i*1.5,0,53), _material(Color.WHITE if i%2==0 else Color.BLACK))
	var rng := RandomNumberGenerator.new()
	rng.seed = 74291
	for x in range(-3,4):
		for z in range(-3,4):
			if abs(x)<=1 and abs(z)<=1:
				continue
			var px := float(x)*27.0
			var pz := float(z)*27.0
			if abs(px)<79 and abs(pz)<79 and (abs(px)<15 or abs(pz)<15):
				continue
			var height := rng.randf_range(9.0,34.0)
			var width := rng.randf_range(9.0,17.0)
			var tint := Color(0.13+rng.randf()*0.12,0.17+rng.randf()*0.15,0.25+rng.randf()*0.22)
			_box(city_root, Vector3(width,height,width), Vector3(px,height*0.5-0.2,pz), _material(tint,0.82,0.15))
			if rng.randf()>0.55:
				_box(city_root, Vector3(1,1.5,1), Vector3(px,height+0.45,pz), _material(Color(0.05,0.75,1.0),0.3,0.4))
	for i in range(12):
		for side in [-1,1]:
			var lamp_x := float(i-6)*11.0
			var pole := _box(city_root, Vector3(0.22,6,0.22), Vector3(lamp_x,2.8,-62+side*11), _material(Color(0.22,0.25,0.3),0.45,0.7))
			_box(city_root, Vector3(2,0.18,0.5), pole.position+Vector3(0,3,0), _material(Color(0.55,0.85,1),0.25,0.2))
	var env := WorldEnvironment.new()
	var environment := Environment.new()
	environment.background_mode = Environment.BG_SKY
	var sky := Sky.new()
	var sky_mat := ProceduralSkyMaterial.new()
	sky_mat.sky_top_color = Color(0.025,0.07,0.16)
	sky_mat.sky_horizon_color = Color(0.3,0.42,0.55)
	sky.sky_material = sky_mat
	environment.sky = sky
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	environment.ambient_light_color = Color(0.48,0.55,0.7)
	environment.ambient_light_energy = 0.65
	env.environment = environment
	add_child(env)
	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-48,-25,0)
	sun.light_energy = 1.25
	sun.shadow_enabled = false
	sun_light = sun
	add_child(sun)

func _make_car(parent: Node3D, index: int, scale_factor := 1.0) -> Node3D:
	var root := Node3D.new()
	root.name = CAR_NAMES[index % CAR_NAMES.size()]
	parent.add_child(root)
	root.scale = Vector3.ONE*scale_factor
	var paint := _material(CAR_COLORS[index % CAR_COLORS.size()],0.24,0.72)
	var glass := _material(Color(0.025,0.07,0.11),0.12,0.35)
	var rubber := _material(Color(0.012,0.014,0.018),0.9)
	var metal := _material(Color(0.38,0.45,0.52),0.28,0.85)
	_box(root,Vector3(2.15,0.58,4.35),Vector3(0,0.72,0),paint)
	_box(root,Vector3(1.72,0.62,2.05),Vector3(0,1.22,-0.25),glass)
	_box(root,Vector3(1.95,0.12,1.1),Vector3(0,1.58,-0.15),paint)
	_box(root,Vector3(1.95,0.16,0.22),Vector3(0,0.52,-2.12),metal)
	_box(root,Vector3(1.95,0.13,0.2),Vector3(0,0.55,2.12),metal)
	for side in [-1,1]:
		_box(root,Vector3(0.48,0.16,0.08),Vector3(side*0.68,0.86,-2.19),_material(Color(0.72,0.92,1),0.2))
		_box(root,Vector3(0.42,0.14,0.08),Vector3(side*0.68,0.86,2.19),_material(Color(1,0.025,0.015),0.25))
		for z in [-1.35,1.35]:
			var wheel := MeshInstance3D.new()
			var cylinder := CylinderMesh.new()
			cylinder.top_radius = 0.48
			cylinder.bottom_radius = 0.48
			cylinder.height = 0.34
			wheel.mesh = cylinder
			wheel.material_override = rubber
			wheel.position = Vector3(side*1.08,0.48,z)
			wheel.rotation_degrees.z = 90
			root.add_child(wheel)
			var hub := MeshInstance3D.new()
			var hub_mesh := CylinderMesh.new()
			hub_mesh.top_radius = 0.23
			hub_mesh.bottom_radius = 0.23
			hub_mesh.height = 0.36
			hub.mesh = hub_mesh
			hub.material_override = metal
			hub.position = wheel.position
			hub.rotation_degrees.z = 90
			root.add_child(hub)
	_box(root,Vector3(1.75,0.1,0.35),Vector3(0,1.55,1.72),paint)
	for side in [-1,1]:
		_box(root,Vector3(0.12,0.42,0.12),Vector3(side*0.65,1.36,1.72),metal)
	return root

func _build_player_car() -> void:
	car_root = Node3D.new()
	add_child(car_root)
	car = _make_car(car_root,selected_car)
	car.position = Vector3(0,0,43)

func _build_camera() -> void:
	camera = Camera3D.new()
	camera.current = true
	camera.fov = 74
	add_child(camera)
	camera.global_position = Vector3(0,7,55)
	camera.look_at(Vector3(0,1,43),Vector3.UP)

func _build_opponents() -> void:
	var starts := [Vector3(-4,0,34),Vector3(4,0,27),Vector3(-4,0,18)]
	for i in range(starts.size()):
		var rival := _make_car(city_root,(i+1)%CAR_NAMES.size(),0.92)
		rival.position = starts[i]
		rival.rotation.y = PI
		rival.name = "Rival_"+CAR_NAMES[(i+1)%CAR_NAMES.size()]

func _build_hud() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	var panel := ColorRect.new()
	panel.color = Color(0.015,0.025,0.05,0.78)
	panel.position = Vector2(18,16)
	panel.size = Vector2(350,106)
	layer.add_child(panel)
	hud = Label.new()
	hud.position = Vector2(34,22)
	hud.add_theme_font_size_override("font_size",24)
	hud.add_theme_color_override("font_color",Color(0.35,0.9,1))
	layer.add_child(hud)
	info = Label.new()
	info.position = Vector2(34,65)
	info.add_theme_font_size_override("font_size",15)
	info.add_theme_color_override("font_color",Color(0.88,0.93,1))
	layer.add_child(info)
	car_label = Label.new()
	car_label.position = Vector2(18,135)
	car_label.add_theme_font_size_override("font_size",18)
	car_label.add_theme_color_override("font_color",Color(1,0.78,0.28))
	layer.add_child(car_label)
	_add_touch_button(layer,"◀",Vector2(24,-116),Vector2(86,78),"steer_left")
	_add_touch_button(layer,"▶",Vector2(120,-116),Vector2(86,78),"steer_right")
	_add_touch_button(layer,"BRAKE",Vector2(-220,-116),Vector2(96,78),"brake")
	_add_touch_button(layer,"GAS",Vector2(-112,-116),Vector2(96,78),"accelerate")
	var next_button := Button.new()
	next_button.text = "NEXT CAR"
	next_button.position = Vector2(-152,18)
	next_button.size = Vector2(132,42)
	next_button.anchor_left = 1
	next_button.anchor_right = 1
	next_button.add_theme_font_size_override("font_size",16)
	next_button.pressed.connect(_next_car)
	layer.add_child(next_button)
	quality_button = Button.new()
	quality_button.text = "GRAPHICS: LOW"
	quality_button.position = Vector2(-178, 70)
	quality_button.size = Vector2(158, 42)
	quality_button.anchor_left = 1
	quality_button.anchor_right = 1
	quality_button.add_theme_font_size_override("font_size", 14)
	quality_button.pressed.connect(_cycle_quality)
	layer.add_child(quality_button)
	var help := Label.new()
	help.text = "WASD / ARROWS to drive  •  SPACE handbrake"
	help.position = Vector2(18,176)
	help.add_theme_font_size_override("font_size",14)
	help.add_theme_color_override("font_color",Color(0.78,0.85,0.92))
	layer.add_child(help)

func _add_touch_button(layer: CanvasLayer, caption: String, offset: Vector2, button_size: Vector2, action: String) -> void:
	var button := Button.new()
	button.text = caption
	button.size = button_size
	button.add_theme_font_size_override("font_size",22)
	button.anchor_top = 1
	button.anchor_bottom = 1
	if offset.x < 0:
		button.anchor_left = 1
		button.anchor_right = 1
	button.position = offset
	button.modulate = Color(0.82,0.94,1,0.9)
	button.button_down.connect(func(): Input.action_press(action))
	button.button_up.connect(func(): Input.action_release(action))
	layer.add_child(button)

func _next_car() -> void:
	selected_car = (selected_car+1)%CAR_NAMES.size()
	var old_position := car.position
	var old_rotation := car.rotation
	car.queue_free()
	car = _make_car(car_root,selected_car)
	car.position = old_position
	car.rotation = old_rotation
	_update_car_label()

func _update_car_label() -> void:
	if car_label:
		car_label.text = "GARAGE / "+CAR_NAMES[selected_car]+"  •  "+str(selected_car+1)+"/5"

func _cycle_quality() -> void:
	quality_index = (quality_index + 1) % quality_levels.size()
	_apply_quality()

func _apply_quality() -> void:
	var level: String = quality_levels[quality_index]
	var viewport := get_viewport()
	match level:
		"LOW":
			viewport.scaling_3d_scale = 0.65
			if sun_light:
				sun_light.shadow_enabled = false
		"MEDIUM":
			viewport.scaling_3d_scale = 0.8
			if sun_light:
				sun_light.shadow_enabled = false
		"HIGH":
			viewport.scaling_3d_scale = 1.0
			if sun_light:
				sun_light.shadow_enabled = true
		"ULTRA":
			viewport.scaling_3d_scale = 1.0
			if sun_light:
				sun_light.shadow_enabled = true
	if quality_button:
		quality_button.text = "GRAPHICS: " + level
	print("Graphics preset selected: ", level)


func _process(delta: float) -> void:
	if car == null:
		return
	race_time += delta
	var accel := Input.is_action_pressed("accelerate")
	var brake := Input.is_action_pressed("brake")
	var left := Input.is_action_pressed("steer_left")
	var right := Input.is_action_pressed("steer_right")
	var handbrake := Input.is_action_pressed("handbrake")
	if accel:
		speed = move_toward(speed,52,24*delta)
	elif brake:
		speed = move_toward(speed,-12,32*delta)
	else:
		speed = move_toward(speed,0,(8.0 if handbrake else 3.2)*delta)
	var steer_input := float(right)-float(left)
	var steer_power := clamp(abs(speed)/16.0,0.18,1.0)
	heading -= steer_input*steer_power*1.55*delta*(1.0 if speed>=0 else -1.0)
	car.rotation.y = heading
	var forward := Vector3(sin(heading),0,cos(heading))
	car.position += forward*speed*delta
	car.position.y = 0
	car.position.x = clamp(car.position.x,-82,82)
	car.position.z = clamp(car.position.z,-82,82)
	_update_camera(delta)
	hud.text = "%03d KM/H   |   %s" % [int(abs(speed)*3.6),"RACE" if abs(speed)>1 else "READY"]
	info.text = "CITY CIRCUIT  •  CHECKPOINT %02d  •  %02d:%02d" % [checkpoint+1,int(race_time)/60,int(race_time)%60]
	if car.position.z < -52 and checkpoint==0:
		checkpoint=1
	elif car.position.x>58 and checkpoint==1:
		checkpoint=2
	elif car.position.z>52 and checkpoint==2:
		checkpoint=3
	elif car.position.x < -58 and checkpoint==3:
		checkpoint=0

func _update_camera(delta: float) -> void:
	var forward := Vector3(sin(heading),0,cos(heading))
	var target := car.global_position+Vector3(0,4.2,0)+forward*9.5
	camera.global_position = camera.global_position.lerp(target,1.0-exp(-5.0*delta))
	camera.look_at(car.global_position+Vector3(0,1,0)-forward*2,Vector3.UP)
