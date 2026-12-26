extends Control

# ==================================================
# MYTHWEAVER - LAYAR NARASI + SKILL CHECK (T-073)
# Scene dan naskah dari adventure_database.gd.
# Scene aktif = GameManager.adventure_scene_id.
# Selesai: id = next; combat -> main.tscn, selain itu tetap di layar ini.
# ==================================================

const AdventureData = preload("res://scripts/data/adventure_database.gd")

const ADVENTURE: String = "ashford_lantern"
const MAIN_SCENE: String = "res://scenes/main/main.tscn"
const MENU_SCENE: String = "res://scenes/ui/main_menu.tscn"
const CHARACTER_SCENE: String = "res://scenes/ui/character_select.tscn"
const ART: String = "res://assets/art/environments/ashford_keep/illustration_ashford_%s.png"
const ILLUSTRATIONS: Dictionary = {"S2": "01_prologue", "S3": "02_gate", "S4": "03_courtyard", "S5": "04_campfire",
	"S5B": "05_lantern_lit", "S6": "06_ending"}
const SPEAKER_PORTRAITS: Dictionary = {
	"Maren": "res://assets/art/characters/npcs/portrait_npc_warden_maren_01.png"}
const GOLD := Color(0.90, 0.78, 0.53)

var scene_id: String = ""
var lines: Array = []
var line_index: int = 0
var check_result: Dictionary = {}

var illustration: TextureRect
var portrait: TextureRect
var speaker_label: Label
var story_text: Label
var info_label: Label
var continue_button: Button
var leave_overlay: Control


func _ready() -> void:
	get_tree().quit_on_go_back = false
	build_interface()
	# start_new_adventure() mengosongkan id: berarti mulai dari scene pertama.
	if GameManager.adventure_scene_id == "":
		GameManager.adventure_scene_id = AdventureData.START_SCENE[ADVENTURE]
	open_scene(GameManager.adventure_scene_id)


# ---------- SCENE ----------

func scene_data() -> Dictionary:
	return AdventureData.SCENES[ADVENTURE].get(scene_id, {})


func open_scene(id: String) -> void:
	scene_id = id
	line_index = 0
	check_result = {}
	var data := scene_data()

	if data.is_empty():
		push_error("Scene adventure tidak dikenal: " + id)
		return_to_menu()
		return
	if data["type"] == "combat":
		get_tree().change_scene_to_file.call_deferred(MAIN_SCENE)
		return

	lines = data["lines"]
	info_label.text = ""

	if data["type"] == "rest":
		if data.has("level_up_to"):
			GameManager.level_up_to(data["level_up_to"])
		if data.get("long_rest", false):
			GameManager.long_rest()
		var player: Dictionary = GameManager.get_player_data()
		info_label.text = "%s\n%s %d    HP %d/%d" % [tr("Long rest complete."),
			tr("Level"), player["level"], player["hp"], player["max_hp"]]

	var art: String = ART % ILLUSTRATIONS.get(id, "")
	illustration.texture = load(art) if ResourceLoader.exists(art) else null
	illustration.visible = illustration.texture != null
	show_line()


func show_line() -> void:
	var line_id: String = lines[line_index]
	var line: Dictionary = AdventureData.LINES[line_id]
	# ID naskah = kunci terjemahan; tanpa terjemahan pakai teks Inggris.
	var text: String = tr(line_id)
	story_text.text = line["text"] if text == line_id else text

	var speaker: String = line["speaker"]
	speaker_label.text = tr(speaker)
	speaker_label.visible = speaker != ""
	portrait.texture = load(SPEAKER_PORTRAITS[speaker]) if SPEAKER_PORTRAITS.has(speaker) else null
	portrait.visible = portrait.texture != null
	update_button()


func waiting_for_check() -> bool:
	return scene_data()["type"] == "skill_check" and check_result.is_empty() \
		and line_index == lines.size() - 1


func update_button() -> void:
	if waiting_for_check():
		var data := scene_data()
		continue_button.text = "%s CHECK (DC %d)" % [tr(data["skill"]).to_upper(), data["dc"]]
	else:
		continue_button.text = tr("CONTINUE")


func roll_check() -> void:
	var data := scene_data()
	check_result = GameManager.skill_check(data["skill"], data["dc"])
	var branch: Dictionary = data["success"] if check_result["success"] else data["failure"]
	GameManager.player_first = branch["player_first"]
	info_label.text = "d20: %d  %+d  =  %d  vs DC %d\n%s" % [check_result["chosen"], check_result["bonus"],
		check_result["total"], check_result["dc"], tr("SUCCESS") if check_result["success"] else tr("FAILURE")]
	lines = branch["lines"]
	line_index = 0
	show_line()


func _on_continue_pressed() -> void:
	if waiting_for_check():
		roll_check()
	elif line_index < lines.size() - 1:
		line_index += 1
		show_line()
	else:
		finish_scene()


func finish_scene() -> void:
	var next: String = scene_data()["next"]
	if next == "":
		return_to_menu()
		return
	continue_button.disabled = AdventureData.SCENES[ADVENTURE][next]["type"] == "combat"
	GameManager.adventure_scene_id = next
	open_scene(next)


func return_to_menu() -> void:
	GameManager.reset_game()
	get_tree().change_scene_to_file.call_deferred(MENU_SCENE)


# ---------- BACK ----------

# Back = baris sebelumnya. Di awal adventure kembali ke buat karakter.
# Di tengah adventure minta konfirmasi; hasil dadu tidak bisa diulang.
func _on_back_pressed() -> void:
	if leave_overlay != null:
		close_overlay()
	elif line_index > 0:
		line_index -= 1
		show_line()
	elif scene_id == AdventureData.START_SCENE[ADVENTURE]:
		get_tree().change_scene_to_file(CHARACTER_SCENE)
	else:
		open_overlay()


func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_GO_BACK_REQUEST:
		_on_back_pressed.call_deferred()


func open_overlay() -> void:
	leave_overlay = ColorRect.new()
	leave_overlay.color = Color(0, 0, 0, 0.85)
	leave_overlay.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(leave_overlay)
	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	leave_overlay.add_child(center)
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 24)
	center.add_child(box)
	box.add_child(make_label(tr("Return to main menu? Progress will be lost."), 26, GOLD))
	box.add_child(make_button(tr("STAY"), close_overlay))
	box.add_child(make_button(tr("LEAVE"), return_to_menu))


func close_overlay() -> void:
	leave_overlay.queue_free()
	leave_overlay = null


# ---------- TAMPILAN ----------

func build_interface() -> void:
	add_child(load("res://addons/mythweaver_ui/mythweaver_background.tscn").instantiate())

	var margin := MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	for side in ["left", "right"]:
		margin.add_theme_constant_override("margin_" + side, 32)
	for side in ["top", "bottom"]:
		margin.add_theme_constant_override("margin_" + side, 20)
	add_child(margin)

	var layout := VBoxContainer.new()
	layout.add_theme_constant_override("separation", 14)
	margin.add_child(layout)

	var title := make_label(tr(AdventureData.ADVENTURES[0]["title"]), 28, GOLD)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	layout.add_child(title)

	var middle := HBoxContainer.new()
	middle.size_flags_vertical = Control.SIZE_EXPAND_FILL
	middle.add_theme_constant_override("separation", 20)
	layout.add_child(middle)

	illustration = make_picture()
	illustration.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	illustration.size_flags_stretch_ratio = 1.4
	middle.add_child(illustration)

	var panel := PanelContainer.new()
	panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	middle.add_child(panel)

	var story := VBoxContainer.new()
	story.alignment = BoxContainer.ALIGNMENT_CENTER
	story.add_theme_constant_override("separation", 14)
	panel.add_child(story)

	portrait = make_picture()
	portrait.custom_minimum_size = Vector2(0, 250)
	story.add_child(portrait)

	speaker_label = make_label("", 26, GOLD)
	story.add_child(speaker_label)
	story_text = make_label("", 24, Color(0.90, 0.90, 0.90))
	story.add_child(story_text)
	info_label = make_label("", 24, GOLD)
	story.add_child(info_label)

	continue_button = make_button("", _on_continue_pressed)
	layout.add_child(continue_button)


func make_picture() -> TextureRect:
	var picture := TextureRect.new()
	picture.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	picture.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	return picture


func make_label(text: String, font_size: int, color: Color) -> Label:
	var label := Label.new()
	label.text = text
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.custom_minimum_size.x = 440
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	return label


func make_button(text: String, action: Callable) -> Button:
	var button := Button.new()
	button.text = text
	button.custom_minimum_size = Vector2(320, 88)
	button.add_theme_font_size_override("font_size", 24)
	button.pressed.connect(action, CONNECT_DEFERRED)
	return button
