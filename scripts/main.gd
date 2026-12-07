extends Control

const REGIONS := [
	"Amritsar, Punjab",
	"Ludhiana, Punjab",
	"Jalandhar, Punjab",
	"Patiala, Punjab",
	"Chandigarh",
	"Delhi",
	"Haryana",
	"Himachal Pradesh",
	"Rajasthan",
	"Jammu & Kashmir",
	"Uttar Pradesh"
]
const CARS := ["Vortex R9", "Inferno GT", "Apex Phantom", "Thunderbolt X", "Nebula S"]
const AIRPORT := "Sri Guru Ram Dass Jee International Airport, Amritsar"

var current_region := "Amritsar, Punjab"
var wanted_level := 0
var is_jailed := false
var status_label: Label
var region_label: Label
var wanted_label: Label
var message_label: Label
var content: VBoxContainer

func _ready() -> void:
	_build_ui()
	_refresh()

func _build_ui() -> void:
	var bg := ColorRect.new()
	bg.color = Color("#101827")
	bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(bg)

	var scroll := ScrollContainer.new()
	scroll.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	scroll.offset_left = 24
	scroll.offset_top = 18
	scroll.offset_right = -24
	scroll.offset_bottom = -18
	add_child(scroll)

	content = VBoxContainer.new()
	content.custom_minimum_size.x = 560
	content.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	content.add_theme_constant_override("separation", 12)
	scroll.add_child(content)

	var title := Label.new()
	title.text = "REAL LIFE: OPEN WORLD"
	title.add_theme_font_size_override("font_size", 30)
	content.add_child(title)

	var subtitle := Label.new()
	subtitle.text = "PUNJAB • INDIA  |  TRAVEL & OPEN-WORLD SYSTEMS PROTOTYPE"
	subtitle.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	content.add_child(subtitle)

	region_label = Label.new()
	content.add_child(region_label)
	wanted_label = Label.new()
	content.add_child(wanted_label)
	status_label = Label.new()
	status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	content.add_child(status_label)

	_add_heading("YOUR GARAGE")
	for car in CARS:
		_add_button("Select " + car, func(): _notify(car + " selected (vehicle model integration is a later milestone)."))

	_add_heading("TRAVEL BY ROAD")
	for region in REGIONS:
		_add_button("Travel to " + region, func(): _travel_to(region))

	_add_heading("AMRITSAR AIRPORT")
	_add_button("Visit airport terminal", func(): _notify("Airport hub: check-in, security, gates and boarding gameplay are planned."))
	_add_button("Book a domestic flight", _show_flight_routes)

	_add_heading("RAILWAY JOURNEYS")
	_add_button("Open train route board", _show_train_routes)

	_add_heading("POLICE / JAIL TEST")
	_add_button("Test restricted-border police encounter", _trigger_arrest)
	_add_button("Complete jail time and respawn", _respawn_at_airport)

	var note := Label.new()
	note.text = "Prototype note: map geometry, real roads, stations, aircraft and 3D assets are not included yet."
	note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	note.add_theme_color_override("font_color", Color("#f6c76b"))
	content.add_child(note)

func _add_heading(text_value: String) -> void:
	var label := Label.new()
	label.text = text_value
	label.add_theme_font_size_override("font_size", 20)
	content.add_child(label)

func _add_button(text_value: String, action: Callable) -> void:
	var button := Button.new()
	button.text = text_value
	button.custom_minimum_size.y = 48
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button.pressed.connect(action)
	content.add_child(button)

func _travel_to(region: String) -> void:
	if is_jailed:
		_notify("You are in jail. Finish the sentence before travelling.")
		return
	current_region = region
	if region != "Amritsar, Punjab" and not region.ends_with(", Punjab"):
		_trigger_arrest()
		return
	_notify("Travel destination set: " + region + ". The detailed real-world map route is coming in a later build.")
	_refresh()

func _trigger_arrest() -> void:
	is_jailed = true
	wanted_level = 5
	_notify("POLICE ALERT! You were stopped at a restricted state-border checkpoint and taken to jail. This is a fictional game mechanic.")
	_refresh()

func _respawn_at_airport() -> void:
	is_jailed = false
	wanted_level = 0
	current_region = "Amritsar, Punjab"
	_notify("Sentence completed. You respawned at " + AIRPORT + ".")
	_refresh()

func _show_flight_routes() -> void:
	_notify("Flight board prototype: Delhi, Jaipur, Mumbai and other domestic destinations will be added with airport gameplay.")

func _show_train_routes() -> void:
	_notify("Train board prototype: Amritsar, Jalandhar, Ludhiana, Delhi and other rail destinations are planned.")

func _notify(message: String) -> void:
	message_label.text = message
	_refresh()

func _refresh() -> void:
	if not is_instance_valid(region_label):
		return
	region_label.text = "CURRENT LOCATION: " + current_region
	wanted_label.text = "WANTED LEVEL: " + str(wanted_level) + " / 5"
	status_label.text = ("JAILED — respawn is available." if is_jailed else "FREE ROAM — " + AIRPORT + " is the planned home spawn.")
	if not is_instance_valid(message_label):
		message_label = Label.new()
		message_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		content.add_child(message_label)
