
extends Control

# ==================================================
# MYTHWEAVER
# MAIN MENU - PROTOTYPE 1.0
# GODOT 4.8
# ==================================================

const DUNGEON_SCENE = "res://scenes/main/main.tscn"

var start_button: Button
var credits_button: Button
var exit_button: Button


func _ready() -> void:
	# DI MENU UTAMA, BACK ANDROID = KELUAR APLIKASI
	get_tree().quit_on_go_back = true
	build_menu()


# ==================================================
# BUILD MAIN MENU
# ==================================================

func build_menu() -> void:
	# BACKGROUND - MYTHWEAVER VISUAL SYSTEM

	var background_scene = preload(
		"res://addons/mythweaver_ui/mythweaver_background.tscn"
	)

	var background = background_scene.instantiate()
	add_child(background)

	# ILUSTRASI LATAR, DIGELAPKAN SUPAYA TEKS TETAP TERBACA

	var art := TextureRect.new()
	art.texture = preload("res://assets/art/environments/backgrounds/background_menu_01.png")
	art.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	art.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	art.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	art.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(art)

	var shade := ColorRect.new()
	shade.color = Color(0.01, 0.03, 0.02, 0.45)
	shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	shade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(shade)

	# CENTER CONTAINER

	var center = CenterContainer.new()
	center.set_anchors_and_offsets_preset(
		Control.PRESET_FULL_RECT
	)
	add_child(center)

	# MENU PANEL

	var panel = PanelContainer.new()
	panel.custom_minimum_size = Vector2(440, 360)

	var panel_style = StyleBoxFlat.new()
	panel_style.bg_color = Color(0.10, 0.12, 0.13)
	panel_style.border_color = Color(0.55, 0.40, 0.20)
	panel_style.set_border_width_all(2)
	panel_style.set_corner_radius_all(12)
	panel_style.content_margin_left = 35
	panel_style.content_margin_right = 35
	panel_style.content_margin_top = 30
	panel_style.content_margin_bottom = 30

	panel.add_theme_stylebox_override(
		"panel",
		panel_style
	)

	center.add_child(panel)

	# MENU CONTENT

	var layout = VBoxContainer.new()
	layout.alignment = BoxContainer.ALIGNMENT_CENTER
	layout.add_theme_constant_override("separation", 18)

	panel.add_child(layout)

	# GAME TITLE

	var title = Label.new()
	title.text = "MYTHWEAVER"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 38)
	title.add_theme_color_override(
		"font_color",
		Color(0.90, 0.78, 0.53)
	)

	layout.add_child(title)

	# GAME SLOGAN

	var slogan = Label.new()
	slogan.text = "WEAVE YOUR OWN LEGEND"
	slogan.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	slogan.add_theme_font_size_override("font_size", 14)
	slogan.add_theme_color_override(
		"font_color",
		Color(0.72, 0.65, 0.48)
	)

	layout.add_child(slogan)

	# SPACING

	var spacer = Control.new()
	spacer.custom_minimum_size = Vector2(0, 20)
	layout.add_child(spacer)

	# START BUTTON

	start_button = Button.new()
	start_button.text = "START ADVENTURE"
	start_button.custom_minimum_size = Vector2(300, 58)
	start_button.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	start_button.add_theme_font_size_override("font_size", 18)
	start_button.pressed.connect(_on_start_pressed)

	layout.add_child(start_button)

	# CREDITS BUTTON

	credits_button = Button.new()
	credits_button.text = "CREDITS"
	credits_button.custom_minimum_size = Vector2(300, 48)
	credits_button.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	credits_button.pressed.connect(_on_credits_pressed)

	layout.add_child(credits_button)

	# EXIT BUTTON

	exit_button = Button.new()
	exit_button.text = "EXIT GAME"
	exit_button.custom_minimum_size = Vector2(300, 48)
	exit_button.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	exit_button.pressed.connect(_on_exit_pressed)

	layout.add_child(exit_button)

	# VERSION LABEL

	var version = Label.new()
	version.text = "PLAYABLE PROTOTYPE 1.0"
	version.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	version.add_theme_font_size_override("font_size", 11)
	version.add_theme_color_override(
		"font_color",
		Color(0.55, 0.55, 0.55)
	)

	layout.add_child(version)


# ==================================================
# BUTTON FUNCTIONS
# ==================================================


func _on_start_pressed() -> void:
	var result = get_tree().change_scene_to_file(
		"res://scenes/ui/character_select.tscn"
	)

	if result != OK:
		push_error("FAILED TO LOAD CHARACTER SELECTION")


func _on_credits_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/ui/credits.tscn")


func _on_exit_pressed() -> void:
	get_tree().quit()
