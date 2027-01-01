
extends Control

# ==================================================
# MYTHWEAVER
# MAIN MENU - PROTOTYPE 1.0 (T-052)
# GODOT 4.8
# ==================================================

const AdventureData = preload("res://scripts/data/adventure_database.gd")

const CHARACTER_SCENE: String = "res://scenes/ui/character_select.tscn"
const CREDITS_SCENE: String = "res://scenes/ui/credits.tscn"
const STORY_SCENE: String = "res://scenes/ui/prologue.tscn"
const HowToPlay = preload("res://scripts/main/how_to_play.gd")
const GOLD := Color(0.79, 0.66, 0.40)
const PARCHMENT := Color(0.91, 0.88, 0.80)
const MUTED := Color(0.66, 0.69, 0.64)
const PANEL := Color(0.12, 0.15, 0.145, 0.95)

# ---------- TEMA FANTASI (T-133), senada HUD. Dipakai juga character_select ----------
const TITLE_FONT: FontFile = preload("res://assets/fonts/Cinzel-Bold.ttf")
const BODY_FONT: FontFile = preload("res://assets/fonts/Alegreya-Bold.ttf")
const FRAME_GOLD := Color("c9a867")
const FILL := Color(0.085, 0.07, 0.055, 0.93)
const PRIMARY_FILL := Color(0.24, 0.10, 0.08, 0.96)


static func frame_box(fill: Color, border: Color, width: int = 2, radius: int = 10) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = fill
	style.border_color = border
	style.set_border_width_all(width)
	style.set_corner_radius_all(radius)
	style.shadow_color = Color(0, 0, 0, 0.55)
	style.shadow_size = 5
	style.set_content_margin_all(8)
	return style


static func fantasy_theme() -> Theme:
	var theme := Theme.new()
	theme.default_font = BODY_FONT
	var boxes := {"normal": frame_box(FILL, FRAME_GOLD.darkened(0.25)),
		"hover": frame_box(FILL.lightened(0.08), Color("f2cf7a")),
		"pressed": frame_box(Color(0.22, 0.17, 0.09, 0.97), Color("f2cf7a"), 3),
		"disabled": frame_box(Color(FILL, 0.75), Color(FRAME_GOLD, 0.25)),
		"focus": StyleBoxEmpty.new()}
	for state in boxes:
		theme.set_stylebox(state, "Button", boxes[state])
	theme.set_color("font_color", "Button", Color(0.93, 0.89, 0.78))
	theme.set_color("font_hover_color", "Button", Color("ffe2a0"))
	theme.set_color("font_pressed_color", "Button", Color("ffe2a0"))
	theme.set_color("font_disabled_color", "Button", Color(0.93, 0.89, 0.78, 0.35))
	theme.set_stylebox("panel", "PanelContainer", frame_box(FILL, FRAME_GOLD, 3, 14))
	theme.set_stylebox("normal", "LineEdit", frame_box(FILL, FRAME_GOLD.darkened(0.25)))
	theme.set_stylebox("focus", "LineEdit", frame_box(Color.TRANSPARENT, Color("f2cf7a"), 3))
	return theme


# Permata di empat sudut, seperti bingkai bubble dan kartu HUD.
static func add_gems(control: Control) -> void:
	control.draw.connect(func():
		var area: Vector2 = control.size
		for corner in [Vector2.ZERO, Vector2(area.x, 0), Vector2(0, area.y), area]:
			var at: Vector2 = corner.clamp(Vector2(3, 3), area - Vector2(3, 3))
			control.draw_colored_polygon(PackedVector2Array([at + Vector2(0, -7),
				at + Vector2(7, 0), at + Vector2(0, 7), at + Vector2(-7, 0)]), FRAME_GOLD))

var continue_button: Button # null bila tidak ada save
var start_button: Button
var how_to_button: Button
var settings_button: Button
var credits_button: Button
var exit_button: Button
var next_button: Button

# Enam tombol harus muat di tinggi 720.
const MENU_BUTTON := Vector2(360, 76)

var menu_view: Control
var overlay: Control # Choose Adventure atau Settings; null = menu utama
var selected_adventure: String = ""


func _ready() -> void:
	# Back Android ditangani sendiri: menu utama = tanya keluar; layar lain = kembali.
	get_tree().quit_on_go_back = false
	theme = fantasy_theme()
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
	column.add_theme_constant_override("separation", 10)
	menu_view.add_child(column)

	var title := make_label(column, "MYTHWEAVER", 58, Color("f2cf7a"))
	title.add_theme_color_override("font_outline_color", Color.BLACK)
	title.add_theme_constant_override("outline_size", 8)
	make_label(column, tr("Weave Your Own Legend"), 24, PARCHMENT)
	if GameManager.has_save():
		continue_button = make_button(column, tr("CONTINUE"), _on_continue_pressed, MENU_BUTTON)
	start_button = make_button(column, tr("START ADVENTURE"), open_adventures, MENU_BUTTON)
	how_to_button = make_button(column, tr("HOW TO PLAY"), open_how_to_play, MENU_BUTTON)
	settings_button = make_button(column, tr("SETTINGS"), open_settings, MENU_BUTTON)
	credits_button = make_button(column, tr("CREDITS"), _on_credits_pressed, MENU_BUTTON)
	exit_button = make_button(column, tr("EXIT GAME"), _on_exit_pressed, MENU_BUTTON)

	# Tombol utama (lanjut / mulai) berwarna merah tua seperti papan nama.
	var primary: Button = continue_button if continue_button != null else start_button
	primary.add_theme_stylebox_override("normal", frame_box(PRIMARY_FILL, FRAME_GOLD, 3))
	add_gems(primary)

	var version := make_label(menu_view, "v%s" % ProjectSettings.get_setting("application/config/version", "0.6"), 18, MUTED)
	version.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_RIGHT, Control.PRESET_MODE_MINSIZE, 24)


# ---------- CONTINUE ----------

# Selalu lewat prologue: scene combat dialihkan ke main.tscn dari sana.
func _on_continue_pressed() -> void:
	if not GameManager.load_game():
		continue_button.hide() # save rusak atau sudah hilang
		return
	if get_tree().change_scene_to_file(STORY_SCENE) != OK:
		push_error("FAILED TO LOAD STORY SCENE")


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
	var card := make_button(list, "", Callable(), Vector2(0, 140))
	card.name = data["id"]
	card.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	card.toggle_mode = true
	card.button_group = group
	card.disabled = not data["available"]
	card.mouse_filter = Control.MOUSE_FILTER_PASS
	fill_card(card, data)

	var style := StyleBoxFlat.new()
	style.bg_color = FILL
	style.border_color = Color(GOLD, 0.45)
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


# Isi kartu: judul besar, baris tag/kesulitan/level, ringkasan rata kiri.
func fill_card(card: Button, data: Dictionary) -> void:
	var margin := MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_TOP_WIDE)
	margin.mouse_filter = Control.MOUSE_FILTER_IGNORE
	for side in ["left", "right", "top", "bottom"]:
		margin.add_theme_constant_override("margin_" + side, 24)
	if not data["available"]:
		margin.modulate.a = 0.45
	card.add_child(margin)
	var box := VBoxContainer.new()
	box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.add_theme_constant_override("separation", 8)
	margin.add_child(box)

	wrap_text(make_label(box, tr(data.get("title", "")), 34, GOLD))

	var info := HFlowContainer.new()
	info.mouse_filter = Control.MOUSE_FILTER_IGNORE
	info.add_theme_constant_override("h_separation", 24)
	for item in [["tag", GOLD], ["difficulty", Color(0.55, 0.82, 0.52)], ["levels", Color(0.53, 0.74, 0.92)]]:
		var value := str(data.get(item[0], ""))
		if value != "":
			make_label(info, tr(value), 22, item[1]).name = item[0]
	if info.get_child_count() > 0:
		box.add_child(info)
	else:
		info.free()

	var summary := str(data.get("summary", ""))
	if summary != "":
		wrap_text(make_label(box, tr(summary), 22, PARCHMENT))

	# Button tidak ikut tinggi anaknya, jadi tinggi kartu diatur dari isi.
	margin.minimum_size_changed.connect(func():
		card.custom_minimum_size.y = maxf(140.0, margin.get_combined_minimum_size().y))


func wrap_text(label: Label) -> void:
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART


func _on_next_pressed() -> void:
	if selected_adventure == "":
		return
	if get_tree().change_scene_to_file(CHARACTER_SCENE) != OK:
		push_error("FAILED TO LOAD CHARACTER SELECTION")


# ---------- HOW TO PLAY ----------

func open_how_to_play() -> void:
	var page := open_overlay()
	make_label(page, tr("How to Play"), 40, GOLD).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	page.add_child(HowToPlay.new())
	make_button(page, tr("BACK"), close_overlay, Vector2(240, 76))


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


func go_back() -> void:
	if overlay != null:
		close_overlay()
	else:
		open_exit_confirm()


func open_exit_confirm() -> void:
	var page := open_overlay()
	page.alignment = BoxContainer.ALIGNMENT_CENTER
	var question := make_label(page, tr("Exit Mythweaver?"), 34, Color("c9a867"))
	question.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	make_button(page, tr("STAY"), close_overlay)
	make_button(page, tr("EXIT"), _on_exit_pressed)


func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_GO_BACK_REQUEST:
		go_back.call_deferred()


# ---------- LAIN-LAIN ----------

func make_label(parent: Node, text: String, font_size: int, color: Color) -> Label:
	var label := Label.new()
	label.text = text
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	if font_size >= 34:
		label.add_theme_font_override("font", TITLE_FONT)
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
