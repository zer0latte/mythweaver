extends CanvasLayer

# ==================================================
# MYTHWEAVER - HUD PERTARUNGAN (combat_hud.gd)
#
# HUD dibangun lewat kode memakai node Control + Container,
# jadi tata letaknya diatur otomatis (tidak ada lagi tulisan
# yang saling menimpa karena koordinat pixel).
#
# HUD TIDAK berisi logika game. Ia hanya:
#   1. MENAMPILKAN data  -> update_state(state)
#   2. MEMANCARKAN sinyal ketika tombol ditekan -> command_pressed
# ==================================================

signal command_pressed(command: String)
# DADU d20 SUDAH SELESAI ATAU DI-SKIP (T-108)
signal dice_finished

const DiceD20 = preload("res://scripts/main/dice_d20.gd")
const Sfx = preload("res://scripts/main/sfx.gd")

const SIDE_W: float = 232.0 # lebar kolom kiri/kanan
const MARGIN: float = 16.0 # jarak dari tepi layar
const TICKER_W: float = 600.0
const BUTTON_H: float = 84.0 # target sentuh di HP

# TEMA RPG: KULIT GELAP + BINGKAI EMAS TUA
const COLOR_PANEL: Color = Color(0.085, 0.07, 0.055, 0.92) # sedikit tembus: peta terlihat
const COLOR_BORDER: Color = Color(0.56, 0.45, 0.25)
const COLOR_YELLOW: Color = Color(0.95, 0.80, 0.45)
const COLOR_PARCHMENT: Color = Color(0.93, 0.89, 0.79)
# DUA FONT (lisensi OFL, T-120):
# Cinzel Bold  = judul besar (nama peta, ronde, judul panel)
# Alegreya Bold = tombol, nama unit, chip (huruf kecil tetap jelas di HP)
const TITLE_FONT: FontFile = preload("res://assets/fonts/Cinzel-Bold.ttf")
const UI_FONT_FILE: FontFile = preload("res://assets/fonts/Alegreya-Bold.ttf")
# Alegreya dengan angka sejajar (lnum), dibuat di _ready()
var ui_font: FontVariation = FontVariation.new()

var last_state: Dictionary = {}

var map_label: Label
var turn_label: Label
var turn_chips: GridContainer
var chip_buttons: Dictionary = {} # id unit -> Button

var player_panel: PanelContainer
var player_title: Label
var player_hp_bar: ProgressBar
var player_hp_label: Label
var player_stats: Label

var context_panel: PanelContainer
var context_title: Label
var context_info: Label
var context_status: Label
var context_buttons: HBoxContainer
var confirm_button: Button
var cancel_button: Button

var enemy_panel: PanelContainer
var enemy_title: Label
var enemy_hp_bar: ProgressBar
var enemy_hp_label: Label
var enemy_stats: Label

var submenu_panel: PanelContainer
var submenu_title: Label
var action_list: VBoxContainer
var action_buttons: Dictionary = {} # id aksi -> Button
var bonus_label: Label
var bonus_list: VBoxContainer
var bonus_buttons: Dictionary = {} # id aksi -> Button

var command_grid: GridContainer
var move_button: Button
var action_button: Button
var bonus_button: Button
var end_turn_button: Button
var back_button: Button

var message_label: Label

var dice: DiceD20
var sfx: Sfx


func _ready() -> void:

	layer = 10

	# ANGKA HP DAN INITIATIVE SAMA TINGGI (HARUS SEBELUM build_ui)
	ui_font.base_font = UI_FONT_FILE
	ui_font.opentype_features = {
		TextServerManager.get_primary_interface().name_to_tag("lnum"): 1}

	sfx = Sfx.new()
	add_child(sfx)

	build_ui()

	# PALING AKHIR SUPAYA TAMPIL DI ATAS SEMUA PANEL HUD

	dice = DiceD20.new()
	add_child(dice)
	dice.dice_finished.connect(
		func() -> void:
			dice_finished.emit())


# ==================================================
# DADU d20 (HANYA UNTUK LEMPARAN PEMAIN)
# final_value = ANGKA DADU DARI GAME (1-20), TANPA BONUS
# ==================================================

func play_d20(final_value: int) -> void:

	dice.play_d20(final_value)


# ==================================================
# PEMBUATAN UI
# ==================================================

func build_ui() -> void:

	# AKAR TRANSPARAN (TIDAK MENAHAN KLIK KE PETA)

	var root: Control = Control.new()
	root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(root)

	# HUD v2: AREA DI TEPI LAYAR, PETA DI TENGAH TIDAK TERTUTUP

	var top_left: VBoxContainer = make_area(root, 0.0, 0.0, 24.0, 24.0, SIDE_W)
	var ticker: VBoxContainer = make_area(root, 0.5, 0.0, -TICKER_W * 0.5, 8.0, TICKER_W)
	var cards: VBoxContainer = make_area(root, 0.0, 1.0, MARGIN, -MARGIN, SIDE_W)
	var commands: VBoxContainer = make_area(root, 1.0, 1.0, -SIDE_W - MARGIN, -MARGIN, SIDE_W)

	# TOMBOL CENTER (KANAN ATAS)

	var top_right: VBoxContainer = make_area(root, 1.0, 0.0, -120.0 - MARGIN, 24.0, 120.0)
	top_right.add_child(make_button("CENTER", "center", Color(0.28, 0.28, 0.34), 64))

	# 1. NAMA PETA & LABEL GILIRAN

	map_label = make_label(22, COLOR_YELLOW)
	use_title_font(map_label, 22)
	map_label.add_theme_color_override("font_outline_color", Color.BLACK)
	map_label.add_theme_constant_override("outline_size", 6)
	top_left.add_child(map_label)

	turn_label = make_label(20, COLOR_PARCHMENT)
	use_title_font(turn_label, 24)
	turn_label.add_theme_color_override("font_outline_color", Color.BLACK)
	turn_label.add_theme_constant_override("outline_size", 6)
	top_left.add_child(turn_label)

	turn_chips = GridContainer.new()
	turn_chips.columns = 3
	turn_chips.add_theme_constant_override("h_separation", 4)
	turn_chips.add_theme_constant_override("v_separation", 4)
	top_left.add_child(turn_chips)

	# 2. PANEL PEMAIN

	player_panel = make_panel(COLOR_BORDER)
	cards.add_child(player_panel)

	var player_box: VBoxContainer = VBoxContainer.new()
	player_box.add_theme_constant_override("separation", 3)
	player_panel.add_child(player_box)

	player_title = make_label(18)
	use_ui_font(player_title, 21)
	player_box.add_child(player_title)

	var hp_row: HBoxContainer = HBoxContainer.new()
	hp_row.add_theme_constant_override("separation", 8)
	player_box.add_child(hp_row)

	player_hp_bar = make_bar(Color(0.2, 0.8, 0.3))
	hp_row.add_child(player_hp_bar)

	player_hp_label = make_label(16, Color(0.4, 1.0, 0.4))
	player_hp_label.autowrap_mode = TextServer.AUTOWRAP_OFF
	hp_row.add_child(player_hp_label)

	player_stats = make_label(14, Color(0.85, 0.85, 0.9))
	player_box.add_child(player_stats)

	# 3. PANEL KONTEKS (GERAK / SERANG)

	context_panel = make_panel(COLOR_BORDER)
	commands.add_child(context_panel) # tepat di atas tombol

	var context_box: VBoxContainer = VBoxContainer.new()
	context_box.add_theme_constant_override("separation", 3)
	context_panel.add_child(context_box)

	context_title = make_label(15, COLOR_YELLOW)
	use_title_font(context_title, 19)
	context_box.add_child(context_title)

	context_info = make_label(18)
	context_box.add_child(context_info)

	context_status = make_label(14, Color(0.75, 0.80, 0.90))
	context_box.add_child(context_status)

	context_buttons = HBoxContainer.new()
	context_buttons.add_theme_constant_override("separation", 8)
	context_box.add_child(context_buttons)

	confirm_button = make_button("CONFIRM", "confirm", Color(0.15, 0.50, 0.20), BUTTON_H)
	confirm_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	context_buttons.add_child(confirm_button)

	cancel_button = make_button("CANCEL", "cancel", Color(0.55, 0.18, 0.18), BUTTON_H)
	cancel_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	context_buttons.add_child(cancel_button)

	# 4. PANEL MUSUH

	enemy_panel = make_panel(Color(0.75, 0.30, 0.25))
	cards.add_child(enemy_panel)

	var enemy_box: VBoxContainer = VBoxContainer.new()
	enemy_box.add_theme_constant_override("separation", 3)
	enemy_panel.add_child(enemy_box)

	enemy_title = make_label(18, Color(1.0, 0.55, 0.45))
	use_ui_font(enemy_title, 21)
	enemy_box.add_child(make_close_row(enemy_title, "close_enemy"))

	var enemy_row: HBoxContainer = HBoxContainer.new()
	enemy_row.add_theme_constant_override("separation", 8)
	enemy_box.add_child(enemy_row)

	enemy_hp_bar = make_bar(Color(0.85, 0.25, 0.2))
	enemy_row.add_child(enemy_hp_bar)

	enemy_hp_label = make_label(16)
	enemy_hp_label.autowrap_mode = TextServer.AUTOWRAP_OFF
	enemy_row.add_child(enemy_hp_label)

	enemy_stats = make_label(14, Color(0.85, 0.85, 0.9))
	enemy_box.add_child(enemy_stats)

	# 5. SUBMENU (ACTION / BONUS ACTION)

	submenu_panel = make_panel(COLOR_YELLOW)
	commands.add_child(submenu_panel)

	var submenu_box: VBoxContainer = VBoxContainer.new()
	submenu_box.add_theme_constant_override("separation", 4)
	submenu_panel.add_child(submenu_box)

	submenu_title = make_label(15, COLOR_YELLOW)
	use_title_font(submenu_title, 19)
	submenu_box.add_child(make_close_row(submenu_title, "back"))

	action_list = VBoxContainer.new()
	action_list.add_theme_constant_override("separation", 4)
	submenu_box.add_child(action_list)

	bonus_list = VBoxContainer.new()
	bonus_list.add_theme_constant_override("separation", 4)
	submenu_box.add_child(bonus_list)

	bonus_label = make_label(14, Color(0.7, 0.7, 0.75))
	bonus_label.text = "No bonus actions available."
	submenu_box.add_child(bonus_label)

	# 6. PERINTAH UTAMA

	command_grid = GridContainer.new()
	command_grid.columns = 2
	command_grid.add_theme_constant_override("h_separation", 6)
	command_grid.add_theme_constant_override("v_separation", 6)
	commands.add_child(command_grid)

	move_button = make_button("MOVE", "move", Color(0.15, 0.35, 0.60), BUTTON_H)
	move_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	command_grid.add_child(move_button)

	action_button = make_button("ACTION", "action", Color(0.50, 0.20, 0.15), BUTTON_H)
	action_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	command_grid.add_child(action_button)

	bonus_button = make_button("BONUS\nACTION", "bonus", Color(0.45, 0.30, 0.55), BUTTON_H)
	bonus_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	command_grid.add_child(bonus_button)

	end_turn_button = make_button("END TURN", "end_turn", Color(0.16, 0.36, 0.60), BUTTON_H)
	end_turn_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	command_grid.add_child(end_turn_button)

	back_button = make_button("BACK", "back", Color(0.28, 0.28, 0.34), 64)
	commands.add_child(back_button)

	# 7. KOTAK PESAN

	var message_panel: PanelContainer = make_panel(COLOR_YELLOW)
	ticker.add_child(message_panel)

	message_label = make_label(20, COLOR_PARCHMENT)
	message_label.add_theme_color_override("font_outline_color", Color.BLACK)
	message_label.add_theme_constant_override("outline_size", 5)
	message_label.custom_minimum_size = Vector2(0, 52)
	message_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	message_panel.add_child(message_label)


# ==================================================
# PEMBANTU PEMBUATAN NODE
# ==================================================

func make_area(
		root: Control,
		anchor_x: float,
		anchor_y: float,
		x: float,
		y: float,
		width: float) -> VBoxContainer:

	var box: VBoxContainer = VBoxContainer.new()

	box.anchor_left = anchor_x
	box.anchor_right = anchor_x
	box.anchor_top = anchor_y
	box.anchor_bottom = anchor_y
	box.offset_left = x
	box.offset_right = x + width
	box.offset_top = y
	box.offset_bottom = y

	# AREA BAWAH TUMBUH KE ATAS

	if anchor_y > 0.5:
		box.grow_vertical = Control.GROW_DIRECTION_BEGIN

	box.add_theme_constant_override("separation", 8)
	box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(box)

	return box

func make_close_row(title: Label, command: String) -> HBoxContainer:

	var row: HBoxContainer = HBoxContainer.new()
	row.add_child(title)

	var close_button: Button = make_button("X", command, Color(0.55, 0.18, 0.18), 56)
	close_button.custom_minimum_size = Vector2(56, 56)
	row.add_child(close_button)

	return row

func make_panel(border: Color) -> PanelContainer:

	var panel: PanelContainer = PanelContainer.new()
	var style: StyleBoxFlat = make_box(COLOR_PANEL, border, 5)
	style.set_content_margin_all(10)

	panel.add_theme_stylebox_override("panel", style)

	return panel


func make_box(fill: Color, border: Color, shadow: int) -> StyleBoxFlat:

	var style: StyleBoxFlat = StyleBoxFlat.new()
	style.bg_color = fill
	style.border_color = border
	style.set_border_width_all(2)
	style.border_width_bottom = 4
	style.set_corner_radius_all(10)
	style.shadow_color = Color(0, 0, 0, 0.55)
	style.shadow_size = shadow
	style.set_content_margin_all(6)

	return style


func use_title_font(control: Control, font_size: int) -> void:

	control.add_theme_font_override("font", TITLE_FONT)
	control.add_theme_font_size_override("font_size", font_size)


func use_ui_font(control: Control, font_size: int) -> void:

	control.add_theme_font_override("font", ui_font)
	control.add_theme_font_size_override("font_size", font_size)


func make_label(font_size: int, color: Color = Color.WHITE) -> Label:

	var label: Label = Label.new()

	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE

	return label


func make_bar(fill_color: Color) -> ProgressBar:

	var bar: ProgressBar = ProgressBar.new()

	bar.show_percentage = false
	bar.custom_minimum_size = Vector2(0, 18)
	bar.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	bar.size_flags_vertical = Control.SIZE_SHRINK_CENTER

	var background: StyleBoxFlat = StyleBoxFlat.new()
	background.bg_color = Color(0.04, 0.03, 0.03)
	background.border_color = COLOR_BORDER
	background.set_border_width_all(2)
	background.set_corner_radius_all(6)

	var fill: StyleBoxFlat = StyleBoxFlat.new()
	fill.bg_color = fill_color
	fill.border_color = fill_color.lightened(0.35)
	fill.border_width_top = 3
	fill.set_corner_radius_all(6)

	bar.add_theme_stylebox_override("background", background)
	bar.add_theme_stylebox_override("fill", fill)

	return bar


func make_button(
		text: String,
		command: String,
		color: Color,
		height: float) -> Button:

	var button: Button = Button.new()

	button.text = text
	button.custom_minimum_size = Vector2(0, height)
	use_ui_font(button, 21)

	# TANPA FOKUS: Enter/Space tetap ditangani main.gd, bukan tombol

	button.focus_mode = Control.FOCUS_NONE

	for state in ["normal", "hover", "pressed", "disabled"]:

		var base: Color = color.darkened(0.30)
		var border: Color = COLOR_BORDER

		if state == "hover":
			base = color.darkened(0.15)
			border = COLOR_YELLOW
		elif state == "pressed":
			base = color.darkened(0.50)
			border = COLOR_YELLOW
		elif state == "disabled":
			base = Color(0.14, 0.13, 0.12)
			border = Color(0.30, 0.27, 0.22)

		base.a = 0.95
		button.add_theme_stylebox_override(state, make_box(base, border, 4))

	button.add_theme_color_override("font_color", COLOR_PARCHMENT)
	button.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.8))
	button.add_theme_constant_override("outline_size", 4)
	button.add_theme_color_override("font_disabled_color", Color(0.48, 0.45, 0.40))

	button.pressed.connect(
		func() -> void:
			sfx.play("button")
			command_pressed.emit(command))

	return button


# ==================================================
# TOMBOL SUBMENU (DARI DATA actions DAN bonus_actions)
# ==================================================

func update_action_buttons(list: VBoxContainer, buttons: Dictionary, actions: Array, color: Color) -> void:

	var ids: Array = []
	for action in actions:
		ids.append(str(action["id"]))

	# TOMBOL HANYA DIBUAT ULANG KALAU DAFTAR AKSINYA BERUBAH

	if ids != buttons.keys():
		for old_button in buttons.values():
			list.remove_child(old_button)
			old_button.queue_free()
		buttons.clear()

		for id in ids:
			var new_button: Button = make_button("", "ability:" + id, color, 72)
			new_button.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			list.add_child(new_button)
			buttons[id] = new_button

	for action in actions:
		var button: Button = buttons[str(action["id"])]
		var reason: String = str(action.get("reason", ""))
		button.text = tr(str(action["name"]))
		if reason != "":
			button.text += "\n(%s)" % tr(reason)
		button.disabled = not action.get("enabled", false)


# ==================================================
# CHIP TURN ORDER (T-047, spesifikasi T-027 bagian 5)
# ==================================================

const MAX_CHIPS: int = 5


func update_turn_chips(order: Array) -> void:

	# MAKSIMAL 5; JENDELA DIGESER SUPAYA UNIT AKTIF SELALU TERLIHAT

	var active_at: int = 0
	for i in order.size():
		if order[i]["active"]:
			active_at = i
	var first: int = clampi(active_at - MAX_CHIPS + 1, 0, maxi(order.size() - MAX_CHIPS, 0))
	var shown: Array = order.slice(first, first + MAX_CHIPS)
	var hidden: int = order.size() - shown.size()

	var ids: Array = []
	for unit in shown:
		ids.append(str(unit["id"]))
	if hidden > 0:
		ids.append("+")

	if ids != chip_buttons.keys():
		for old_chip in chip_buttons.values():
			turn_chips.remove_child(old_chip)
			old_chip.queue_free()
		chip_buttons.clear()

		for id in ids:
			var color: Color = Color(0.28, 0.28, 0.34)
			for unit in shown:
				if str(unit["id"]) == id:
					# player biru, ally hijau, enemy merah
					match unit["side"]:
						"player":
							color = Color(0.16, 0.36, 0.60)
						"ally":
							color = Color(0.18, 0.42, 0.24)
						_:
							color = Color(0.55, 0.18, 0.16)
			var chip: Button = make_button("", "" if id == "+" else "focus:" + id, color, 88)
			chip.size_flags_vertical = Control.SIZE_SHRINK_CENTER
			turn_chips.add_child(chip)
			chip_buttons[id] = chip

	for unit in shown:
		var chip: Button = chip_buttons[str(unit["id"])]
		var initials: String = ""
		for word in str(unit["name"]).split(" ", false):
			initials += word.left(1)
		chip.text = "%s\n%d" % [initials, unit["initiative"]]
		style_chip(chip, unit["active"])

	if hidden > 0:
		chip_buttons["+"].text = "+%d" % hidden
		chip_buttons["+"].disabled = true


# AKTIF = LEBIH BESAR DENGAN BINGKAI ANTIQUE GOLD

func style_chip(chip: Button, active: bool) -> void:

	chip.custom_minimum_size = Vector2(80, 96) if active else Vector2(72, 88)

	for state in ["normal", "hover", "pressed"]:
		var style: StyleBoxFlat = chip.get_theme_stylebox(state).duplicate()
		style.set_border_width_all(4 if active else 2)
		style.border_color = Color(1.0, 0.86, 0.52) if active else COLOR_BORDER
		chip.add_theme_stylebox_override(state, style)


# ==================================================
# MENAMPILKAN DATA (DIPANGGIL main.gd SETIAP FRAME)
# ==================================================

func update_state(state: Dictionary) -> void:

	# HANYA UPDATE KALAU ADA YANG BERUBAH

	if state == last_state:
		return

	last_state = state.duplicate(true)

	var in_player_phase: bool = state.get("commands_visible", false)

	# NAMA PETA & GILIRAN

	map_label.text = state.get("map_name", "")
	var turn_order: Array = state.get("turn_order", [])
	turn_label.text = state.get("turn_text", "") if turn_order.is_empty() \
		else "ROUND %d" % state.get("round", 1)
	update_turn_chips(turn_order)

	# PEMAIN

	player_panel.visible = state.get("player_visible", false)
	player_title.text = state.get("player_title", "")
	player_hp_bar.max_value = maxf(1.0, float(state.get("player_max_hp", 1)))
	player_hp_bar.value = float(state.get("player_hp", 0))
	player_hp_label.text = "HP %d/%d" % [
		state.get("player_hp", 0),
		state.get("player_max_hp", 0)]
	player_stats.text = state.get("player_stats", "")

	# KONTEKS

	context_panel.visible = in_player_phase and state.get("menu", "") != "action"
	context_title.text = state.get("context_title", "")
	context_info.text = state.get("context_info", "")
	context_info.add_theme_color_override(
		"font_color",
		state.get("context_color", Color.WHITE))
	context_status.text = state.get("status_line", "")

	context_buttons.visible = state.get("show_context_buttons", false)
	confirm_button.text = state.get("confirm_text", "CONFIRM")
	confirm_button.disabled = not state.get("confirm_enabled", true)

	# MUSUH

	enemy_panel.visible = state.get("enemy_visible", false)
	# TANPA AWALAN "ENEMY: " SUPAYA NAMA PANJANG MUAT SATU BARIS
	enemy_title.text = str(state.get("enemy_title", "")).trim_prefix("ENEMY: ")
	enemy_hp_bar.max_value = maxf(1.0, float(state.get("enemy_max_hp", 1)))
	enemy_hp_bar.value = float(state.get("enemy_hp", 0))
	enemy_hp_label.text = "HP %d/%d" % [
		state.get("enemy_hp", 0),
		state.get("enemy_max_hp", 0)]
	enemy_stats.text = state.get("enemy_stats", "")

	# SUBMENU

	var menu: String = state.get("menu", "")

	submenu_panel.visible = in_player_phase and menu != ""
	submenu_title.text = "ACTION" if menu == "action" else "BONUS ACTION"
	update_action_buttons(action_list, action_buttons,
		state.get("actions", []), Color(0.50, 0.20, 0.15))
	action_list.visible = menu == "action"
	var bonus_actions: Array = state.get("bonus_actions", [])
	update_action_buttons(bonus_list, bonus_buttons,
		bonus_actions, Color(0.45, 0.30, 0.55))
	bonus_list.visible = menu == "bonus"
	bonus_label.visible = menu == "bonus" and bonus_actions.is_empty()

	# PERINTAH

	command_grid.visible = in_player_phase
	move_button.disabled = not state.get("move_enabled", true)
	action_button.disabled = not state.get("action_enabled", true)
	end_turn_button.disabled = not in_player_phase

	back_button.visible = in_player_phase and state.get("back_visible", false)

	# PESAN

	show_message(str(state.get("message", "")))


# PESAN BARU BERKEDIP DAN DIBERI WARNA SESUAI HASIL
func show_message(text: String) -> void:

	message_label.get_parent().visible = text != ""
	if text == message_label.text:
		return
	message_label.text = text

	var upper: String = text.to_upper()
	var color: Color = COLOR_PARCHMENT
	if upper.contains("MISS"):
		color = Color(0.72, 0.76, 0.82)
	elif upper.contains("CRITICAL") or upper.contains("HIT") or upper.contains("DAMAGE"):
		color = Color(1.0, 0.72, 0.35)
	elif upper.contains("HEAL"):
		color = Color(0.56, 0.90, 0.54)
	message_label.add_theme_color_override("font_color", color)

	var panel: Control = message_label.get_parent()
	panel.modulate = Color(1.7, 1.5, 1.1)
	create_tween().tween_property(panel, "modulate", Color.WHITE, 0.45)
