extends Control

# ==================================================
# MYTHWEAVER - DADU d20 3D (T-108)
# Pakai: play_d20(angka_hasil_game), tunggu signal dice_finished.
# Angka TIDAK diacak di sini: dadu hanya mendarat di final_value.
# Tap saat berguling = langsung mendarat; tap lagi = tutup.
# Selama tampil, semua input ditahan (peta dan tombol HUD tidak kena).
# ==================================================

signal dice_finished

const Sfx = preload("res://scripts/main/sfx.gd")

const ROLL_TIME: float = 1.2
const HOLD_TIME: float = 0.9 # hasil diam sebelum menutup sendiri
const TURNS: float = 3.0
const DIE_PIXELS: int = 360

const GOLD := Color("c9a867")
const PARCHMENT := Color("e8e0cc")
const BODY := Color("2f4a40")

var sfx: Sfx
var roll_sound: AudioStreamPlayer
var active: bool = false
var value: int = 20
var elapsed: float = 0.0

var viewport: SubViewport
var die: Node3D
var numbers: Dictionary = {} # angka -> Label3D
var rest_rotations: Dictionary = {} # angka -> Quaternion (angka menghadap kamera, tegak)
var result_label: Label
var final_rotation: Quaternion
var spin_axis: Vector3


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_STOP
	build_interface()
	sfx = Sfx.new()
	add_child(sfx)
	close()


func play_d20(final_value: int) -> void:
	value = clampi(final_value, 1, 20)
	elapsed = 0.0
	active = true
	final_rotation = rest_rotations[value]
	# Sumbu acak hanya untuk variasi gerak, tidak mempengaruhi hasil.
	spin_axis = Vector3(randf_range(0.4, 1.0), randf_range(-1.0, 1.0), randf_range(-0.5, 0.5)).normalized()
	for number in numbers:
		numbers[number].modulate = PARCHMENT
	result_label.text = ""
	viewport.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	visible = true
	pose(0.0)
	stop_roll_sound()
	roll_sound = sfx.play("dice_roll")


func _process(delta: float) -> void:
	if not active:
		return
	var was_rolling := elapsed < ROLL_TIME
	elapsed += delta
	pose(minf(elapsed / ROLL_TIME, 1.0))
	if was_rolling and elapsed >= ROLL_TIME:
		land()
	elif elapsed >= ROLL_TIME + HOLD_TIME:
		finish()


# t 0..1. Putaran melambat (ease out) dan berhenti tepat di final_rotation.
func pose(t: float) -> void:
	var left: float = pow(1.0 - t, 3.0)
	die.quaternion = Quaternion(spin_axis, fmod(TAU * TURNS * left, TAU)) * final_rotation
	die.position.y = absf(sin(t * PI * 3.0)) * (1.0 - t) * 0.35


func land() -> void:
	elapsed = ROLL_TIME
	pose(1.0)
	numbers[value].modulate = GOLD
	result_label.text = str(value)
	stop_roll_sound()
	sfx.play("dice_land")


# DI-SKIP ATAU MENDARAT: BUNYI GULINGAN TIDAK BOLEH BERLANJUT
func stop_roll_sound() -> void:
	if is_instance_valid(roll_sound):
		roll_sound.queue_free()
	roll_sound = null


func skip() -> void:
	if not active:
		return
	if elapsed < ROLL_TIME:
		land()
	else:
		finish()


func finish() -> void:
	if not active:
		return
	close()
	dice_finished.emit()


func close() -> void:
	active = false
	visible = false
	viewport.render_target_update_mode = SubViewport.UPDATE_DISABLED


# Sentuhan di HP juga mengirim klik mouse tiruan, jadi cukup baca klik mouse.
func _input(event: InputEvent) -> void:
	if not active:
		return
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		skip()
	elif event is InputEventKey and event.pressed and not event.echo \
			and event.keycode in [KEY_ENTER, KEY_SPACE]:
		skip()
	get_viewport().set_input_as_handled()


# ---------- TAMPILAN ----------

func build_interface() -> void:
	var dim := ColorRect.new()
	dim.color = Color(0, 0, 0, 0.45)
	dim.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	dim.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(dim)

	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	center.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(center)

	var box := VBoxContainer.new()
	box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	center.add_child(box)

	var holder := SubViewportContainer.new()
	holder.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.add_child(holder)

	viewport = SubViewport.new()
	viewport.size = Vector2i(DIE_PIXELS, DIE_PIXELS)
	viewport.own_world_3d = true
	viewport.transparent_bg = true
	viewport.msaa_3d = Viewport.MSAA_2X
	holder.add_child(viewport)
	build_world()

	result_label = Label.new()
	result_label.custom_minimum_size = Vector2(DIE_PIXELS, 80)
	result_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	result_label.add_theme_font_size_override("font_size", 56)
	result_label.add_theme_color_override("font_color", GOLD)
	result_label.add_theme_color_override("font_outline_color", Color.BLACK)
	result_label.add_theme_constant_override("outline_size", 10)
	box.add_child(result_label)


func build_world() -> void:
	var camera := Camera3D.new()
	camera.projection = Camera3D.PROJECTION_ORTHOGONAL
	camera.size = 2.6
	camera.position = Vector3(0, 0, 4)
	viewport.add_child(camera)

	var environment := Environment.new()
	environment.background_mode = Environment.BG_COLOR
	environment.background_color = Color(0, 0, 0, 0)
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	environment.ambient_light_color = Color.WHITE
	environment.ambient_light_energy = 0.55
	var world := WorldEnvironment.new()
	world.environment = environment
	viewport.add_child(world)

	var light := DirectionalLight3D.new()
	light.rotation_degrees = Vector3(-35, -30, 0)
	light.light_energy = 0.9
	viewport.add_child(light)

	die = Node3D.new()
	viewport.add_child(die)
	build_die()


# Icosahedron jari-jari 1. Sisi berhadapan berjumlah 21, seperti d20 asli.
func build_die() -> void:
	var phi: float = (1.0 + sqrt(5.0)) / 2.0
	var points: Array[Vector3] = []
	for a in [-1.0, 1.0]:
		for b in [-phi, phi]:
			points.append(Vector3(0, a, b).normalized())
			points.append(Vector3(a, b, 0).normalized())
			points.append(Vector3(b, 0, a).normalized())

	var edge: float = 2.0 / sqrt(1.0 + phi * phi)
	var faces: Array = []
	for i in 12:
		for j in range(i + 1, 12):
			for k in range(j + 1, 12):
				var a := points[i]
				var b := points[j]
				var c := points[k]
				if absf(a.distance_to(b) - edge) > 0.01 or absf(b.distance_to(c) - edge) > 0.01 \
						or absf(a.distance_to(c) - edge) > 0.01:
					continue
				# Godot: sisi depan = searah jarum jam dilihat dari luar.
				if (b - a).cross(c - a).dot(a + b + c) > 0.0:
					faces.append([a, c, b])
				else:
					faces.append([a, b, c])

	var surface := SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)
	var edges := SurfaceTool.new()
	edges.begin(Mesh.PRIMITIVE_LINES)
	var next: int = 1
	var done: Array = []
	for index in faces.size():
		var face: Array = faces[index]
		var normal: Vector3 = (face[0] + face[1] + face[2]).normalized()
		surface.set_normal(normal)
		for point in face:
			surface.add_vertex(point)
		for n in 3:
			edges.add_vertex(face[n] * 1.004)
			edges.add_vertex(face[(n + 1) % 3] * 1.004)

		if index in done:
			continue
		add_number(next, face)
		for other in faces.size():
			var opposite: Array = faces[other]
			if (opposite[0] + opposite[1] + opposite[2]).normalized().dot(normal) < -0.99:
				add_number(21 - next, opposite)
				done.append(other)
		next += 1

	var body := StandardMaterial3D.new()
	body.albedo_color = BODY
	body.roughness = 0.6
	surface.set_material(body)
	var line := StandardMaterial3D.new()
	line.albedo_color = GOLD
	line.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	edges.set_material(line)

	for tool in [surface, edges]:
		var instance := MeshInstance3D.new()
		instance.mesh = tool.commit()
		die.add_child(instance)


func add_number(number: int, face: Array) -> void:
	var middle: Vector3 = (face[0] + face[1] + face[2]) / 3.0
	var normal := middle.normalized()
	var up: Vector3 = (face[0] - middle).normalized()
	var facing := Basis(up.cross(normal), up, normal)

	var label := Label3D.new()
	# Titik membedakan 6 dan 9.
	label.text = "%d." % number if number in [6, 9] else str(number)
	label.font_size = 64
	label.pixel_size = 0.0045
	label.outline_size = 10
	label.double_sided = false
	label.modulate = PARCHMENT
	label.transform = Transform3D(facing, middle + normal * 0.01)
	die.add_child(label)

	numbers[number] = label
	rest_rotations[number] = facing.inverse().get_rotation_quaternion()
