
extends Control

var story_title: Label
var story_text: Label
var continue_button: Button


func _ready() -> void:
	get_tree().quit_on_go_back = false
	build_interface()


func build_interface() -> void:
	var background_scene = preload(
		"res://addons/mythweaver_ui/mythweaver_background.tscn"
	)

	var background = background_scene.instantiate()
	add_child(background)

	var main_container = VBoxContainer.new()
	main_container.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	main_container.offset_left = 40
	main_container.offset_top = 25
	main_container.offset_right = -40
	main_container.offset_bottom = -25
	main_container.add_theme_constant_override("separation", 18)
	add_child(main_container)

	var heading = Label.new()
	heading.text = "MYTHWEAVER"
	heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	heading.add_theme_font_size_override("font_size", 30)
	main_container.add_child(heading)

	var subtitle = Label.new()
	subtitle.text = "CHAPTER I — THE CALLING"
	subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	subtitle.add_theme_font_size_override("font_size", 16)
	main_container.add_child(subtitle)

	var content_container = HBoxContainer.new()
	content_container.size_flags_vertical = Control.SIZE_EXPAND_FILL
	content_container.add_theme_constant_override("separation", 20)
	main_container.add_child(content_container)

	var illustration_panel = PanelContainer.new()
	illustration_panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	illustration_panel.size_flags_vertical = Control.SIZE_EXPAND_FILL
	content_container.add_child(illustration_panel)

	var illustration = Label.new()
	illustration.text = "THE LOST KINGDOM\n\n[ PROLOGUE ART ]"
	illustration.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	illustration.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	illustration.add_theme_font_size_override("font_size", 22)
	illustration_panel.add_child(illustration)

	var story_panel = PanelContainer.new()
	story_panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	story_panel.size_flags_vertical = Control.SIZE_EXPAND_FILL
	content_container.add_child(story_panel)

	var story_container = VBoxContainer.new()
	story_container.add_theme_constant_override("separation", 14)
	story_panel.add_child(story_container)

	story_title = Label.new()
	story_title.text = "A WORLD ON THE EDGE"
	story_title.add_theme_font_size_override("font_size", 22)
	story_container.add_child(story_title)

	story_text = Label.new()
	story_text.text = "For centuries, the kingdom of Eldoria lived in peace.\n\nBut beneath its ancient ruins, something has awakened.\n\nVillages have fallen silent. Travelers have vanished. Strange creatures now roam the roads.\n\nA new legend is about to begin. And its fate rests in your hands."
	story_text.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	story_text.size_flags_vertical = Control.SIZE_EXPAND_FILL
	story_container.add_child(story_text)

	continue_button = Button.new()
	continue_button.text = "CONTINUE"
	continue_button.custom_minimum_size = Vector2(0, 48)
	continue_button.pressed.connect(_on_continue_pressed)
	main_container.add_child(continue_button)


func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_GO_BACK_REQUEST:
		_on_back_pressed.call_deferred()


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/ui/character_select.tscn")


func _on_continue_pressed() -> void:
	var result = get_tree().change_scene_to_file(
		"res://scenes/main/main.tscn"
	)

	if result != OK:
		push_error("FAILED TO LOAD DUNGEON")
