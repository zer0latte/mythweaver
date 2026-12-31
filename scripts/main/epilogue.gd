extends Control

# Layar penutup tutorial (T-135): teks penutup -> simpan hero? -> tujuan berikutnya.
# Data karakter baru direset saat meninggalkan layar ini.

const MainMenu = preload("res://scripts/main/main_menu.gd") # tema bersama
const BACKGROUND: String = "res://assets/art/environments/ashford_keep/illustration_ashford_06_ending.png"
const MENU_SCENE: String = "res://scenes/ui/main_menu.tscn"
const GOLD := Color("f2cf7a")
const CLOSING_TEXT: String = "The lantern of Ashford burns again, and the village sleeps.\n\nBut someone taught the goblins to wait for the dark, and the floor beneath the keep has not finished trembling.\n\nThis is only the first thread of your legend."

enum Step { CLOSING, SAVE_HERO, NEXT }

var step: int = Step.CLOSING
var leaving: bool = false
var hero_note: String = ""
var title: Label
var body: Label
var buttons: HBoxContainer
var panel: PanelContainer


func _ready() -> void:
	get_tree().quit_on_go_back = false
	theme = MainMenu.fantasy_theme()

	var art := TextureRect.new()
	if ResourceLoader.exists(BACKGROUND):
		art.texture = load(BACKGROUND)
	art.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	art.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	art.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	art.modulate = Color(0.55, 0.55, 0.6)
	add_child(art)

	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(center)
	panel = PanelContainer.new()
	panel.custom_minimum_size.x = 820
	center.add_child(panel)
	MainMenu.add_gems(panel)

	var margin := MarginContainer.new()
	for side in ["left", "right", "top", "bottom"]:
		margin.add_theme_constant_override("margin_" + side, 24)
	panel.add_child(margin)
	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 24)
	margin.add_child(column)

	title = make_label(column, 40, GOLD)
	title.add_theme_font_override("font", MainMenu.TITLE_FONT)
	body = make_label(column, 26, Color(0.93, 0.89, 0.78))
	buttons = HBoxContainer.new()
	buttons.alignment = BoxContainer.ALIGNMENT_CENTER
	buttons.add_theme_constant_override("separation", 24)
	column.add_child(buttons)
	show_step(Step.CLOSING)


func make_label(parent: Node, font_size: int, color: Color) -> Label:
	var label := Label.new()
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	parent.add_child(label)
	return label


func make_button(text: String, action: Callable) -> void:
	var button := Button.new()
	button.text = text
	button.custom_minimum_size = Vector2(300, 88)
	button.add_theme_font_size_override("font_size", 24)
	button.pressed.connect(action, CONNECT_DEFERRED)
	buttons.add_child(button)


func show_step(next_step: int) -> void:
	step = next_step
	for child in buttons.get_children():
		buttons.remove_child(child)
		child.queue_free()

	match step:
		Step.CLOSING:
			title.text = tr("The Lantern Burns Again")
			body.text = tr(CLOSING_TEXT)
			make_button(tr("CONTINUE"), _on_continue_pressed)
		Step.SAVE_HERO:
			title.text = tr("Save Your Hero?")
			body.text = hero_line() + ("\n" + hero_note if hero_note != "" else "")
			make_button(tr("YES"), save_hero)
			make_button(tr("NO"), show_step.bind(Step.NEXT))
		Step.NEXT:
			title.text = tr("Tutorial Complete")
			body.text = hero_note if hero_note != "" else tr("Where to next?")
			make_button(tr("CHOOSE ADVENTURE"), choose_adventure)
			make_button(tr("MAIN MENU"), go_to_menu)

	panel.modulate.a = 0.0
	panel.create_tween().tween_property(panel, "modulate:a", 1.0, 0.25)


func hero_line() -> String:
	var hero_name: String = str(GameManager.character.get("name", "")).strip_edges()
	var line: String = "%s %s, %s %d" % [tr(GameManager.selected_race),
		tr(GameManager.selected_class), tr("level"), GameManager.character_level]
	return line if hero_name == "" else hero_name + "\n" + line


# Tombol utama. Di pertanyaan simpan, bawaannya "tidak".
func _on_continue_pressed() -> void:
	match step:
		Step.CLOSING:
			show_step(Step.SAVE_HERO)
		Step.SAVE_HERO:
			show_step(Step.NEXT)
		Step.NEXT:
			go_to_menu()


func save_hero() -> void:
	if step != Step.SAVE_HERO: # tap ganda tidak menyimpan dua kali
		return
	if GameManager.save_hero():
		hero_note = tr("Your hero has been saved.")
		show_step(Step.NEXT)
	else:
		hero_note = tr("Could not save your hero.")
		show_step(Step.SAVE_HERO)


func go_to_menu() -> void:
	if leaving:
		return
	leaving = true
	GameManager.reset_game()
	get_tree().change_scene_to_file.call_deferred(MENU_SCENE)


# Main menu dibuka, lalu langsung ke daftar adventure.
func choose_adventure() -> void:
	if leaving:
		return
	var tree := get_tree()
	tree.scene_changed.connect(func(): tree.current_scene.open_adventures(), CONNECT_ONE_SHOT)
	go_to_menu()


func _notification(what: int) -> void:
	if what != NOTIFICATION_WM_GO_BACK_REQUEST:
		return
	if step == Step.SAVE_HERO:
		show_step(Step.CLOSING)
	elif step == Step.NEXT:
		go_to_menu()
