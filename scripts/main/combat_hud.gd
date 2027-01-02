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
const SpellData = preload("res://scripts/data/spell_database.gd")
const ItemData = preload("res://scripts/data/item_database.gd")

# AKSI SELAIN SPELL: [JUDUL, PENJELASAN]. ID TANPA ENTRI = TANPA TOMBOL INFO
const ACTION_INFO: Dictionary = {
	"attack": ["Attack", "Attack with your weapon: d20 + attack bonus vs the target's AC."],
	"dash": ["Dash", "Gain extra movement this turn, equal to your speed."],
	"disengage": ["Disengage", "Your movement this turn does not provoke opportunity attacks."],
	"spells": ["Spells", "Open your spell list. Spells of level 1 or higher use a spell slot; cantrips are free."],
	"second_wind": ["Second Wind", "Bonus action. Recover some of your own HP. Usable once per fight."],
	"rage": ["Rage", "Bonus action. Your weapon attacks deal extra damage and damage from enemy weapons is halved. Ends early if you neither attack nor take damage."],
	"unarmed_strike": ["Unarmed Strike", "Bonus action after attacking. Strike once more without a weapon."],
	"reckless": ["Reckless Attack", "Free. Your melee attacks this turn have advantage, but attacks against you also have advantage until your next turn."],
	"action_surge": ["Action Surge", "Free. Take one more action this turn. Usable once per fight."],
	"flurry": ["Flurry of Blows", "Bonus action after attacking, 1 ki. Two unarmed strikes."],
	"patient_defense": ["Patient Defense", "Bonus action, 1 ki. Attacks against you have disadvantage until your next turn."],
	"step_dash": ["Step of the Wind: Dash", "Bonus action, 1 ki. Gain extra movement equal to your speed."],
	"step_disengage": ["Step of the Wind: Disengage", "Bonus action, 1 ki. Your movement does not provoke opportunity attacks."],
	"cunning_dash": ["Cunning Action: Dash", "Bonus action. Gain extra movement equal to your speed."],
	"cunning_disengage": ["Cunning Action: Disengage", "Bonus action. Your movement does not provoke opportunity attacks."],
	"hide": ["Cunning Action: Hide", "Bonus action, only while no enemy can see you. On a Stealth success your next attack has advantage."],
	"create_slot": ["Font of Magic", "Bonus action. Spend 2 sorcery points to gain a level 1 spell slot."],
	"smite_toggle": ["Divine Smite", "When ON, a melee hit spends a spell slot for extra radiant damage, more against undead."],
	"turn_undead": ["Turn Undead", "Action. Undead within 6 tiles make a Wisdom save or flee for up to 10 rounds, until damaged. Shares one use per fight with Preserve Life."],
	"preserve_life": ["Preserve Life", "Action. Restore HP to you and allies within 6 tiles, up to half their maximum. Shares one use per fight with Turn Undead."],
	"wild_shape": ["Wild Shape", "Action. Choose a beast form with its own HP, AC, attacks, and speed. No spells while transformed."],
	"beast:wolf": ["Wolf", "HP 11, AC 13, speed 8. Bite +4, 2d4+2; target may fall prone (STR DC 11). Advantage when an ally is next to the target."],
	"beast:boar": ["Boar", "HP 11, AC 11, speed 8. Tusk +3, 1d6+1. Charge: move 4 tiles straight for +1d6 and a chance to knock prone. Relentless: survives one hit of 7 or less with 1 HP."],
	"beast:panther": ["Panther", "HP 13, AC 12, speed 10. Bite +4, 1d6+2. Pounce: move 4 tiles straight to claw (1d4+2); if it falls prone, bite as a bonus action."],
	"beast:black_bear": ["Black Bear", "HP 19, AC 11, speed 8. Two attacks: Bite +3, 1d6+2 and Claw +3, 2d4+2."],
	"revert_form": ["Revert Form", "Bonus action. Return to your normal form."]}

# T-137: SUMMARY DATABASE DIPAKAI BILA SESUAI DENGAN YANG JALAN DI GAME.
# YANG MENJANJIKAN LEBIH DIGANTI DI SINI (FITUR LAIN MEMAKAI ACTION_INFO)
const SUMMARY_FEATURES: Array = ["flurry_of_blows"]
const SPELL_SUMMARY_OVERRIDE: Dictionary = {
	"sacred_flame": "Radiant flame descends on a creature.", # game tidak punya cover
	"shield": "An invisible barrier raises your AC."} # Magic Missile musuh tidak ada

# ID TOMBOL -> ID FITUR DI ability_database
const FEATURE_ID: Dictionary = {"rage": "rage", "second_wind": "second_wind",
	"flurry": "flurry_of_blows", "patient_defense": "patient_defense",
	"step_dash": "step_of_the_wind", "step_disengage": "step_of_the_wind",
	"smite_toggle": "divine_smite"}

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

# POTRET DAN TOKEN (T-122). Data diambil dari main.gd dan database, hanya dibaca.
# main.gd di-load() saat jalan: preload akan saling memanggil.
const MAIN_PATH: String = "res://scripts/main/main.gd"
const AllyData = preload("res://scripts/data/ally_database.gd")
const CharacterSelect = preload("res://scripts/main/character_select.gd")
const PORTRAIT_SIZE: float = 64.0
const RING_PLAYER: Color = Color(0.35, 0.6, 1.0)
const RING_ALLY: Color = Color(0.3, 0.85, 0.4)
const RING_ENEMY: Color = Color(0.85, 0.28, 0.22)
# Senada bubble narasi di prologue.gd
const GOLD: Color = Color("c9a867")
const CARD_FILL: Color = Color(0.085, 0.07, 0.055, 0.93)
var texture_cache: Dictionary = {} # path -> tekstur dengan mipmap
var player_portrait: Control
var enemy_portrait: Control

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
var target_row: HBoxContainer
var target_label: Label
var amount_panel: ColorRect
var amount_text: Label
var amount_less: Button
var amount_more: Button
var cancel_button: Button

var enemy_panel: PanelContainer
var enemy_title: Label
var enemy_hp_bar: ProgressBar
var enemy_hp_label: Label
var enemy_stats: Label

var submenu_panel: PanelContainer
var center_button: Button
var submenu_title: Label
var action_list: VBoxContainer
var action_buttons: Dictionary = {} # id aksi -> Button
var bonus_label: Label
var bonus_list: VBoxContainer
var bonus_buttons: Dictionary = {} # id aksi -> Button

var info_panel: Control # kotak penjelasan skill / spell
var info_title: Label
var info_text: Label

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
	build_info_panel()
	build_amount_panel()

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
	cards.add_theme_constant_override("separation", 14) # permata sudut tidak bertumpuk
	var commands: VBoxContainer = make_area(root, 1.0, 1.0, -SIDE_W - MARGIN, -MARGIN, SIDE_W)

	# TOMBOL CENTER (KANAN ATAS)

	var top_right: VBoxContainer = make_area(root, 1.0, 0.0, -120.0 - MARGIN, 24.0, 120.0)
	center_button = make_button("CENTER", "center", Color(0.28, 0.28, 0.34), 64)
	top_right.add_child(center_button)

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

	player_panel = make_card()
	cards.add_child(player_panel)

	var player_box: VBoxContainer = VBoxContainer.new()
	player_box.add_theme_constant_override("separation", 3)
	player_panel.add_child(player_box)

	player_title = make_label(18)
	use_ui_font(player_title, 21)
	player_box.add_child(player_title)

	var player_body: HBoxContainer = make_card_body(RING_PLAYER)
	player_portrait = player_body.get_child(0)
	player_box.add_child(player_body)
	var player_info: VBoxContainer = player_body.get_child(1)

	player_hp_bar = make_bar(Color(0.2, 0.8, 0.3))
	player_info.add_child(player_hp_bar)

	player_hp_label = make_label(16, Color(0.4, 1.0, 0.4))
	player_info.add_child(player_hp_label)

	player_stats = make_label(14, Color(0.85, 0.85, 0.9))
	player_info.add_child(player_stats)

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

	# PANAH GANTI TARGET (MUNCUL BILA ADA LEBIH DARI 1 SASARAN)
	target_row = HBoxContainer.new()
	target_row.add_theme_constant_override("separation", 8)
	context_box.add_child(target_row)

	var previous_button: Button = make_button("<", "target_prev", Color(0.28, 0.28, 0.34), 64)
	previous_button.custom_minimum_size = Vector2(64, 64)
	target_row.add_child(previous_button)

	target_label = make_label(16, COLOR_PARCHMENT)
	target_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	target_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	target_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	target_row.add_child(target_label)

	var next_button: Button = make_button(">", "target_next", Color(0.28, 0.28, 0.34), 64)
	next_button.custom_minimum_size = Vector2(64, 64)
	target_row.add_child(next_button)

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

	enemy_panel = make_card()
	cards.add_child(enemy_panel)

	var enemy_box: VBoxContainer = VBoxContainer.new()
	enemy_box.add_theme_constant_override("separation", 3)
	enemy_panel.add_child(enemy_box)

	enemy_title = make_label(18, Color(1.0, 0.55, 0.45))
	use_ui_font(enemy_title, 21)
	enemy_box.add_child(make_close_row(enemy_title, "close_enemy"))

	var enemy_body: HBoxContainer = make_card_body(RING_ENEMY)
	enemy_portrait = enemy_body.get_child(0)
	enemy_box.add_child(enemy_body)
	var enemy_info: VBoxContainer = enemy_body.get_child(1)

	enemy_hp_bar = make_bar(Color(0.85, 0.25, 0.2))
	enemy_info.add_child(enemy_hp_bar)

	enemy_hp_label = make_label(16)
	enemy_info.add_child(enemy_hp_label)

	enemy_stats = make_label(14, Color(0.85, 0.85, 0.9))
	enemy_info.add_child(enemy_stats)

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


# KARTU UNIT: bingkai emas, garis dalam, dan permata sudut seperti bubble narasi
func make_card() -> PanelContainer:

	var panel: PanelContainer = make_panel(GOLD)
	var style: StyleBoxFlat = panel.get_theme_stylebox("panel")
	style.bg_color = CARD_FILL
	style.set_border_width_all(3)
	style.set_corner_radius_all(14)
	style.shadow_color = Color(0, 0, 0, 0.6)
	style.shadow_size = 10
	style.set_content_margin_all(14)
	panel.draw.connect(draw_card_deco.bind(panel))

	return panel


func draw_card_deco(panel: Control) -> void:

	var size_now: Vector2 = panel.size
	panel.draw_rect(Rect2(Vector2(7, 7), size_now - Vector2(14, 14)),
		Color(GOLD, 0.35), false, 1.0)
	for corner in [Vector2.ZERO, Vector2(size_now.x, 0), Vector2(0, size_now.y), size_now]:
		var at: Vector2 = corner.clamp(Vector2(3, 3), size_now - Vector2(3, 3))
		panel.draw_colored_polygon(PackedVector2Array([at + Vector2(0, -8),
			at + Vector2(8, 0), at + Vector2(0, 8), at + Vector2(-8, 0)]), GOLD)


# Potret di kiri, kolom HP dan statistik di kanan (nama tetap selebar kartu)
func make_card_body(ring: Color) -> HBoxContainer:

	var body: HBoxContainer = HBoxContainer.new()
	body.add_theme_constant_override("separation", 8)
	body.add_child(make_portrait(PORTRAIT_SIZE, ring))

	var info: VBoxContainer = VBoxContainer.new()
	info.add_theme_constant_override("separation", 3)
	info.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	body.add_child(info)

	return body


func make_portrait(diameter: float, ring: Color) -> Control:

	var portrait: Control = Control.new()
	portrait.custom_minimum_size = Vector2(diameter, diameter)
	portrait.size = portrait.custom_minimum_size
	portrait.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	portrait.mouse_filter = Control.MOUSE_FILTER_IGNORE
	portrait.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	portrait.set_meta("art", {})
	portrait.draw.connect(draw_portrait.bind(portrait, ring))

	return portrait


func set_portrait(portrait: Control, art: Dictionary) -> void:

	portrait.set_meta("art", art)
	portrait.visible = not art.is_empty()
	portrait.queue_redraw()


func draw_portrait(portrait: Control, ring: Color) -> void:

	var art: Dictionary = portrait.get_meta("art")
	if art.is_empty():
		return
	var half: float = portrait.custom_minimum_size.x / 2.0
	var middle: Vector2 = Vector2(half, half)
	var points: PackedVector2Array = PackedVector2Array()
	var uvs: PackedVector2Array = PackedVector2Array()
	for i in 48:
		var direction: Vector2 = Vector2.from_angle(TAU * i / 48.0)
		points.append(middle + direction * half)
		uvs.append(art["center"] + direction * art["radius"])
	portrait.draw_colored_polygon(points, Color.WHITE, uvs, art["texture"])
	portrait.draw_arc(middle, half - 1.5, 0, TAU, 48, ring, 3.0, true)


func mipmapped(path: String) -> Texture2D:

	if not texture_cache.has(path):
		var image: Image = (load(path) as Texture2D).get_image()
		if image.is_compressed():
			image.decompress()
		image.generate_mipmaps()
		texture_cache[path] = ImageTexture.create_from_image(image)

	return texture_cache[path]


# KOSONG = tidak ada gambar (pemain tanpa potret, unit tak dikenal)
func player_art() -> Dictionary:

	var portrait_id: String = str(GameManager.player_data.get("portrait_id", ""))
	for portrait in CharacterSelect.PORTRAITS:
		if portrait["id"] == portrait_id and ResourceLoader.exists(portrait["path"]):
			var texture: Texture2D = mipmapped(portrait["path"])
			var crop: float = load(MAIN_PATH).PLAYER_CROP
			return {"texture": texture, "center": portrait["face_center"],
				"radius": Vector2(crop, crop * texture.get_width() / texture.get_height())}

	return {}


# Musuh dan sekutu dicari dari namanya (state HUD tidak membawa id token)
func unit_art(unit_name: String) -> Dictionary:

	var main_script: GDScript = load(MAIN_PATH)
	var art: Dictionary = {}

	for id in AllyData.ALLY_DATABASE:
		if AllyData.ALLY_DATABASE[id]["name"] == unit_name:
			art = main_script.ALLY_TOKENS.get(id, {})

	if art.is_empty():
		var id: String = unit_name.to_snake_case()
		if not main_script.ENEMY_TOKENS.has(id):
			id = id.get_slice("_", 0)
		art = main_script.ENEMY_TOKENS.get(id, {})

	if art.is_empty():
		return {}

	var copy: Dictionary = art.duplicate()
	copy["texture"] = mipmapped(art["texture"].resource_path)
	return copy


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

	if command != "":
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
			var old_row: Node = old_button.get_parent()
			list.remove_child(old_row)
			old_row.queue_free()
		buttons.clear()

		for id in ids:
			var new_button: Button = make_button("", "ability:" + id, color, 72)
			new_button.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			new_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			var row: HBoxContainer = HBoxContainer.new()
			row.add_theme_constant_override("separation", 4)
			row.add_child(new_button)
			if not info_for(id).is_empty():
				row.add_child(make_info_button(id))
			list.add_child(row)
			buttons[id] = new_button

	for action in actions:
		var button: Button = buttons[str(action["id"])]
		var reason: String = str(action.get("reason", ""))
		button.text = tr(str(action["name"]))
		if reason != "":
			button.text += "\n(%s)" % tr(reason)
		button.disabled = not action.get("enabled", false)
		# T-124: 5 tombol (dengan POTION) harus tetap muat di layar 720
		button.custom_minimum_size.y = 72 if actions.size() <= 4 else 60
		for sibling in button.get_parent().get_children():
			sibling.custom_minimum_size.y = button.custom_minimum_size.y


# ==================================================
# PENJELASAN SKILL / SPELL (T-130). ANGKA SPELL DAN POTION DARI DATABASE
# ==================================================

func make_info_button(id: String) -> Button:

	var button: Button = make_button("i", "", Color(0.28, 0.28, 0.34), 72)
	button.custom_minimum_size = Vector2(48, 72)
	# HANYA MEMBUKA PENJELASAN, TIDAK MENGIRIM PERINTAH KE GAME
	button.pressed.connect(show_info.bind(id))

	return button


# HASIL: [judul, penjelasan] ATAU [] KALAU TIDAK ADA
func info_for(id: String) -> Array:

	if id.begins_with("spell:") or id.begins_with("toggle:"):
		var spell_id: String = id.get_slice(":", 1)
		if not SpellData.SPELL_DATABASE.has(spell_id):
			return []
		var spell: Dictionary = SpellData.SPELL_DATABASE[spell_id]
		return [str(spell["name"]), describe_spell(spell)]

	if id == "potion":
		var potion: Dictionary = ItemData.ITEM_DATABASE["potion_of_healing"]
		return [str(potion["name"]), tr("Bonus action. Recover %dd%d+%d HP.") % [
			potion["heal_dice_count"], potion["heal_die"], potion["heal_bonus"]]]

	if id == "berry":
		var berries: Dictionary = ItemData.ITEM_DATABASE["healing_berries"]
		return [str(berries["name"]), tr("Bonus action. Eat as many berries as you like, %d HP each.") % berries["heal_flat"]]

	if ACTION_INFO.has(id):
		return [tr(ACTION_INFO[id][0]), describe_action(id)]

	return []


# RECORD FITUR CLASS PEMAIN DARI DATABASE; {} BILA TIDAK ADA
func feature_record(feature_id: String) -> Dictionary:

	for record in GameManager.get_ability_metadata(GameManager.selected_class):
		if record.get("id", "") == feature_id:
			return record

	return {}


func describe_action(id: String) -> String:

	var text: String = tr(ACTION_INFO[id][1])
	var record: Dictionary = feature_record(FEATURE_ID.get(id, ""))

	if record.is_empty():
		return text

	if record["id"] in SUMMARY_FEATURES:
		return tr(str(record["summary"]))

	var level: int = GameManager.get_player_stat("level")

	match id:
		"rage":
			var bonus: Array = record["damage_bonus"]
			text += "\n" + tr("Damage bonus: +%d") % bonus[clampi(level - 1, 0, bonus.size() - 1)]
		"second_wind":
			text += "\n" + tr("Heals %s + %d") % [record["heal_dice"], level]
		"smite_toggle":
			text += "\n" + tr("Damage: +%s %s, +%s against undead") % [
				record["damage_dice"], tr(str(record["damage_type"])), record["bonus_dice_vs_undead_fiend"]]

	return text


func describe_spell(spell: Dictionary) -> String:

	var level: int = int(spell["level"])
	var lines: Array[String] = []

	lines.append("%s | %s" % [
		tr("Cantrip") if level == 0 else tr("Level %d, uses a spell slot") % level,
		tr(str(spell["casting_time"]).capitalize())])

	var summary: String = str(SPELL_SUMMARY_OVERRIDE.get(spell["id"], spell.get("summary", "")))
	if summary != "":
		lines.push_front(tr(summary))

	var area: Dictionary = spell.get("area", {})
	if not area.is_empty():
		lines.append(tr("Area: %s, %d tiles") % [tr(str(area["shape"])), area["size_tiles"]])
	elif int(spell["range_tiles"]) > 0:
		lines.append(tr("Range: adjacent") if int(spell["range_tiles"]) == 1 else tr("Range: %d tiles") % spell["range_tiles"])

	if spell.has("attack"):
		lines.append(tr("Spell attack: d20 + bonus vs AC."))
	if spell.has("save_ability"):
		var saved: String = tr("half damage") if spell["save_success"] == "half" else tr("no effect")
		lines.append(tr("Target rolls a %s saving throw (success: %s).") % [
			str(spell["save_ability"]).to_upper(), saved])
	if spell.get("auto_hit", false):
		lines.append(tr("Always hits."))

	if spell.has("damage_dice"):
		var damage: String = tr("Damage: %s %s") % [spell["damage_dice"], tr(str(spell["damage_type"]))]
		if spell.has("projectiles"):
			damage += tr(" x %d darts") % spell["projectiles"]
		lines.append(damage)
	if spell.has("heal_dice"):
		var heal: String = tr("Heals %s") % spell["heal_dice"]
		if spell.get("add_ability_mod", false):
			heal += tr(" + spellcasting modifier")
		lines.append(heal)

	if spell.has("roll_bonus_dice"):
		lines.append(tr("Up to %d allies add %s to attacks and saving throws.") % [
			spell["max_targets"], spell["roll_bonus_dice"]])
	if spell.has("extra_damage_dice"):
		lines.append(tr("Mark a target: your weapon hits deal +%s.") % spell["extra_damage_dice"])
	if spell.has("ac_bonus"):
		lines.append(tr("+%d AC when you are hit. AUTO ON uses it for you.") % spell["ac_bonus"])
	if spell.get("reaction_trigger", "") == "damaged_by_creature":
		lines.append(tr("Answers a creature that damages you. AUTO ON uses it for you."))
	if spell.has("speed_penalty_tiles"):
		lines.append(tr("On hit: target moves %d tiles less.") % spell["speed_penalty_tiles"])
	if spell.has("push_tiles"):
		lines.append(tr("Failed save: pushed %d tiles.") % spell["push_tiles"])
	if spell.has("next_attack_against_target"):
		lines.append(tr("On hit: next attack against the target has advantage."))
	if spell.has("target_next_attack"):
		lines.append(tr("Failed save: target's next attack has disadvantage."))
	# WARLOCK LEVEL 2: AGONIZING + REPELLING BLAST (T-131)
	if (spell["id"] == "eldritch_blast" and not feature_record("eldritch_invocations").is_empty()
			and GameManager.get_player_stat("level") >= 2):
		lines.append(tr("Invocations: adds your Charisma modifier to damage and pushes the target 2 tiles."))
	if spell.get("concentration", false):
		lines.append(tr("Needs concentration."))

	return "\n".join(lines)


func build_info_panel() -> void:

	# LATAR GELAP MENAHAN KLIK SUPAYA PETA DAN TOMBOL LAIN TIDAK KENA
	info_panel = ColorRect.new()
	info_panel.color = Color(0, 0, 0, 0.55)
	info_panel.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(info_panel)

	var center: CenterContainer = CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	info_panel.add_child(center)

	var panel: PanelContainer = make_panel(COLOR_YELLOW)
	panel.custom_minimum_size = Vector2(520, 0)
	center.add_child(panel)

	var box: VBoxContainer = VBoxContainer.new()
	box.add_theme_constant_override("separation", 10)
	panel.add_child(box)

	info_title = make_label(26, COLOR_YELLOW)
	use_title_font(info_title, 26)
	box.add_child(info_title)

	info_text = make_label(20, COLOR_PARCHMENT)
	box.add_child(info_text)

	var close_button: Button = make_button("CLOSE", "", Color(0.28, 0.28, 0.34), 64)
	close_button.pressed.connect(info_panel.hide)
	box.add_child(close_button)

	info_panel.hide()


# POPUP JUMLAH BERRY
func build_amount_panel() -> void:

	amount_panel = ColorRect.new()
	amount_panel.color = Color(0, 0, 0, 0.55)
	amount_panel.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(amount_panel)

	var center: CenterContainer = CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	amount_panel.add_child(center)

	var panel: PanelContainer = make_panel(COLOR_YELLOW)
	panel.custom_minimum_size = Vector2(440, 0)
	center.add_child(panel)

	var box: VBoxContainer = VBoxContainer.new()
	box.add_theme_constant_override("separation", 10)
	panel.add_child(box)

	var title: Label = make_label(26, COLOR_YELLOW)
	use_title_font(title, 26)
	title.text = tr("Eat berries")
	box.add_child(title)

	amount_text = make_label(22, COLOR_PARCHMENT)
	amount_text.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	box.add_child(amount_text)

	var steps: HBoxContainer = HBoxContainer.new()
	steps.add_theme_constant_override("separation", 8)
	box.add_child(steps)
	amount_less = make_button("-", "berry_less", Color(0.28, 0.28, 0.34), 72)
	amount_more = make_button("+", "berry_more", Color(0.28, 0.28, 0.34), 72)
	for button in [amount_less, amount_more,
			make_button("MAX", "berry_max", Color(0.45, 0.30, 0.55), 72)]:
		button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		steps.add_child(button)

	var answers: HBoxContainer = HBoxContainer.new()
	answers.add_theme_constant_override("separation", 8)
	box.add_child(answers)
	for button in [make_button("EAT", "berry_confirm", Color(0.15, 0.50, 0.20), BUTTON_H),
			make_button("CANCEL", "berry_cancel", Color(0.55, 0.18, 0.18), BUTTON_H)]:
		button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		answers.add_child(button)

	amount_panel.hide()


func show_info(id: String) -> void:

	var info: Array = info_for(id)
	if info.is_empty():
		return

	sfx.play("button")
	info_title.text = info[0]
	info_text.text = info[1]
	info_panel.show()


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
				if str(unit["id"]) == id:
					decorate_chip(chip, unit)

	for unit in shown:
		var chip: Button = chip_buttons[str(unit["id"])]
		var initials: String = ""
		for word in str(unit["name"]).split(" ", false):
			initials += word.left(1)
		chip.text = "%s\n%d" % [initials, unit["initiative"]]
		style_chip(chip, unit["active"])
		if chip.has_meta("number"):
			(chip.get_meta("number") as Label).text = str(unit["initiative"])
			# Token sedikit lebih besar pada chip aktif
			var token: Control = chip.get_meta("token")
			var diameter: float = 62.0 if unit["active"] else 54.0
			token.custom_minimum_size = Vector2(diameter, diameter)
			token.size = token.custom_minimum_size
			token.position = Vector2((chip.custom_minimum_size.x - diameter) / 2.0, 6)
			token.queue_redraw()

	if hidden > 0:
		chip_buttons["+"].text = "+%d" % hidden
		chip_buttons["+"].disabled = true


# CHIP BERGAMBAR: token di atas, initiative di bawah. Teks tombol tetap diisi
# (dipakai tes), hanya dibuat tembus pandang. Tanpa gambar = inisial seperti dulu.
func decorate_chip(chip: Button, unit: Dictionary) -> void:

	var art: Dictionary = player_art() if unit["side"] == "player" \
		else unit_art(str(unit["name"]))
	if art.is_empty():
		return

	for color_name in ["font_color", "font_hover_color", "font_pressed_color",
			"font_outline_color"]:
		chip.add_theme_color_override(color_name, Color.TRANSPARENT)

	var ring: Color = RING_PLAYER if unit["side"] == "player" \
		else (RING_ALLY if unit["side"] == "ally" else RING_ENEMY)
	var token: Control = make_portrait(54.0, ring)
	chip.add_child(token)
	set_portrait(token, art)

	var number: Label = make_label(20, COLOR_PARCHMENT)
	number.add_theme_font_override("font", ui_font)
	number.add_theme_color_override("font_outline_color", Color.BLACK)
	number.add_theme_constant_override("outline_size", 5)
	number.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	number.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_WIDE)
	number.grow_vertical = Control.GROW_DIRECTION_BEGIN
	number.offset_bottom = -3
	chip.add_child(number)

	chip.set_meta("token", token)
	chip.set_meta("number", number)


# AKTIF = LEBIH BESAR DENGAN BINGKAI EMAS

func style_chip(chip: Button, active: bool) -> void:

	chip.custom_minimum_size = Vector2(80, 96) if active else Vector2(72, 88)

	for state in ["normal", "hover", "pressed"]:
		var style: StyleBoxFlat = chip.get_theme_stylebox(state).duplicate()
		style.set_border_width_all(4 if active else 2)
		style.border_color = Color(1.0, 0.86, 0.52) if active else COLOR_BORDER
		style.shadow_color = Color(1.0, 0.78, 0.35, 0.75) if active else Color(0, 0, 0, 0.55)
		style.shadow_size = 7 if active else 4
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
	player_stats.text = str(state.get("player_stats", "")).replace("  AC ", "\nAC ")
	if player_panel.visible:
		set_portrait(player_portrait, player_art())

	# KONTEKS

	context_panel.visible = in_player_phase and state.get("menu", "") != "action"
	context_title.text = state.get("context_title", "")
	context_info.text = state.get("context_info", "")
	context_info.add_theme_color_override(
		"font_color",
		state.get("context_color", Color.WHITE))
	context_status.text = state.get("status_line", "")

	var targets: int = state.get("target_count", 0)
	target_row.visible = targets > 1
	# PANEL ATTACK LEBIH TINGGI: BARIS STATUS DAN TOMBOL CENTER MEMBERI TEMPAT
	context_status.visible = targets <= 1
	target_label.text = "%s %d/%d" % [tr("Target"), state.get("target_number", 0), targets]

	var prompt: Dictionary = state.get("berry_prompt", {})
	amount_panel.visible = not prompt.is_empty()
	if amount_panel.visible:
		amount_text.text = "%d / %d\n+%d HP  (%s %d)" % [
			prompt["count"], prompt["max"], prompt["heal"], tr("owned:"), prompt["owned"]]
		amount_less.disabled = prompt["count"] <= 1
		amount_more.disabled = prompt["count"] >= prompt["max"]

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
	enemy_stats.text = str(state.get("enemy_stats", "")).replace("  AC ", "\nAC ")
	if enemy_panel.visible:
		set_portrait(enemy_portrait, unit_art(enemy_title.text))

	# SUBMENU

	var menu: String = state.get("menu", "")

	submenu_panel.visible = in_player_phase and menu != ""
	if not submenu_panel.visible:
		info_panel.hide()
	submenu_title.text = "ACTION" if menu == "action" else "BONUS ACTION"
	update_action_buttons(action_list, action_buttons,
		state.get("actions", []), Color(0.50, 0.20, 0.15))
	action_list.visible = menu == "action"
	var bonus_actions: Array = state.get("bonus_actions", [])
	update_action_buttons(bonus_list, bonus_buttons,
		bonus_actions, Color(0.45, 0.30, 0.55))
	bonus_list.visible = menu == "bonus"
	bonus_label.visible = menu == "bonus" and bonus_actions.is_empty()

	# T-131: PANEL 4+ TOMBOL NAIK SAMPAI POJOK KANAN ATAS, CENTER DISEMBUNYIKAN DULU
	var shown: int = state.get("actions" if menu == "action" else "bonus_actions", []).size()
	center_button.visible = (not (submenu_panel.visible and shown >= 4)
		and not (context_panel.visible and state.get("target_count", 0) > 1))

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
