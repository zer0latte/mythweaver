extends Control

# ==================================================
# MYTHWEAVER - CHARACTER SELECTION
# A3c DATA BRIDGE | GODOT 4.8
# ==================================================

const DUNGEON_SCENE = "res://scenes/main/main.tscn"

var selected_class_id: String = "Fighter"
var selected_race_id: String = "Human"

var class_info: Label
var race_info: Label
var stats_info: Label
var confirm_button: Button

var class_buttons: Dictionary = {}
var race_buttons: Dictionary = {}

func _ready() -> void:
	get_tree().quit_on_go_back = false
	build_interface()
	update_selection()
	_enable_touch_scroll.call_deferred(self)

func build_interface() -> void:
	var background_scene = preload(
		"res://addons/mythweaver_ui/mythweaver_background.tscn"
	)
	var background = background_scene.instantiate()
	add_child(background)

	var margin := MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	margin.add_theme_constant_override("margin_left", 25)
	margin.add_theme_constant_override("margin_right", 25)
	margin.add_theme_constant_override("margin_top", 15)
	margin.add_theme_constant_override("margin_bottom", 15)
	add_child(margin)

	var layout := VBoxContainer.new()
	layout.add_theme_constant_override("separation", 10)
	margin.add_child(layout)

	var title := Label.new()
	title.text = "CREATE YOUR CHARACTER"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 28)
	title.add_theme_color_override("font_color", Color(0.90, 0.78, 0.53))
	layout.add_child(title)

	var subtitle := Label.new()
	subtitle.text = "Choose your class and race  |  more coming soon"
	subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	subtitle.add_theme_font_size_override("font_size", 14)
	layout.add_child(subtitle)

	var columns := HBoxContainer.new()
	columns.add_theme_constant_override("separation", 18)
	columns.size_flags_vertical = Control.SIZE_EXPAND_FILL
	layout.add_child(columns)

	# CLASS COLUMN: scrollable roster (12 metadata classes).
	# "Warrior" lama tetap ada di GameManager untuk kompatibilitas, tetapi
	# tidak ditampilkan lagi karena identik dengan Fighter.
	var left_panel := VBoxContainer.new()
	left_panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	left_panel.size_flags_vertical = Control.SIZE_EXPAND_FILL
	columns.add_child(left_panel)
	left_panel.add_child(create_section_title("SELECT CLASS"))

	var class_scroll := ScrollContainer.new()
	class_scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	class_scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	left_panel.add_child(class_scroll)

	var class_list := VBoxContainer.new()
	class_list.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	class_list.add_theme_constant_override("separation", 5)
	class_scroll.add_child(class_list)

	var class_ids: Array = []
	for class_id in GameManager.CLASS_METADATA.keys():
		class_ids.append(str(class_id))
	class_ids.sort()
	# Fighter (default) di paling atas.
	class_ids.erase("Fighter")
	class_ids.push_front("Fighter")

	for class_id in class_ids:
		var class_button := create_option_button(str(class_id).to_upper())
		class_button.custom_minimum_size = Vector2(0, 42)
		class_button.pressed.connect(_on_class_selected.bind(str(class_id)))
		class_list.add_child(class_button)
		class_buttons[str(class_id)] = class_button

	class_list.add_child(create_coming_soon_label("More classes coming soon..."))

	class_info = create_description_label()
	class_info.custom_minimum_size = Vector2(0, 100)
	left_panel.add_child(class_info)

	# RACE COLUMN: scrollable roster.
	var middle_panel := VBoxContainer.new()
	middle_panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	middle_panel.size_flags_vertical = Control.SIZE_EXPAND_FILL
	columns.add_child(middle_panel)
	middle_panel.add_child(create_section_title("SELECT RACE"))

	var race_scroll := ScrollContainer.new()
	race_scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	race_scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	middle_panel.add_child(race_scroll)

	var race_list := VBoxContainer.new()
	race_list.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	race_list.add_theme_constant_override("separation", 5)
	race_scroll.add_child(race_list)

	var race_ids: Array = GameManager.RACE_METADATA.keys()
	race_ids.sort()
	for race_id in race_ids:
		var race_button := create_option_button(str(race_id).to_upper())
		race_button.custom_minimum_size = Vector2(0, 42)
		race_button.pressed.connect(_on_race_selected.bind(str(race_id)))
		race_list.add_child(race_button)
		race_buttons[str(race_id)] = race_button

	race_list.add_child(create_coming_soon_label("More races coming soon..."))

	race_info = create_description_label()
	race_info.custom_minimum_size = Vector2(0, 100)
	middle_panel.add_child(race_info)

	# STATS COLUMN.
	var right_panel := VBoxContainer.new()
	right_panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	columns.add_child(right_panel)
	right_panel.add_child(create_section_title("CHARACTER STATS"))

	stats_info = create_description_label()
	stats_info.size_flags_vertical = Control.SIZE_EXPAND_FILL
	right_panel.add_child(stats_info)

	var bottom_layout := HBoxContainer.new()
	bottom_layout.alignment = BoxContainer.ALIGNMENT_CENTER
	bottom_layout.add_theme_constant_override("separation", 20)
	layout.add_child(bottom_layout)

	var back_button := create_option_button("BACK")
	back_button.custom_minimum_size = Vector2(140, 45)
	back_button.pressed.connect(_on_back_pressed)
	bottom_layout.add_child(back_button)

	confirm_button = create_option_button("CONFIRM CHARACTER")
	confirm_button.custom_minimum_size = Vector2(240, 45)
	confirm_button.pressed.connect(_on_confirm_pressed)
	bottom_layout.add_child(confirm_button)

func create_section_title(text_value: String) -> Label:
	var label := Label.new()
	label.text = text_value
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.add_theme_font_size_override("font_size", 18)
	label.add_theme_color_override("font_color", Color(0.90, 0.78, 0.53))
	return label

func create_option_button(text_value: String) -> Button:
	var button := Button.new()
	button.text = text_value
	button.custom_minimum_size = Vector2(160, 45)
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	return button

func create_coming_soon_label(text_value: String) -> Label:
	var label := Label.new()
	label.text = text_value
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.custom_minimum_size = Vector2(0, 36)
	label.add_theme_font_size_override("font_size", 14)
	label.add_theme_color_override("font_color", Color(0.60, 0.60, 0.65))
	return label

func create_description_label() -> Label:
	var label := Label.new()
	label.custom_minimum_size = Vector2(0, 110)
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.add_theme_font_size_override("font_size", 14)
	label.add_theme_color_override("font_color", Color(0.85, 0.85, 0.85))
	return label

func _on_class_selected(class_id: String) -> void:
	selected_class_id = class_id
	update_selection()

func _on_race_selected(race_id: String) -> void:
	selected_race_id = race_id
	update_selection()

func update_selection() -> void:
	GameManager.select_class(selected_class_id)
	GameManager.select_race(selected_race_id)

	var player: Dictionary = GameManager.get_player_data()
	var class_metadata: Dictionary = GameManager.get_class_metadata(selected_class_id)
	var race_metadata: Dictionary = GameManager.get_race_metadata(selected_race_id)

	var class_description: String = str(
		GameManager.CLASS_COMBAT_PROFILES.get(selected_class_id, {}).get(
			"description",
			"Class profile"
		)
	)
	var features: Array = class_metadata.get("level_1_features", [])
	var primary_abilities: Array = class_metadata.get("primary_abilities", [])
	# HANYA SECOND WIND (FIGHTER) YANG SUDAH AKTIF DI COMBAT
	var feature_note: String = "\nClass features not active yet."
	if selected_class_id == "Fighter":
		feature_note = "\nOnly Second Wind is active for now."
	class_info.text = (
		selected_class_id.to_upper() + "\n\n"
		+ class_description + "\n"
		+ "Primary: " + ", ".join(primary_abilities).to_upper() + "\n"
		+ "Level 1 features: " + ", ".join(features)
		+ feature_note
	)

	var race_summary: String = str(race_metadata.get("summary", ""))
	var traits: Array = race_metadata.get("traits", [])
	# BONUS ABILITY DIBACA DARI DATA, SAMA DENGAN YANG DIPAKAI stat_builder
	var bonus_parts: Array = []
	var bonuses: Dictionary = race_metadata.get("ability_bonuses", {})
	for ability in bonuses:
		bonus_parts.append("+%d %s" % [bonuses[ability], str(ability).to_upper()])
	var race_note: String = "\nAbility bonus: " + ", ".join(bonus_parts)
	if race_metadata.has("ability_choice"):
		race_note += "\nExtra ability choices not available yet."
	race_note += "\nMost racial traits are not active yet."
	race_info.text = (
		selected_race_id.to_upper() + "\n\n"
		+ race_summary + "\n"
		+ ", ".join(traits)
		+ race_note
	)

	# ATTACK = BONUS d20, BUKAN DAMAGE. SRD TIDAK PUNYA DEFENSE
	var attack_text: String = "%+d" % int(player.get("attack_bonus", 0))
	if player.get("attack_disadvantage", false):
		attack_text += " (disadvantage: heavy weapon)"

	stats_info.text = (
		"CLASS: " + str(player.get("class", selected_class_id)) + "\n\n"
		+ "RACE: " + str(player.get("race", selected_race_id)) + "\n\n"
		+ "LEVEL: " + str(player.get("level", 1)) + "\n\n"
		+ "HP: " + str(player.get("hp", 0)) + "/" + str(player.get("max_hp", 0)) + "\n\n"
		+ "ATTACK BONUS: " + attack_text + "\n\n"
		+ "DAMAGE: " + str(player.get("damage", "-")) + "\n\n"
		+ "AC: " + str(player.get("ac", 0)) + "\n\n"
		+ "RANGE: " + str(player.get("attack_range", 0)) + "\n\n"
		+ "MOVEMENT: " + str(player.get("movement", 0))
	)

	for class_key in class_buttons.keys():
		class_buttons[class_key].modulate = (
			Color.WHITE if class_key == selected_class_id else Color(0.55, 0.55, 0.55)
		)
	for race_key in race_buttons.keys():
		race_buttons[race_key].modulate = (
			Color.WHITE if race_key == selected_race_id else Color(0.55, 0.55, 0.55)
		)

func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_GO_BACK_REQUEST:
		_on_back_pressed.call_deferred()


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/ui/main_menu.tscn")

func _on_confirm_pressed() -> void:
	GameManager.select_class(selected_class_id)
	GameManager.select_race(selected_race_id)
	GameManager.start_new_adventure()
	get_tree().change_scene_to_file("res://scenes/ui/prologue.tscn")

func _enable_touch_scroll(node: Node) -> void:
	if node is ScrollContainer:
		node.scroll_deadzone = 16
		_pass_touch_to_parent(node)
		return
	for child in node.get_children():
		_enable_touch_scroll(child)

func _pass_touch_to_parent(node: Node) -> void:
	for child in node.get_children():
		if child is Control and child.mouse_filter == Control.MOUSE_FILTER_STOP:
			child.mouse_filter = Control.MOUSE_FILTER_PASS
		_pass_touch_to_parent(child)
