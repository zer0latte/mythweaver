
extends Control

# ==================================================
# MYTHWEAVER
# MAIN MENU - PROTOTYPE 1.0 (T-052)
# GODOT 4.8
# ==================================================

const AdventureData = preload("res://scripts/data/adventure_database.gd")

const CHARACTER_SCENE: String = "res://scenes/ui/character_select.tscn"
const CREDITS_SCENE: String = "res://scenes/ui/credits.tscn"
const GOLD := Color(0.79, 0.66, 0.40)
const PARCHMENT := Color(0.91, 0.88, 0.80)
const MUTED := Color(0.66, 0.69, 0.64)
const PANEL := Color(0.12, 0.15, 0.145, 0.95)

var start_button: Button
var settings_button: Button
var credits_button: Button
var exit_button: Button
var next_button: Button

var menu_view: Control
var overlay: Control # Choose Adventure atau Settings; null = menu utama
var selected_adventure: String = ""


func _ready() -> void:
	# Di menu utama Back Android = keluar; di layar lain = kembali ke menu.
	get_tree().quit_on_go_back = true
	build_menu()


# ---------- MENU UTAMA ----------

func build_menu() -> void:
	add_child(load("res://addons/mythweaver_ui/mythweaver_background.tscn").instantiate())

	var art := TextureRect.new()
	art.texture = load("res://assets/art/environments/backgrounds/background_menu_01.png")
	art.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	art.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	art.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	art.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(art)

	# Gradasi gelap di kiri supaya teks terbaca.
	var gradient := Gradient.new()
	gradient.set_color(0, Color(0.01, 0.03, 0.02, 0.85))
	gradient.set_color(1, Color(0.01, 0.03, 0.02, 0.0))
	var texture := GradientTexture2D.new()
	texture.gradient = gradient
	var shade := TextureRect.new()
	shade.texture = texture
	shade.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	shade.anchor_right = 0.65
	shade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(shade)

	menu_view = Control.new()
	menu_view.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(menu_view)

	var column := VBoxContainer.new()
	column.set_anchors_and_offsets_preset(Control.PRESET_LEFT_WIDE)
	column.offset_left = 64
	column.offset_right = 464
	column.alignment = BoxContainer.ALIGNMENT_CENTER
	column.add_theme_constant_override("separation", 16)
	menu_view.add_child(column)

	make_label(column, "MYTHWEAVER", 56, GOLD)
	make_label(column, tr("Weave Your Own Legend"), 24, PARCHMENT)
	start_button = make_button(column, tr("START ADVENTURE"), open_adventures)
	settings_button = make_button(column, tr("SETTINGS"), open_settings)
	credits_button = make_button(column, tr("CREDITS"), _on_credits_pressed)
	exit_button = make_button(column, tr("EXIT GAME"), _on_exit_pressed)

	var version := make_label(menu_view, "PLAYABLE PROTOTYPE 1.0", 18, MUTED)
	version.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_RIGHT, Control.PRESET_MODE_MINSIZE, 24)


# ---------- CHOOSE ADVENTURE ----------

func open_adventures() -> void:
	selected_adventure = ""
	var page := open_overlay()
	make_label(page, tr("Choose Your Adventure"), 40, GOLD).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER

	var scroll := ScrollContainer.new()
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	scroll.scroll_deadzone = 16
	page.add_child(scroll)
	var list := VBoxContainer.new()
	list.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	list.add_theme_constant_override("separation", 16)
	scroll.add_child(list)

	var group := ButtonGroup.new()
	for data in AdventureData.ADVENTURES:
		add_card(list, data, group)

	var row := HBoxContainer.new()
	page.add_child(row)
	make_button(row, tr("BACK"), close_overlay, Vector2(240, 88))
	var gap := Control.new()
	gap.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(gap)
	next_button = make_button(row, tr("NEXT"), _on_next_pressed, Vector2(240, 88))
	next_button.disabled = true


func add_card(list: Control, data: Dictionary, group: ButtonGroup) -> void:
	var lines: Array = [tr(data["title"])]
	if data["tag"] != "":
		lines[0] += "   [%s]" % tr(data["tag"])
	if data["summary"] != "":
		lines.append(tr(data["summary"]))

	var card := make_button(list, "\n".join(lines), Callable(), Vector2(0, 140))
	card.name = data["id"]
	card.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	card.toggle_mode = true
	card.button_group = group
	card.disabled = not data["available"]
	card.mouse_filter = Control.MOUSE_FILTER_PASS
	card.add_theme_color_override("font_disabled_color", Color(MUTED, 0.5))

	var style := StyleBoxFlat.new()
	style.bg_color = PANEL
	style.border_color = Color(GOLD, 0.35)
	style.set_border_width_all(2)
	style.set_corner_radius_all(12)
	var chosen: StyleBoxFlat = style.duplicate()
	chosen.border_color = GOLD
	chosen.set_border_width_all(5)
	for state in ["normal", "hover", "disabled"]:
		card.add_theme_stylebox_override(state, style)
	for state in ["pressed", "hover_pressed"]:
		card.add_theme_stylebox_override(state, chosen)

	card.pressed.connect(func():
		selected_adventure = data["id"]
		next_button.disabled = false)


func _on_next_pressed() -> void:
	if selected_adventure == "":
		return
	if get_tree().change_scene_to_file(CHARACTER_SCENE) != OK:
		push_error("FAILED TO LOAD CHARACTER SELECTION")


# ---------- SETTINGS ----------

# Hanya Music: Narration disembunyikan (belum ada suara, T-048),
# SFX belum punya pengaturan volume.
func open_settings() -> void:
	var page := open_overlay()
	page.alignment = BoxContainer.ALIGNMENT_CENTER
	make_label(page, tr("SETTINGS"), 40, GOLD).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	var music := get_node_or_null("/root/Music")
	if music != null:
		make_label(page, tr("Music volume"), 24, PARCHMENT).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		var slider := HSlider.new()
		slider.name = "MusicSlider"
		slider.max_value = 1.0
		slider.step = 0.05
		slider.value = music.get_volume()
		slider.custom_minimum_size = Vector2(480, 88)
		slider.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		slider.value_changed.connect(music.set_volume)
		page.add_child(slider)
	make_button(page, tr("BACK"), close_overlay, Vector2(240, 88))


# ---------- LAYAR & BACK ----------

func open_overlay() -> VBoxContainer:
	get_tree().quit_on_go_back = false
	menu_view.hide()
	overlay = ColorRect.new()
	overlay.color = Color(0.09, 0.105, 0.10, 0.82)
	overlay.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(overlay)
	var margin := MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	for side in ["left", "right", "top", "bottom"]:
		margin.add_theme_constant_override("margin_" + side, 32)
	overlay.add_child(margin)
	var page := VBoxContainer.new()
	page.add_theme_constant_override("separation", 20)
	margin.add_child(page)
	return page


func close_overlay() -> void:
	if overlay == null:
		return
	overlay.queue_free()
	overlay = null
	menu_view.show()
	get_tree().set_deferred("quit_on_go_back", true)


func go_back() -> void:
	close_overlay()


func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_GO_BACK_REQUEST:
		go_back.call_deferred()


# ---------- LAIN-LAIN ----------

func make_label(parent: Node, text: String, font_size: int, color: Color) -> Label:
	var label := Label.new()
	label.text = text
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	parent.add_child(label)
	return label


func make_button(parent: Node, text: String, action: Callable, min_size := Vector2(360, 88)) -> Button:
	var button := Button.new()
	button.text = text
	button.custom_minimum_size = min_size
	button.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	if min_size.x == 0:
		button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	elif parent is VBoxContainer and overlay != null:
		button.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	button.add_theme_font_size_override("font_size", 24)
	if action.is_valid():
		button.pressed.connect(action, CONNECT_DEFERRED)
	parent.add_child(button)
	return button


func _on_credits_pressed() -> void:
	get_tree().change_scene_to_file(CREDITS_SCENE)


func _on_exit_pressed() -> void:
	get_tree().quit()
