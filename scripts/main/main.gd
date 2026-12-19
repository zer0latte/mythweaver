extends Node2D

# ==================================================
# MYTHWEAVER
# PROTOTYPE 0.3.1 - DIAGONAL MOVEMENT
# MOBILE FIRST / GODOT 4.8
# ==================================================

# GRID SETTINGS

const TILE_SIZE = 64
const GRID_WIDTH = 12
const GRID_HEIGHT = 8
const GRID_ORIGIN = Vector2(80, 80)

# MOVEMENT SETTINGS

# TEMPORARY DUNGEON OBSTACLES

const BLOCKED_TILES = [
	Vector2i(5, 2),
	Vector2i(5, 3),
	Vector2i(5, 4),
	Vector2i(8, 5),
	Vector2i(8, 6)]

func is_tile_walkable(tile: Vector2i) -> bool:

	if not is_inside_grid(tile):
		return false

	if BLOCKED_TILES.has(tile):
		return false

	if tile == enemy_grid_position:
		return false

	return true

const MOVE_DURATION = 0.15

# UI SETTINGS

const CONFIRM_RECT = Rect2(870, 350, 140, 60)
const CANCEL_RECT = Rect2(1020, 350, 140, 60)
const END_TURN_RECT = Rect2(880, 535, 300, 50)

# CHARACTER SETTINGS

var player_grid_position: Vector2i = Vector2i(2, 2)
var player_pixel_position: Vector2 = Vector2.ZERO

# FIRST ENCOUNTER ENEMY (TEMPORARY PLACEHOLDER)

var enemy_grid_position: Vector2i = Vector2i(9, 3)

var enemy_data: Dictionary = {
	"name": "Goblin Scout",
	"max_hp": 12,
	"hp": 12,
	"attack": 4,
	"defense": 1,
	"ac": 13,
	"attack_range": 1,
	"movement": 3}

# MOVEMENT STATE

var end_turn_confirmation_pending: bool = false

var is_selected: bool = false
var is_moving: bool = false
var enemy_status_visible: bool = false
var selected_status_token: String = "none"
var current_turn_phase: String = "PLAYER"
var current_turn_number: int = 1
var is_enemy_turn_processing: bool = false
var player_movement_used: bool = false
var player_attack_used: bool = false
var combat_message: String = "Combat Ready"
var result_layer: CanvasLayer = null
var movement_remaining: int = 0
var attack_pending: bool = false
const MESSAGE_RECT = Rect2(880, 600, 300, 100)
var selected_destination: Vector2i = Vector2i(-1, -1)
var proposed_path: Array[Vector2i] = []
var movement_distance: int = 0
@onready var player_stats_panel: PanelContainer = $CombatUI/UIContainer/PlayerStatsPanel
@onready var action_menu_panel: PanelContainer = $CombatUI/UIContainer/ActionMenuPanel

@onready var player_name_label: Label = $CombatUI/UIContainer/PlayerStatsPanel/PlayerStatsContent/PlayerNameLabel
@onready var player_hp_label: Label = $CombatUI/UIContainer/PlayerStatsPanel/PlayerStatsContent/PlayerHPLabel
@onready var player_ac_label: Label = $CombatUI/UIContainer/PlayerStatsPanel/PlayerStatsContent/PlayerACLabel
@onready var player_atk_label: Label = $CombatUI/UIContainer/PlayerStatsPanel/PlayerStatsContent/PlayerATKLabel
@onready var player_status_label: Label = $CombatUI/UIContainer/PlayerStatsPanel/PlayerStatsContent/PlayerStatusLabel

@onready var action_menu_title: Label = $CombatUI/UIContainer/ActionMenuPanel/ActionMenuContent/ActionMenuTitle
@onready var movement_button: Button = $CombatUI/UIContainer/ActionMenuPanel/ActionMenuContent/MovementButton
@onready var main_action_button: Button = $CombatUI/UIContainer/ActionMenuPanel/ActionMenuContent/MainActionButton
@onready var bonus_action_button: Button = $CombatUI/UIContainer/ActionMenuPanel/ActionMenuContent/BonusActionButton
@onready var end_turn_button: Button = $CombatUI/UIContainer/ActionMenuPanel/ActionMenuContent/EndTurnButton


# ==================================================
# INITIALIZATION
# ==================================================

func _ready() -> void:
	movement_remaining = get_player_movement_max()
	movement_button.pressed.connect(on_movement_button_pressed)
	main_action_button.pressed.connect(on_main_action_button_pressed)
	bonus_action_button.pressed.connect(on_bonus_action_button_pressed)
	end_turn_button.pressed.connect(on_end_turn_button_pressed)

	player_stats_panel.visible = false
	action_menu_panel.visible = false

	player_pixel_position = grid_to_pixel(
		player_grid_position)

	print("================================")
	print("MYTHWEAVER 0.3.1")
	print("DIAGONAL MOVEMENT ENABLED")
	print("================================")

	queue_redraw()


func get_player_movement_max() -> int:
	return maxi(
		GameManager.get_player_stat("movement"),
		1)

func get_player_movement_limit() -> int:
	return movement_remaining

func end_player_turn() -> void:

	if current_turn_phase != "PLAYER":
		return

	if is_moving:
		return

	if not proposed_path.is_empty():
		clear_destination()

	current_turn_phase = "ENEMY"
	attack_pending = false
	enemy_status_visible = false
	is_enemy_turn_processing = true

	print("================================")
	print("ENEMY TURN")
	print("TURN: ", current_turn_number)
	print("================================")

	queue_redraw()

	await get_tree().create_timer(1.0).timeout

	# ENEMY ACTS ONLY IF STILL ALIVE

	var enemy_summary: String = ""

	if int(enemy_data["hp"]) > 0:
		enemy_summary = await enemy_take_turn()

	is_enemy_turn_processing = false

	# DEFEAT CHECK

	if GameManager.get_player_stat("hp") <= 0:
		combat_message = "YOU HAVE FALLEN..."
		print("PLAYER DEFEATED")
		update_combat_ui()
		end_combat("DEFEAT")
		return

	# NEW PLAYER TURN

	current_turn_number += 1
	current_turn_phase = "PLAYER"
	player_movement_used = false
	player_attack_used = false
	movement_remaining = get_player_movement_max()

	if enemy_summary != "":
		combat_message = enemy_summary
	else:
		combat_message = "Your turn begins!"

	print("================================")
	print("PLAYER TURN")
	print("TURN: ", current_turn_number)
	print("================================")

	update_combat_ui()
	queue_redraw()

const ENEMY_STEP_DELAY: float = 0.2


func get_enemy_distance_to_player() -> int:

	var distance_x: int = absi(
		player_grid_position.x - enemy_grid_position.x)

	var distance_y: int = absi(
		player_grid_position.y - enemy_grid_position.y)

	return maxi(distance_x, distance_y)


func enemy_take_turn() -> String:

	var enemy_name: String = str(enemy_data["name"]).to_upper()
	var enemy_range: int = int(enemy_data.get("attack_range", 1))
	var enemy_speed: int = int(enemy_data.get("movement", 3))
	var summary: String = ""

	# 1. MOVE TOWARD PLAYER IF OUT OF RANGE

	if get_enemy_distance_to_player() > enemy_range:

		var path: Array[Vector2i] = find_path(
			enemy_grid_position,
			player_grid_position)

		# LAST TILE IS THE PLAYER'S TILE, SO DROP IT

		if not path.is_empty():
			path.pop_back()

		if path.is_empty():
			summary = "%s CANNOT REACH YOU" % enemy_name

		else:

			var steps: int = mini(path.size(), enemy_speed)

			for i in range(steps):

				enemy_grid_position = path[i]

				print("ENEMY MOVES TO: ", enemy_grid_position)

				queue_redraw()

				await get_tree().create_timer(ENEMY_STEP_DELAY).timeout

				if get_enemy_distance_to_player() <= enemy_range:
					break

			summary = "%s APPROACHES" % enemy_name

	# 2. ATTACK IF IN RANGE

	if get_enemy_distance_to_player() <= enemy_range:

		await get_tree().create_timer(0.4).timeout

		var dice_roll: int = randi_range(1, 20)
		var attack_bonus: int = int(enemy_data.get("attack", 0))
		var attack_total: int = dice_roll + attack_bonus
		var player_ac: int = GameManager.get_player_stat("ac")

		print("================================")
		print("ENEMY ATTACK")
		print("D20 ROLL: ", dice_roll)
		print("ATK BONUS: ", attack_bonus)
		print("TOTAL: ", attack_total)
		print("PLAYER AC: ", player_ac)

		if attack_total >= player_ac:

			var damage: int = maxi(
				1,
				attack_bonus - GameManager.get_player_stat("defense"))

			GameManager.take_damage(damage)

			summary = "%s HIT! -%d HP (%d/%d)" % [
				enemy_name,
				damage,
				GameManager.get_player_stat("hp"),
				GameManager.get_player_stat("max_hp")]

			print("ENEMY HIT! DAMAGE: ", damage)

		else:

			summary = "%s MISSES! %d+%d vs AC %d" % [
				enemy_name,
				dice_roll,
				attack_bonus,
				player_ac]

			print("ENEMY MISSED!")

		print("================================")

	return summary

func end_combat(result: String) -> void:

	# JANGAN DIPANGGIL DUA KALI

	if current_turn_phase == "VICTORY" or current_turn_phase == "DEFEAT":
		return

	current_turn_phase = result
	is_selected = false
	clear_destination()
	update_combat_ui()
	queue_redraw()

	print("COMBAT ENDED: ", result)

	# JEDA SEBENTAR AGAR PESAN TERAKHIR TERBACA

	await get_tree().create_timer(0.8).timeout

	show_result_screen(result)


func show_result_screen(result: String) -> void:

	if result_layer != null:
		return

	# LAPISAN BARU DI ATAS SEMUA UI LAIN

	result_layer = CanvasLayer.new()
	result_layer.layer = 100
	add_child(result_layer)

	# LATAR GELAP (JUGA MENAHAN KLIK KE BELAKANG)

	var dim: ColorRect = ColorRect.new()
	dim.color = Color(0, 0, 0, 0.75)
	dim.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	dim.mouse_filter = Control.MOUSE_FILTER_STOP
	result_layer.add_child(dim)

	# WADAH DI TENGAH LAYAR

	var center: CenterContainer = CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	result_layer.add_child(center)

	var box: VBoxContainer = VBoxContainer.new()
	box.add_theme_constant_override("separation", 16)
	center.add_child(box)

	# JUDUL

	var title: Label = Label.new()
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 56)
	box.add_child(title)

	# KETERANGAN

	var subtitle: Label = Label.new()
	subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	subtitle.add_theme_font_size_override("font_size", 20)
	box.add_child(subtitle)

	if result == "VICTORY":
		title.text = "VICTORY!"
		title.add_theme_color_override("font_color", Color(0.4, 0.9, 0.4))
		subtitle.text = "The Goblin Scout has been defeated."
	else:
		title.text = "DEFEAT"
		title.add_theme_color_override("font_color", Color(0.9, 0.3, 0.3))
		subtitle.text = "Your legend ends here... for now."

	# TOMBOL RESTART

	var restart_button: Button = Button.new()
	restart_button.text = "RESTART"
	restart_button.custom_minimum_size = Vector2(280, 56)
	restart_button.add_theme_font_size_override("font_size", 22)
	restart_button.pressed.connect(_on_restart_pressed)
	box.add_child(restart_button)

	# TOMBOL MAIN MENU

	var menu_button: Button = Button.new()
	menu_button.text = "MAIN MENU"
	menu_button.custom_minimum_size = Vector2(280, 56)
	menu_button.add_theme_font_size_override("font_size", 22)
	menu_button.pressed.connect(_on_result_menu_pressed)
	box.add_child(menu_button)


func _on_restart_pressed() -> void:

	# KEMBALIKAN HP (KELAS & RAS TETAP), LALU MUAT ULANG DUNGEON

	GameManager.update_character_data()
	get_tree().reload_current_scene()


func _on_result_menu_pressed() -> void:

	GameManager.reset_game()

	var result = get_tree().change_scene_to_file(
		"res://scenes/ui/main_menu.tscn")

	if result != OK:
		push_error("FAILED TO LOAD MAIN MENU")

func draw_hud_extras() -> void:

	# STATUS SINGKAT: SISA GERAK DAN SERANGAN

	draw_string(
		ThemeDB.fallback_font,
		Vector2(900, 270),
		"Moves left: %d/%d   Attack: %s" % [
			movement_remaining,
			get_player_movement_max(),
			"Used" if player_attack_used else "Ready"],
		HORIZONTAL_ALIGNMENT_LEFT,
		-1,
		14,
		Color(0.75, 0.80, 0.90))

	# POPUP KONFIRMASI SERANGAN

	if attack_pending:

		var popup_rect: Rect2 = Rect2(860, 280, 320, 132)

		draw_rect(popup_rect, Color(0.10, 0.10, 0.14))
		draw_rect(popup_rect, Color(0.85, 0.35, 0.25), false, 2.0)

		draw_string(
			ThemeDB.fallback_font,
			Vector2(880, 308),
			"ATTACK %s?" % str(enemy_data["name"]).to_upper(),
			HORIZONTAL_ALIGNMENT_LEFT,
			-1,
			18,
			Color.WHITE)

		draw_string(
			ThemeDB.fallback_font,
			Vector2(880, 334),
			"d20 + %d vs AC %d" % [
				GameManager.get_player_stat("attack"),
				int(enemy_data.get("ac", 10))],
			HORIZONTAL_ALIGNMENT_LEFT,
			-1,
			14,
			Color(0.85, 0.85, 0.90))

		# TOMBOL ATTACK

		draw_rect(CONFIRM_RECT, Color(0.55, 0.20, 0.15))
		draw_rect(CONFIRM_RECT, Color(0.95, 0.45, 0.30), false, 2.0)

		draw_string(
			ThemeDB.fallback_font,
			CONFIRM_RECT.position + Vector2(30, 37),
			"ATTACK",
			HORIZONTAL_ALIGNMENT_LEFT,
			-1,
			16,
			Color.WHITE)

		# TOMBOL CANCEL

		draw_rect(CANCEL_RECT, Color(0.25, 0.25, 0.30))
		draw_rect(CANCEL_RECT, Color(0.60, 0.60, 0.70), false, 2.0)

		draw_string(
			ThemeDB.fallback_font,
			CANCEL_RECT.position + Vector2(40, 37),
			"CANCEL",
			HORIZONTAL_ALIGNMENT_LEFT,
			-1,
			16,
			Color.WHITE)

		# LINGKARAN MERAH DI TARGET

		draw_arc(
			grid_to_pixel(enemy_grid_position),
			29,
			0,
			TAU,
			48,
			Color.RED,
			3.0)

	# KOTAK PESAN (DI KANAN BAWAH, TIDAK MENUMPUK DENGAN TOMBOL)

	draw_rect(MESSAGE_RECT, Color(0.08, 0.09, 0.12, 0.95))
	draw_rect(MESSAGE_RECT, Color(0.45, 0.45, 0.55), false, 2.0)

	draw_multiline_string(
		ThemeDB.fallback_font,
		MESSAGE_RECT.position + Vector2(12, 28),
		combat_message,
		HORIZONTAL_ALIGNMENT_LEFT,
		MESSAGE_RECT.size.x - 24,
		16,
		4,
		Color.WHITE)

func request_attack() -> void:

	# DIPANGGIL SAAT PEMAIN YANG TERPILIH MENEKAN MUSUH

	if current_turn_phase != "PLAYER":
		return

	if is_moving:
		return

	if int(enemy_data["hp"]) <= 0:
		combat_message = "Goblin Scout is defeated!"
		queue_redraw()
		return

	if player_attack_used:
		combat_message = "Attack action already used!"
		queue_redraw()
		return

	if get_enemy_distance_to_player() > GameManager.get_player_stat("attack_range"):
		combat_message = "Target is out of range!"
		queue_redraw()
		return

	# MENUNGGU KONFIRMASI

	attack_pending = true
	clear_destination()
	combat_message = "Attack %s? Confirm or Cancel." % str(enemy_data["name"])
	queue_redraw()


func confirm_attack() -> void:

	if not attack_pending:
		return

	attack_pending = false
	attack_enemy()
	queue_redraw()


func cancel_attack() -> void:

	if not attack_pending:
		return

	attack_pending = false
	combat_message = "Attack cancelled."
	queue_redraw()

func attack_enemy() -> void:

	if current_turn_phase != "PLAYER":
		return

	if is_moving:
		return

	if player_attack_used:
		combat_message = "Attack action already used!"
		queue_redraw()
		return

	if int(enemy_data["hp"]) <= 0:
		combat_message = "Goblin Scout is defeated!"
		queue_redraw()
		return

	var player_data: Dictionary = GameManager.get_player_data()

	var player_attack: int = int(
		player_data.get("attack", 0))

	var player_range: int = int(
		player_data.get("attack_range", 1))

	var target_ac: int = int(
		enemy_data.get("ac", 10))

	var target_defense: int = int(
		enemy_data.get("defense", 0))

	var distance_x: int = abs(
		player_grid_position.x - enemy_grid_position.x)

	var distance_y: int = abs(
		player_grid_position.y - enemy_grid_position.y)

	var attack_distance: int = maxi(
		distance_x,
		distance_y)

	if attack_distance > player_range:
		combat_message = "Target is out of range!"
		print("ATTACK FAILED: OUT OF RANGE")
		queue_redraw()
		return

	player_attack_used = true
	var dice_roll: int = randi_range(1, 20)
	var attack_total: int = dice_roll + player_attack

	print("================================")
	print("PLAYER ATTACK")
	print("D20 ROLL: ", dice_roll)
	print("ATK BONUS: ", player_attack)
	print("TOTAL: ", attack_total)
	print("TARGET AC: ", target_ac)

	if attack_total >= target_ac:
		var damage: int = maxi(
			1,
			player_attack - target_defense)
		enemy_data["hp"] = maxi(
			0,
			int(enemy_data["hp"]) - damage)

		combat_message = "HIT! Roll %d + ATK %d = %d | Damage: %d" % [
			dice_roll,
			player_attack,
			attack_total,
			damage]

		print("ATTACK HIT!")
		print("DAMAGE: ", damage)
		print("ENEMY HP: ", enemy_data["hp"])

		if int(enemy_data["hp"]) <= 0:
			combat_message = "GOBLIN SCOUT DEFEATED!"
			print("GOBLIN SCOUT DEFEATED!")
			end_combat("VICTORY")

	else:
		combat_message = "MISS! Roll %d + ATK %d = %d vs AC %d" % [
			dice_roll,
			player_attack,
			attack_total,
			target_ac]

		print("ATTACK MISSED!")

	print("================================")
	queue_redraw()

# ==================================================
# GRID UTILITIES
# ==================================================

func grid_to_pixel(tile: Vector2i) -> Vector2:

	return GRID_ORIGIN + Vector2(
		tile.x * TILE_SIZE + TILE_SIZE / 2.0,
		tile.y * TILE_SIZE + TILE_SIZE / 2.0)


func is_inside_grid(tile: Vector2i) -> bool:

	return (
		tile.x >= 0
		and tile.x < GRID_WIDTH
		and tile.y >= 0
		and tile.y < GRID_HEIGHT)


func clear_destination() -> void:

	selected_destination = Vector2i(-1, -1)

	proposed_path.clear()

	movement_distance = 0

	queue_redraw()


func cancel_selection() -> void:

	if is_moving:
		return

	is_selected = false

	clear_destination()

	print("MOVEMENT CANCELLED")


# ==================================================
# DRAW SYSTEM
# ==================================================

func _draw() -> void:

	# TITLE

	draw_string(
		ThemeDB.fallback_font,
		Vector2(80, 40),
		"MYTHWEAVER",
		HORIZONTAL_ALIGNMENT_LEFT,
		-1,
		28,
		Color.WHITE)

	draw_string(
		ThemeDB.fallback_font,
		Vector2(80, 65),
		"WEAVE YOUR OWN LEGEND",
		HORIZONTAL_ALIGNMENT_LEFT,
		-1,
		14,
		Color.GOLD)

	# GRID

	for x in range(GRID_WIDTH):

		for y in range(GRID_HEIGHT):

			var tile_position = GRID_ORIGIN + Vector2(
				x * TILE_SIZE,
				y * TILE_SIZE)

			var tile_rect = Rect2(
				tile_position,
				Vector2(TILE_SIZE, TILE_SIZE))

		# DUNGEON STONE FLOOR
			var tile_color = Color(0.20, 0.22, 0.27)

			if (x + y) % 2 == 0:
				tile_color = Color(0.25, 0.27, 0.32)

		# MOSSY TERRAIN VARIATION
			if (x * 3 + y * 7) % 11 == 0:
				tile_color = Color(0.20, 0.29, 0.25)

			draw_rect(
				tile_rect,
				tile_color)

			draw_rect(
				tile_rect,
				Color(0.40, 0.45, 0.38),
				false,
				1.0)

# DRAW BLOCKED TILES

			if BLOCKED_TILES.has(Vector2i(x, y)):

				draw_rect(
					tile_rect,
					Color(0.12, 0.12, 0.15))

			# Main rock shape
				draw_colored_polygon(
				PackedVector2Array([
					tile_position + Vector2(8, 50),
					tile_position + Vector2(12, 20),
					tile_position + Vector2(27, 8),
					tile_position + Vector2(47, 18),
					tile_position + Vector2(55, 48),
					tile_position + Vector2(38, 56)
				]),
				Color(0.40, 0.42, 0.46)
			)

			# Rock highlight
				draw_line(
				tile_position + Vector2(15, 22),
				tile_position + Vector2(28, 10),
				Color(0.62, 0.64, 0.68),
				3.0
			)

			# Rock shadow
			draw_line(
				tile_position + Vector2(38, 56),
				tile_position + Vector2(55, 48),
				Color(0.18, 0.18, 0.22),
				3.0
			)

	# PATH PREVIEW

	if is_selected:

		for tile in proposed_path:

			var path_rect = Rect2(
				GRID_ORIGIN + Vector2(
					tile.x * TILE_SIZE,
					tile.y * TILE_SIZE),
				Vector2(TILE_SIZE, TILE_SIZE))

			var path_color = Color(
				0.1, 0.55, 0.9, 0.35)

			if movement_distance > get_player_movement_limit():

				path_color = Color(
					0.9, 0.15, 0.1, 0.35)

			draw_rect(
				path_rect,
				path_color)

	# DESTINATION PREVIEW

	if is_inside_grid(selected_destination):

		var destination_rect = Rect2(
			GRID_ORIGIN + Vector2(
				selected_destination.x * TILE_SIZE,
				selected_destination.y * TILE_SIZE),
			Vector2(TILE_SIZE, TILE_SIZE))

		var destination_color = Color.GREEN

		if movement_distance > get_player_movement_limit():

			destination_color = Color.RED

		draw_rect(
			destination_rect,
			Color(
				destination_color.r,
				destination_color.g,
				destination_color.b,
				0.30
			)
		)

		draw_rect(
			destination_rect,
			destination_color,
			false,
			3.0)

	# PLAYER TOKEN

	# Shadow
	draw_circle(
		player_pixel_position + Vector2(0, 5),
		23,
		Color(0.05, 0.05, 0.05, 0.45))

	# Outer aura
	draw_circle(
		player_pixel_position,
		22,
		Color(0.18, 0.38, 0.65))

	# Body / tunic
	draw_colored_polygon(
		PackedVector2Array([
			player_pixel_position + Vector2(-13, 4),
			player_pixel_position + Vector2(13, 4),
			player_pixel_position + Vector2(0, 19)]),
		Color(0.15, 0.35, 0.75))

	# Head
	draw_circle(
		player_pixel_position + Vector2(0, -6),
		9,
		Color(0.92, 0.72, 0.52))

	# Hair
	draw_arc(
		player_pixel_position + Vector2(0, -7),
		9,
		PI,
		TAU,
		16,
		Color(0.25, 0.15, 0.08),
		4.0)

	# Sword
	draw_line(
		player_pixel_position + Vector2(13, 2),
		player_pixel_position + Vector2(21, -13),
		Color(0.85, 0.90, 1.0),
		3.0)

	# Shield
	draw_colored_polygon(
		PackedVector2Array([
			player_pixel_position + Vector2(-17, -2),
			player_pixel_position + Vector2(-10, -5),
			player_pixel_position + Vector2(-9, 9),
			player_pixel_position + Vector2(-14, 14),
			player_pixel_position + Vector2(-18, 8)]),
		Color(0.65, 0.45, 0.20))

	# ENEMY TOKEN — GOBLIN SCOUT PLACEHOLDER

	var enemy_pixel_position: Vector2 = grid_to_pixel(
		enemy_grid_position)

	# Shadow
	draw_circle(
		enemy_pixel_position + Vector2(0, 5),
		23,
		Color(0.05, 0.05, 0.05, 0.45))

	# Goblin body
	draw_circle(
		enemy_pixel_position,
		21,
		Color(0.25, 0.55, 0.20))

	# Left ear
	draw_colored_polygon(
		PackedVector2Array([
			enemy_pixel_position + Vector2(-13, -8),
			enemy_pixel_position + Vector2(-23, -17),
			enemy_pixel_position + Vector2(-18, 1)]),
		Color(0.30, 0.65, 0.25))

	# Right ear
	draw_colored_polygon(
		PackedVector2Array([
			enemy_pixel_position + Vector2(13, -8),
			enemy_pixel_position + Vector2(23, -17),
			enemy_pixel_position + Vector2(18, 1)]),
		Color(0.30, 0.65, 0.25))

	# Eyes
	draw_circle(
		enemy_pixel_position + Vector2(-7, -3),
		3,
		Color.RED)

	draw_circle(
		enemy_pixel_position + Vector2(7, -3),
		3,
		Color.RED)

	# Mouth
	draw_line(
		enemy_pixel_position + Vector2(-6, 7),
		enemy_pixel_position + Vector2(6, 7),
		Color(0.10, 0.08, 0.05),
		3.0)

	draw_string(
		ThemeDB.fallback_font,
		enemy_pixel_position + Vector2(-8, 6),
		"G",
		HORIZONTAL_ALIGNMENT_LEFT,
		-1,
		16,
		Color(0.15, 0.08, 0.05))

			# SELECTION RING

	if selected_status_token == "player":

		draw_arc(
			player_pixel_position,
			29,
			0,
			TAU,
			48,
			Color.YELLOW,
			3.0)

	if enemy_status_visible:

		draw_arc(
			enemy_pixel_position,
			29,
			0,
			TAU,
			48,
			Color.YELLOW,
			3.0)

	# PLAYER STATUS PANEL

	if selected_status_token == "player":

		var player_status: Dictionary = GameManager.get_player_data()
		var player_class: String = str(player_status.get("class", "Adventurer"))
		var player_race: String = str(player_status.get("race", "Unknown"))
		var player_hp: int = int(player_status.get("hp", 0))
		var player_max_hp: int = int(player_status.get("max_hp", 0))
		var player_attack: int = int(player_status.get("attack", 0))
		var player_defense: int = int(player_status.get("defense", 0))
		var player_ac: int = int(player_status.get("ac", 10))
		var player_range: int = int(player_status.get("attack_range", 1))

		draw_string(
			ThemeDB.fallback_font,
			Vector2(900, 120),
			"PLAYER STATUS",
			HORIZONTAL_ALIGNMENT_LEFT,
			-1,
			22,
			Color.WHITE)

		draw_string(
			ThemeDB.fallback_font,
			Vector2(900, 165),
			"Class: " + player_class,
			HORIZONTAL_ALIGNMENT_LEFT,
			-1,
			18,
			Color.WHITE)

		draw_string(
			ThemeDB.fallback_font,
			Vector2(900, 195),
			"Race: " + player_race,
			HORIZONTAL_ALIGNMENT_LEFT,
			-1,
			16,
			Color.WHITE)

		draw_string(
			ThemeDB.fallback_font,
			Vector2(900, 225),
			"HP: %d / %d" % [player_hp, player_max_hp],
			HORIZONTAL_ALIGNMENT_LEFT,
			-1,
			18,
			Color.GREEN if player_hp > 0 else Color.RED)

		draw_string(
			ThemeDB.fallback_font,
			Vector2(900, 255),
			"ATK: %d  DEF: %d  AC: %d  RNG: %d" % [
				player_attack,
				player_defense,
				player_ac,
				player_range],
			HORIZONTAL_ALIGNMENT_LEFT,
			-1,
			14,
			Color.WHITE)

	# MOVEMENT PANEL

	draw_string(
		ThemeDB.fallback_font,
		Vector2(900, 290),
		"MOVEMENT",
		HORIZONTAL_ALIGNMENT_LEFT,
		-1,
		18,
		Color.YELLOW)

	if not is_selected:

		draw_string(
			ThemeDB.fallback_font,
			Vector2(900, 320),
			"Select Character",
			HORIZONTAL_ALIGNMENT_LEFT,
			-1,
			16,
			Color.WHITE)

	elif player_movement_used:

		draw_string(
			ThemeDB.fallback_font,
			Vector2(900, 320),
			"Movement Used - End Turn",
			HORIZONTAL_ALIGNMENT_LEFT,
			-1,
			16,
			Color.ORANGE
		)

	elif proposed_path.is_empty():

		draw_string(
			ThemeDB.fallback_font,
			Vector2(900, 320),
			"Choose destination",
			HORIZONTAL_ALIGNMENT_LEFT,
			-1,
			16,
			Color.WHITE)

	else:

		var distance_color = Color.GREEN

		if movement_distance > get_player_movement_limit():

			distance_color = Color.RED

		draw_string(
			ThemeDB.fallback_font,
			Vector2(900, 320),
			"Distance: %d / %d tiles" % [
				movement_distance,
				get_player_movement_limit()
			],
			HORIZONTAL_ALIGNMENT_LEFT,
			-1,
			16,
			distance_color)

		# CONFIRM BUTTON

		var confirm_color = Color(0.12, 0.45, 0.20)

		if movement_distance > get_player_movement_limit():

			confirm_color = Color(0.30, 0.30, 0.30)

		draw_rect(
			CONFIRM_RECT,
			confirm_color)

		draw_rect(
			CONFIRM_RECT,
			Color.GREEN if movement_distance <= get_player_movement_limit() else Color.GRAY,
			false,
			2.0)

		draw_string(
			ThemeDB.fallback_font,
			CONFIRM_RECT.position + Vector2(30, 37),
			"CONFIRM",
			HORIZONTAL_ALIGNMENT_LEFT,
			-1,
			16,
			Color.WHITE)

		# CANCEL BUTTON

		draw_rect(
			CANCEL_RECT,
			Color(0.45, 0.15, 0.15))

		draw_rect(
			CANCEL_RECT,
			Color.RED,
			false,
			2.0)

		draw_string(
			ThemeDB.fallback_font,
			CANCEL_RECT.position + Vector2(40, 37),
			"CANCEL",
			HORIZONTAL_ALIGNMENT_LEFT,
			-1,
			16,
			Color.WHITE)

	# COMBAT FEEDBACK + HUD TAMBAHAN

	draw_hud_extras()

	if enemy_status_visible:

		# ENEMY STATUS PANEL — FIRST ENCOUNTER PLACEHOLDER

		draw_rect(
			Rect2(880, 410, 300, 105),
			Color(0.12, 0.10, 0.10))

		draw_rect(
			Rect2(880, 410, 300, 105),
			Color(0.65, 0.25, 0.20),
			false,
			2.0)

		draw_string(
			ThemeDB.fallback_font,
			Vector2(900, 440),
			"ENEMY: " + str(enemy_data["name"]),
			HORIZONTAL_ALIGNMENT_LEFT,
			-1,
			18,
			Color(1.0, 0.55, 0.45))

		draw_string(
			ThemeDB.fallback_font,
			Vector2(900, 470),
			"HP: %d / %d" % [
				int(enemy_data["hp"]),
				int(enemy_data["max_hp"])],
			HORIZONTAL_ALIGNMENT_LEFT,
			-1,
			16,
			Color.WHITE)

		draw_string(
			ThemeDB.fallback_font,
			Vector2(900, 495),
			"ATK: %d  DEF: %d  AC: %d" % [
				int(enemy_data["attack"]),
				int(enemy_data["defense"]),
				int(enemy_data["ac"])],
			HORIZONTAL_ALIGNMENT_LEFT,
			-1,
			14,
			Color.WHITE)

	# TURN INDICATOR

	draw_string(
		ThemeDB.fallback_font,
		Vector2(900, 95),
		"TURN %d - %s" % [
			current_turn_number,
			current_turn_phase],
		HORIZONTAL_ALIGNMENT_LEFT,
		-1,
		18,
		Color.YELLOW if current_turn_phase == "PLAYER" else Color.RED)

	# END TURN BUTTON

	if current_turn_phase == "PLAYER":

		draw_rect(
			END_TURN_RECT,
			Color(0.15, 0.35, 0.55))

		draw_rect(
			END_TURN_RECT,
			Color(0.30, 0.65, 1.0),
			false,
			2.0)

		draw_string(
			ThemeDB.fallback_font,
			END_TURN_RECT.position + Vector2(85, 32),
			"END TURN",
			HORIZONTAL_ALIGNMENT_LEFT,
			-1,
			18,
			Color.WHITE)


# ==================================================
# INPUT HANDLING
# ==================================================

func _unhandled_input(event: InputEvent) -> void:

	if is_moving:
		return

	if current_turn_phase != "PLAYER":
		return

	# KEYBOARD INPUT

	if event is InputEventKey:

		if not event.pressed or event.echo:
			return

		# CONFIRM

		if event.keycode == KEY_ENTER or event.keycode == KEY_SPACE:

			if attack_pending:
				confirm_attack()
			else:
				confirm_movement()

			return

		# CANCEL

		if event.keycode == KEY_ESCAPE:

			if attack_pending:
				cancel_attack()
			else:
				cancel_selection()

			return

		# ARAH DIABAIKAN SAAT MENUNGGU KONFIRMASI SERANGAN

		if attack_pending:
			return

		# DIRECTION INPUT

		var direction = Vector2i.ZERO

		match event.keycode:

			# CARDINAL

			KEY_W, KEY_UP:
				direction = Vector2i(0, -1)

			KEY_S, KEY_DOWN:
				direction = Vector2i(0, 1)

			KEY_A, KEY_LEFT:
				direction = Vector2i(-1, 0)

			KEY_D, KEY_RIGHT:
				direction = Vector2i(1, 0)

			# DIAGONAL

			KEY_Q:
				direction = Vector2i(-1, -1)

			KEY_E:
				direction = Vector2i(1, -1)

			KEY_Z:
				direction = Vector2i(-1, 1)

			KEY_C:
				direction = Vector2i(1, 1)

		if direction != Vector2i.ZERO and is_selected:

			update_keyboard_destination(direction)

	# MOUSE INPUT

	elif event is InputEventMouseButton:

		if (
			event.button_index == MOUSE_BUTTON_LEFT
			and event.pressed):

			handle_tap(to_local(event.position))

	# TOUCHSCREEN INPUT

	elif event is InputEventScreenTouch:

		if event.pressed:

			handle_tap(to_local(event.position))

# ==================================================
# KEYBOARD DESTINATION PREVIEW
# ==================================================

func update_keyboard_destination(direction: Vector2i) -> void:

	if not is_selected:
		return

	var current_target = player_grid_position

	if is_inside_grid(selected_destination):

		current_target = selected_destination

	var new_target = current_target + direction

	if not is_inside_grid(new_target):
		return

	update_destination(new_target)


# ==================================================
# TOUCH / MOUSE SELECTION
# ==================================================

func handle_tap(tap_pos: Vector2) -> void:

	# END TURN BUTTON

	if END_TURN_RECT.has_point(tap_pos):

		end_player_turn()
		return

	# ATTACK CONFIRMATION

	if attack_pending:

		if CONFIRM_RECT.has_point(tap_pos):
			confirm_attack()
			return

		if CANCEL_RECT.has_point(tap_pos):
			cancel_attack()
			return

		# TAP LAIN DIABAIKAN SELAMA MENUNGGU KONFIRMASI

		return

	# CONFIRM BUTTON

	if not proposed_path.is_empty():

		if CONFIRM_RECT.has_point(tap_pos):

			confirm_movement()
			return

		# CANCEL BUTTON

		if CANCEL_RECT.has_point(tap_pos):

			clear_destination()
			print("DESTINATION CLEARED")
			return

		# SELECT PLAYER TOKEN

	var distance_to_player = tap_pos.distance_to(
		player_pixel_position)

	if distance_to_player <= 30:

		if selected_status_token == "player":

			selected_status_token = "none"
			cancel_selection()

			print("PLAYER DESELECTED")

		else:

			if is_selected:
				update_combat_ui()
				cancel_selection()
				update_combat_ui()

			selected_status_token = "player"
			is_selected = true

			clear_destination()

			print(
				GameManager.selected_class.to_upper()
				+ " SELECTED")

		queue_redraw()
		return

	# SELECT ENEMY TOKEN

	var enemy_pixel_position: Vector2 = grid_to_pixel(
		enemy_grid_position)

	var distance_to_enemy = tap_pos.distance_to(
		enemy_pixel_position)

	if distance_to_enemy <= 30:

		if is_selected:
			update_combat_ui()
			enemy_status_visible = true
			request_attack()

		else:

			if enemy_status_visible:
				enemy_status_visible = false
				print("ENEMY STATUS HIDDEN")

			else:
				enemy_status_visible = true
				print(
					str(enemy_data["name"]).to_upper()
					+ " STATUS SHOWN")

		queue_redraw()
		return

	# DESTINATION SELECTION

	if not is_selected:
		return

	var target = Vector2i(
		floori(
			(tap_pos.x - GRID_ORIGIN.x) / TILE_SIZE),
		floori(
			(tap_pos.y - GRID_ORIGIN.y) / TILE_SIZE))

	if not is_inside_grid(target):
		return

	update_destination(target)


# ==================================================
# MOVEMENT PREVIEW
# ==================================================

func update_destination(target: Vector2i) -> void:

	if not is_selected:
		return

	if player_movement_used:
		print("MOVEMENT ACTION ALREADY USED")
		return

	if target == player_grid_position:

		clear_destination()
		return

	var path = find_path(
		player_grid_position,
		target)

	if path.is_empty():
		return

	selected_destination = target

	proposed_path = path

	movement_distance = proposed_path.size()

	# PLAYER POSITION REMAINS UNCHANGED

	print(
		"PREVIEW: ",
		movement_distance,
		" MOVEMENT POINTS")

	queue_redraw()


# ==================================================
# 8-DIRECTIONAL PATHFINDING - BFS
# ==================================================


func find_path(
	start: Vector2i,
	target: Vector2i) -> Array[Vector2i]:

	# VALIDATE DESTINATION

	if not is_tile_walkable(target):
		return []

	var queue: Array[Vector2i] = [start]

	var came_from: Dictionary = {}

	came_from[start] = start

	# 8 DIRECTIONS

	var directions = [
		Vector2i(0, -1),
		Vector2i(0, 1),
		Vector2i(-1, 0),
		Vector2i(1, 0),

		Vector2i(-1, -1),
		Vector2i(1, -1),
		Vector2i(-1, 1),
		Vector2i(1, 1)]

	# BREADTH FIRST SEARCH

	while not queue.is_empty():

		var current = queue.pop_front()

		if current == target:
			break

		for direction in directions:
			var next_position = current + direction
			# CHECK GRID AND OBSTACLE

			if not is_tile_walkable(next_position):
				continue

			if came_from.has(next_position):
				continue

			# DIAGONAL CORNER RESTRICTION

			if direction.x != 0 and direction.y != 0:

				var horizontal_tile = Vector2i(
					current.x + direction.x,
					current.y)

				var vertical_tile = Vector2i(
					current.x,
					current.y + direction.y)

				if not is_tile_walkable(horizontal_tile):
					continue

				if not is_tile_walkable(vertical_tile):
					continue

			came_from[next_position] = current
			queue.append(next_position)

	# CHECK IF DESTINATION IS REACHABLE

	if not came_from.has(target):
		return []

	# RECONSTRUCT PATH

	var path: Array[Vector2i] = []

	var current_position = target

	while current_position != start:
		path.push_front(current_position)
		current_position = came_from[current_position]

	return path

# ==================================================
# MOVEMENT CONFIRMATION
# ==================================================

func confirm_movement() -> void:

	if is_moving:
		return

	if not is_selected:
		return

	if proposed_path.is_empty():
		return

	if player_movement_used:
		print("NO MOVEMENT LEFT")
		return

	# MOVEMENT LIMIT VALIDATION (DIBANDINGKAN DENGAN SISA GERAK)

	if movement_distance > movement_remaining:
		print("EXCEED REMAINING MOVEMENT")
		return

	# SAVE CONFIRMED PATH

	var confirmed_path: Array[Vector2i] = []

	for tile in proposed_path:
		confirmed_path.append(tile)

	var spent: int = movement_distance

	# KURANGI SISA GERAK

	movement_remaining -= spent
	player_movement_used = movement_remaining <= 0

	print(
		"MOVEMENT CONFIRMED: ",
		spent,
		" TILES | LEFT: ",
		movement_remaining)

	combat_message = "Moved %d tiles. %d left." % [
		spent,
		movement_remaining]

	# TETAP TERPILIH SELAMA MASIH ADA SISA GERAK

	is_selected = movement_remaining > 0
	clear_destination()
	# EXECUTE MOVEMENT
	execute_movement(confirmed_path)

# ==================================================
# SMOOTH TOKEN ANIMATION
# ==================================================

func set_player_pixel_position(value: Vector2) -> void:

	player_pixel_position = value
	queue_redraw()


func execute_movement(path: Array[Vector2i]) -> void:

	is_moving = true

	for next_tile in path:
		var target_position = grid_to_pixel(next_tile)
		var tween = create_tween()

		tween.tween_method(
			set_player_pixel_position,
			player_pixel_position,
			target_position,
			MOVE_DURATION)

		await tween.finished
		player_grid_position = next_tile
		queue_redraw()

	is_moving = false
	print("MOVEMENT COMPLETED")

	print(
		"NEW POSITION: ",
		player_grid_position)

func update_combat_ui() -> void:

	# PANEL CONTROL LAMA DISEMBUNYIKAN (SUDAH ADA PANEL YANG DIGAMBAR DI KANAN)
	player_stats_panel.visible = false
	action_menu_panel.visible = false

	if not is_selected:
		end_turn_confirmation_pending = false
		end_turn_button.text = "END TURN"
		return

	var player_data: Dictionary = GameManager.get_player_data()

	player_name_label.text = "%s %s" % [
		str(player_data.get("race", "Unknown")),
		str(player_data.get("class", "Adventurer"))]

	player_hp_label.text = "HP: %s / %s" % [
		str(player_data.get("hp", 0)),
		str(player_data.get("max_hp", 0))]

	player_ac_label.text = "AC: %s" % str(GameManager.get_player_stat("ac"))

	player_atk_label.text = "ATK: %s" % str(player_data.get("attack", 0))

	player_status_label.text = "Turn: %s | Movement: %s | Attack: %s" % [
		str(current_turn_number),
		"Used" if player_movement_used else "Available",
		"Used" if player_attack_used else "Available"]


func on_movement_button_pressed() -> void:
	action_menu_title.text = "MOVEMENT SELECTED"


func on_main_action_button_pressed() -> void:
	action_menu_title.text = "MAIN ACTION SELECTED"


func on_bonus_action_button_pressed() -> void:
	action_menu_title.text = "BONUS ACTION SELECTED"


func on_end_turn_button_pressed() -> void:
	if not end_turn_confirmation_pending:
		end_turn_confirmation_pending = true
		end_turn_button.text = "CONFIRM END TURN"
		action_menu_title.text = "Confirm ending your turn?"
		return

	end_turn_confirmation_pending = false
	end_turn_button.text = "END TURN"
	end_player_turn()
