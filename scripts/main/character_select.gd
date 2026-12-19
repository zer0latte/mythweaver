
extends Control

# ==================================================
# MYTHWEAVER - CHARACTER SELECTION
# PROTOTYPE 1.0
# GODOT 4.8
# ==================================================

const DUNGEON_SCENE = "res://scenes/main/main.tscn"

var selected_class_id: String = "Warrior"
var selected_race_id: String = "Human"

var class_info: Label
var race_info: Label
var stats_info: Label
var confirm_button: Button

var warrior_button: Button
var ranger_button: Button
var human_button: Button
var elf_button: Button


func _ready() -> void:
	build_interface()
	update_selection()


# ==================================================
# BUILD INTERFACE
# ==================================================

func build_interface() -> void:
	var background = ColorRect.new()
	background.color = Color(0.055, 0.065, 0.075)
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)

	var margin = MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	margin.add_theme_constant_override("margin_left", 35)
	margin.add_theme_constant_override("margin_right", 35)
	margin.add_theme_constant_override("margin_top", 20)
	margin.add_theme_constant_override("margin_bottom", 20)
	add_child(margin)

	var layout = VBoxContainer.new()
	layout.add_theme_constant_override("separation", 14)
	margin.add_child(layout)

	# TITLE

	var title = Label.new()
	title.text = "CREATE YOUR CHARACTER"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 30)
	title.add_theme_color_override("font_color", Color(0.90, 0.78, 0.53))
	layout.add_child(title)

	var subtitle = Label.new()
	subtitle.text = "Choose your class and race"
	subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	subtitle.add_theme_font_size_override("font_size", 14)
	layout.add_child(subtitle)

	# MAIN CONTENT

	var columns = HBoxContainer.new()
	columns.add_theme_constant_override("separation", 25)
	columns.size_flags_vertical = Control.SIZE_EXPAND_FILL
	layout.add_child(columns)

	# LEFT COLUMN - CLASS

	var left_panel = VBoxContainer.new()
	left_panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	columns.add_child(left_panel)

	var class_title = create_section_title("SELECT CLASS")
	left_panel.add_child(class_title)

	warrior_button = create_option_button("WARRIOR")
	warrior_button.pressed.connect(_on_warrior_selected)
	left_panel.add_child(warrior_button)

	ranger_button = create_option_button("RANGER")
	ranger_button.pressed.connect(_on_ranger_selected)
	left_panel.add_child(ranger_button)

	class_info = create_description_label()
	left_panel.add_child(class_info)

	# MIDDLE COLUMN - RACE

	var middle_panel = VBoxContainer.new()
	middle_panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	columns.add_child(middle_panel)

	var race_title = create_section_title("SELECT RACE")
	middle_panel.add_child(race_title)

	human_button = create_option_button("HUMAN")
	human_button.pressed.connect(_on_human_selected)
	middle_panel.add_child(human_button)

	elf_button = create_option_button("ELF")
	elf_button.pressed.connect(_on_elf_selected)
	middle_panel.add_child(elf_button)

	race_info = create_description_label()
	middle_panel.add_child(race_info)

	# RIGHT COLUMN - STATS

	var right_panel = VBoxContainer.new()
	right_panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	columns.add_child(right_panel)

	var stats_title = create_section_title("CHARACTER STATS")
	right_panel.add_child(stats_title)

	stats_info = create_description_label()
	right_panel.add_child(stats_info)

	# BOTTOM BUTTONS

	var bottom_layout = HBoxContainer.new()
	bottom_layout.alignment = BoxContainer.ALIGNMENT_CENTER
	bottom_layout.add_theme_constant_override("separation", 20)
	layout.add_child(bottom_layout)

	var back_button = create_option_button("BACK")
	back_button.custom_minimum_size = Vector2(140, 45)
	back_button.pressed.connect(_on_back_pressed)
	bottom_layout.add_child(back_button)

	confirm_button = create_option_button("CONFIRM CHARACTER")
	confirm_button.custom_minimum_size = Vector2(240, 45)
	confirm_button.pressed.connect(_on_confirm_pressed)
	bottom_layout.add_child(confirm_button)


# ==================================================
# UI HELPERS
# ==================================================

func create_section_title(text_value: String) -> Label:
	var label = Label.new()
	label.text = text_value
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.add_theme_font_size_override("font_size", 19)
	label.add_theme_color_override("font_color", Color(0.90, 0.78, 0.53))
	return label


func create_option_button(text_value: String) -> Button:
	var button = Button.new()
	button.text = text_value
	button.custom_minimum_size = Vector2(180, 48)
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	return button


func create_description_label() -> Label:
	var label = Label.new()
	label.custom_minimum_size = Vector2(0, 110)
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.add_theme_font_size_override("font_size", 15)
	label.add_theme_color_override("font_color", Color(0.85, 0.85, 0.85))
	return label


# ==================================================
# SELECTION CALLBACKS
# ==================================================

func _on_warrior_selected() -> void:
	selected_class_id = "Warrior"
	update_selection()


func _on_ranger_selected() -> void:
	selected_class_id = "Ranger"
	update_selection()


func _on_human_selected() -> void:
	selected_race_id = "Human"
	update_selection()


func _on_elf_selected() -> void:
	selected_race_id = "Elf"
	update_selection()


# ==================================================
# UPDATE CHARACTER PREVIEW
# ==================================================

func update_selection() -> void:
	GameManager.select_class(selected_class_id)
	GameManager.select_race(selected_race_id)

	var player = GameManager.get_player_data()

	# CLASS DESCRIPTION

	if selected_class_id == "Warrior":
		class_info.text = "WARRIOR\n\nA powerful frontline fighter.\nSpecializes in close-range melee combat."
	else:
		class_info.text = "RANGER\n\nA skilled ranged fighter.\nSpecializes in bow attacks from a distance."

	# RACE DESCRIPTION

	if selected_race_id == "Human":
		race_info.text = "HUMAN\n\nVersatile and adaptable.\nBonus HP: +2"
	else:
		race_info.text = "ELF\n\nAgile and naturally gifted.\nBonus Attack: +1\nBonus Range: +1"

	# CHARACTER STATS

	stats_info.text = (
		"CLASS: " + str(player["class"]) + "\n\n"
		+ "RACE: " + str(player["race"]) + "\n\n"
		+ "LEVEL: " + str(player["level"]) + "\n\n"
		+ "HP: " + str(player["hp"]) + "/" + str(player["max_hp"]) + "\n\n"
		+ "ATTACK: " + str(player["attack"]) + "\n\n"
		+ "DEFENSE: " + str(player["defense"]) + "\n\n"
		+ "RANGE: " + str(player["attack_range"]) + "\n\n"
		+ "MOVEMENT: " + str(player["movement"])
	)

	# SELECTED BUTTON COLORS

	warrior_button.modulate = Color.WHITE if selected_class_id == "Warrior" else Color(0.55, 0.55, 0.55)
	ranger_button.modulate = Color.WHITE if selected_class_id == "Ranger" else Color(0.55, 0.55, 0.55)

	human_button.modulate = Color.WHITE if selected_race_id == "Human" else Color(0.55, 0.55, 0.55)
	elf_button.modulate = Color.WHITE if selected_race_id == "Elf" else Color(0.55, 0.55, 0.55)


# ==================================================
# NAVIGATION
# ==================================================

func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/ui/main_menu.tscn")


func _on_confirm_pressed() -> void:
	GameManager.select_class(GameManager.selected_class)
	GameManager.select_race(GameManager.selected_race)
	GameManager.start_new_adventure()

	var result = get_tree().change_scene_to_file(
		"res://scenes/ui/prologue.tscn"
	)

	if result != OK:
		push_error("FAILED TO LOAD PROLOGUE")
