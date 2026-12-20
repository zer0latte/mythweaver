extends Node2D

# ==================================================
# MYTHWEAVER - ADEGAN PERTARUNGAN (main.gd)
# MOBILE FIRST / GODOT 4.8
#
# ISI FILE (urut dari atas ke bawah):
#   1. KONSTANTA
#   2. STATE (VARIABEL)
#   3. INISIALISASI
#   4. ALUR GILIRAN (PEMAIN -> MUSUH -> PEMAIN)
#   5. GILIRAN MUSUH
#   6. AKHIR PERTARUNGAN (MENANG / KALAH)
#   7. SERANGAN PEMAIN
#   8. UTILITAS GRID & PENCARIAN JALUR
#   9. SELEKSI
#  10. GERAKAN PEMAIN
#  11. INPUT
#  12. GAMBAR (_draw)
#  13. HUD (JEMBATAN KE combat_hud.gd)
# ==================================================


# ==================================================
# 1. KONSTANTA
# ==================================================

# FASE GILIRAN (PAKAI KONSTANTA INI, JANGAN KETIK ULANG STRING-NYA)

const PHASE_PLAYER: String = "PLAYER"
const PHASE_ENEMY: String = "ENEMY"
const PHASE_VICTORY: String = "VICTORY"
const PHASE_DEFEAT: String = "DEFEAT"

# COMMAND STATE MACHINE (A3b)
enum CommandState {
	PLAYER_READY,
	ACTION_MENU,
	BONUS_MENU,
	MOVE_SELECTION,
	MOVE_CONFIRMATION,
	MOVING,
	ATTACK_CONFIRMATION,
	ENEMY_TURN,
	VICTORY,
	DEFEAT
}

# PENGATURAN GILIRAN

const AUTO_SELECT_ON_TURN_START: bool = true # false = pemain tap token sendiri
const ENEMY_TURN_DELAY: float = 1.0
const ENEMY_STEP_DELAY: float = 0.2
const MOVE_DURATION: float = 0.15

# GRID

const TILE_SIZE = 64
const GRID_WIDTH = 12
const GRID_HEIGHT = 8
const GRID_ORIGIN = Vector2(80, 80)

# RINTANGAN SEMENTARA

const BLOCKED_TILES = [
	Vector2i(5, 2),
	Vector2i(5, 3),
	Vector2i(5, 4),
	Vector2i(8, 5),
	Vector2i(8, 6)]

# HUD (TOMBOL & PANEL ADA DI combat_hud.gd)

const CombatHud = preload("res://scripts/main/combat_hud.gd")


# ==================================================
# 2. STATE (VARIABEL)
# ==================================================

# POSISI KARAKTER

var player_grid_position: Vector2i = Vector2i(2, 2)
var player_pixel_position: Vector2 = Vector2.ZERO

var enemy_grid_position: Vector2i = Vector2i(9, 3)

# MUSUH PERTAMA (SEMENTARA, AKAN DIPINDAH KE DATA DI FASE C)

var enemy_data: Dictionary = {
	"name": "Goblin Scout",
	"max_hp": 12,
	"hp": 12,
	"attack": 4,
	"defense": 1,
	"ac": 13,
	"attack_range": 1,
	"movement": 3}

# ALUR GILIRAN

var current_turn_phase: String = PHASE_PLAYER
var current_turn_number: int = 1
var movement_remaining: int = 0
var player_movement_used: bool = false
var player_attack_used: bool = false

# SELEKSI & KONFIRMASI

var is_selected: bool = false
var selected_status_token: String = "none"
var enemy_status_visible: bool = false
var attack_pending: bool = false
var is_moving: bool = false

# PREVIEW GERAKAN

var selected_destination: Vector2i = Vector2i(-1, -1)
var proposed_path: Array[Vector2i] = []
var movement_distance: int = 0

# PESAN & LAYAR HASIL

var combat_message: String = "Combat Ready"
var result_layer: CanvasLayer = null

# HUD

var hud: CombatHud = null
var hud_menu: String = "" # "", "action", "bonus"
var command_state: CommandState = CommandState.PLAYER_READY

# ==================================================
# 3. INISIALISASI
# ==================================================

func _ready() -> void:

	player_pixel_position = grid_to_pixel(
		player_grid_position)

	# NODE HUD LAMA (CombatUI) SUDAH TIDAK DIPAKAI - SEMBUNYIKAN
	# (BOLEH DIHAPUS DARI SCENE; KODE INI AMAN JIKA NODE-NYA TIDAK ADA)

	var old_ui: CanvasLayer = get_node_or_null("CombatUI")

	if old_ui != null:
		old_ui.visible = false

	# HUD BARU (NODE CONTROL, DIBANGUN LEWAT KODE)

	hud = CombatHud.new()
	add_child(hud)
	hud.command_pressed.connect(_on_hud_command)

	print("================================")
	print("MYTHWEAVER - COMBAT SCENE")
	print("================================")

	begin_player_turn("Your turn begins!")



func _process(_delta: float) -> void:

	_sync_command_state()

	if hud != null:
		hud.update_state(build_hud_state())


# ==================================================
# A3b. COMMAND STATE MACHINE
# ==================================================

func _sync_command_state() -> void:
	# State diturunkan dari kondisi gameplay yang sudah ada,
	# supaya tidak menggandakan/menyelisihkan flag lama.
	if current_turn_phase == PHASE_VICTORY:
		command_state = CommandState.VICTORY
	elif current_turn_phase == PHASE_DEFEAT:
		command_state = CommandState.DEFEAT
	elif current_turn_phase == PHASE_ENEMY:
		command_state = CommandState.ENEMY_TURN
	elif is_moving:
		command_state = CommandState.MOVING
	elif attack_pending:
		command_state = CommandState.ATTACK_CONFIRMATION
	elif hud_menu == "action":
		command_state = CommandState.ACTION_MENU
	elif hud_menu == "bonus":
		command_state = CommandState.BONUS_MENU
	elif not proposed_path.is_empty():
		command_state = CommandState.MOVE_CONFIRMATION
	elif is_selected and current_turn_phase == PHASE_PLAYER:
		command_state = CommandState.MOVE_SELECTION
	else:
		command_state = CommandState.PLAYER_READY


func get_command_state_name() -> String:
	_sync_command_state()
	return CommandState.keys()[command_state]


# ==================================================
# 4. ALUR GILIRAN (PEMAIN -> MUSUH -> PEMAIN)
# ==================================================

func get_player_movement_max() -> int:
	return maxi(
		GameManager.get_player_stat("movement"),
		1)


func get_player_movement_limit() -> int:
	return movement_remaining


func end_player_turn() -> void:

	if current_turn_phase != PHASE_PLAYER:
		return

	if is_moving:
		return

	# BERSIHKAN SEMUA SELEKSI (TOKEN, PANEL STATUS, PREVIEW) SAAT GILIRAN BERAKHIR

	clear_all_selection()

	current_turn_phase = PHASE_ENEMY

	print("================================")
	print("ENEMY TURN")
	print("TURN: ", current_turn_number)
	print("================================")

	queue_redraw()

	await get_tree().create_timer(ENEMY_TURN_DELAY).timeout

	# ENEMY ACTS ONLY IF STILL ALIVE

	var enemy_summary: String = ""

	if int(enemy_data["hp"]) > 0:
		enemy_summary = await enemy_take_turn()

	# DEFEAT CHECK

	if GameManager.get_player_stat("hp") <= 0:
		combat_message = "YOU HAVE FALLEN..."
		print("PLAYER DEFEATED")
		end_combat(PHASE_DEFEAT)
		return

	# NEW PLAYER TURN

	current_turn_number += 1

	var turn_message: String = "Your turn begins!"

	if enemy_summary != "":
		turn_message = enemy_summary

	begin_player_turn(turn_message)


func begin_player_turn(message: String) -> void:

	current_turn_phase = PHASE_PLAYER
	player_movement_used = false
	player_attack_used = false
	movement_remaining = get_player_movement_max()
	attack_pending = false
	hud_menu = ""

	clear_destination()

	# PEMAIN OTOMATIS TERPILIH DI AWAL GILIRANNYA

	if AUTO_SELECT_ON_TURN_START:
		is_selected = true
		selected_status_token = "player"

	combat_message = message

	print("================================")
	print("PLAYER TURN")
	print("TURN: ", current_turn_number)
	print("================================")

	queue_redraw()



# ==================================================
# 5. GILIRAN MUSUH
# ==================================================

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



# ==================================================
# 6. AKHIR PERTARUNGAN (MENANG / KALAH)
# ==================================================

func end_combat(result: String) -> void:

	# JANGAN DIPANGGIL DUA KALI

	if current_turn_phase == PHASE_VICTORY or current_turn_phase == PHASE_DEFEAT:
		return

	current_turn_phase = result
	clear_all_selection()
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

	if result == PHASE_VICTORY:
		title.text = "VICTORY!"
		title.add_theme_color_override("font_color", Color(0.4, 0.9, 0.4))
		subtitle.text = "The %s has been defeated." % str(enemy_data["name"])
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



# ==================================================
# 7. SERANGAN PEMAIN
# ==================================================

func request_attack() -> void:

	# DIPANGGIL SAAT PEMAIN YANG TERPILIH MENEKAN MUSUH

	if current_turn_phase != PHASE_PLAYER:
		return

	if is_moving:
		return

	if int(enemy_data["hp"]) <= 0:
		combat_message = "%s is defeated!" % str(enemy_data["name"])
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

	if current_turn_phase != PHASE_PLAYER:
		return

	if is_moving:
		return

	if player_attack_used:
		combat_message = "Attack action already used!"
		queue_redraw()
		return

	if int(enemy_data["hp"]) <= 0:
		combat_message = "%s is defeated!" % str(enemy_data["name"])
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

	if get_enemy_distance_to_player() > player_range:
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
			combat_message = "%s DEFEATED!" % str(enemy_data["name"]).to_upper()
			print(str(enemy_data["name"]).to_upper(), " DEFEATED!")
			end_combat(PHASE_VICTORY)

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
# 8. UTILITAS GRID & PENCARIAN JALUR (BFS)
# ==================================================

func grid_to_pixel(tile: Vector2i) -> Vector2:

	return GRID_ORIGIN + Vector2(
		tile.x * TILE_SIZE + TILE_SIZE / 2.0,
		tile.y * TILE_SIZE + TILE_SIZE / 2.0)


func tile_to_rect(tile: Vector2i) -> Rect2:

	return Rect2(
		GRID_ORIGIN + Vector2(
			tile.x * TILE_SIZE,
			tile.y * TILE_SIZE),
		Vector2(TILE_SIZE, TILE_SIZE))


func is_inside_grid(tile: Vector2i) -> bool:

	return (
		tile.x >= 0
		and tile.x < GRID_WIDTH
		and tile.y >= 0
		and tile.y < GRID_HEIGHT)


func is_tile_walkable(tile: Vector2i) -> bool:

	if not is_inside_grid(tile):
		return false

	if BLOCKED_TILES.has(tile):
		return false

	if tile == enemy_grid_position:
		return false

	return true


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
# 9. SELEKSI
# ==================================================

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


func clear_all_selection() -> void:

	is_selected = false
	selected_status_token = "none"
	enemy_status_visible = false
	attack_pending = false
	hud_menu = ""

	clear_destination()



# ==================================================
# 10. GERAKAN PEMAIN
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



# ==================================================
# 11. INPUT
# ==================================================

func _unhandled_input(event: InputEvent) -> void:

	if is_moving:
		return

	if current_turn_phase != PHASE_PLAYER:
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

	# CATATAN: SENTUHAN LAYAR SUDAH OTOMATIS DIUBAH GODOT MENJADI KLIK MOUSE
	# (PENGATURAN "EMULATE MOUSE FROM TOUCH"). MEMPROSES InputEventScreenTouch
	# JUGA AKAN MEMANGGIL handle_tap() DUA KALI PER SENTUHAN DI HP.


func handle_tap(tap_pos: Vector2) -> void:

	# SELAMA MENUNGGU KONFIRMASI SERANGAN, TAP DI PETA DIABAIKAN
	# (KONFIRMASI / BATAL LEWAT TOMBOL DI HUD)

	if attack_pending:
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
				cancel_selection()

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
# 12. GAMBAR (_draw)
# ==================================================

func _draw() -> void:

	draw_title()
	draw_grid()
	draw_move_preview()
	draw_player_token()
	draw_enemy_token()
	draw_selection_rings()
	draw_attack_target_ring()


func draw_title() -> void:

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


func draw_grid() -> void:

	for x in range(GRID_WIDTH):

		for y in range(GRID_HEIGHT):

			var tile: Vector2i = Vector2i(x, y)
			var tile_rect: Rect2 = tile_to_rect(tile)

			# DUNGEON STONE FLOOR

			var tile_color: Color = Color(0.20, 0.22, 0.27)

			if (x + y) % 2 == 0:
				tile_color = Color(0.25, 0.27, 0.32)

			# MOSSY TERRAIN VARIATION

			if (x * 3 + y * 7) % 11 == 0:
				tile_color = Color(0.20, 0.29, 0.25)

			draw_rect(tile_rect, tile_color)

			draw_rect(
				tile_rect,
				Color(0.40, 0.45, 0.38),
				false,
				1.0)

			# BLOCKED TILES (BATU)

			if BLOCKED_TILES.has(tile):
				draw_rock(tile_rect.position)


func draw_rock(tile_position: Vector2) -> void:

	# BACKGROUND TILE

	draw_rect(
		Rect2(tile_position, Vector2(TILE_SIZE, TILE_SIZE)),
		Color(0.12, 0.12, 0.15))

	# MAIN ROCK SHAPE

	draw_colored_polygon(
		PackedVector2Array([
			tile_position + Vector2(8, 50),
			tile_position + Vector2(12, 20),
			tile_position + Vector2(27, 8),
			tile_position + Vector2(47, 18),
			tile_position + Vector2(55, 48),
			tile_position + Vector2(38, 56)]),
		Color(0.40, 0.42, 0.46))

	# ROCK HIGHLIGHT

	draw_line(
		tile_position + Vector2(15, 22),
		tile_position + Vector2(28, 10),
		Color(0.62, 0.64, 0.68),
		3.0)

	# ROCK SHADOW (HANYA DI TILE BATU)

	draw_line(
		tile_position + Vector2(38, 56),
		tile_position + Vector2(55, 48),
		Color(0.18, 0.18, 0.22),
		3.0)


func draw_move_preview() -> void:

	var over_limit: bool = movement_distance > get_player_movement_limit()

	# PATH PREVIEW

	if is_selected:

		var path_color: Color = Color(0.1, 0.55, 0.9, 0.35)

		if over_limit:
			path_color = Color(0.9, 0.15, 0.1, 0.35)

		for tile in proposed_path:
			draw_rect(tile_to_rect(tile), path_color)

	# DESTINATION PREVIEW

	if is_inside_grid(selected_destination):

		var destination_color: Color = Color.GREEN

		if over_limit:
			destination_color = Color.RED

		var destination_rect: Rect2 = tile_to_rect(selected_destination)

		draw_rect(
			destination_rect,
			Color(destination_color, 0.30))

		draw_rect(
			destination_rect,
			destination_color,
			false,
			3.0)


func draw_player_token() -> void:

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


func draw_enemy_token() -> void:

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


func draw_selection_rings() -> void:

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
			grid_to_pixel(enemy_grid_position),
			29,
			0,
			TAU,
			48,
			Color.YELLOW,
			3.0)


func draw_attack_target_ring() -> void:

	# LINGKARAN MERAH DI TARGET SAAT MENUNGGU KONFIRMASI SERANGAN

	if attack_pending:

		draw_arc(
			grid_to_pixel(enemy_grid_position),
			29,
			0,
			TAU,
			48,
			Color.RED,
			3.0)


# ==================================================
# 13. HUD (JEMBATAN KE combat_hud.gd)
# ==================================================

func build_hud_state() -> Dictionary:

	var is_player_phase: bool = current_turn_phase == PHASE_PLAYER
	var has_path: bool = not proposed_path.is_empty()
	var over_limit: bool = movement_distance > get_player_movement_limit()

	# PANEL KONTEKS: GERAK / SERANG

	var context_title: String = "MOVEMENT"
	var context_info: String = "Select Character"
	var context_color: Color = Color.WHITE

	if attack_pending:

		context_title = "ATTACK"
		context_info = "%s?  d20 + %d vs AC %d" % [
			str(enemy_data["name"]),
			GameManager.get_player_stat("attack"),
			int(enemy_data.get("ac", 10))]

	elif has_path:

		context_info = "Distance: %d / %d tiles" % [
			movement_distance,
			get_player_movement_limit()]

		if over_limit:
			context_color = Color(1.0, 0.35, 0.3)
		else:
			context_color = Color(0.4, 1.0, 0.4)

	elif player_movement_used:

		context_info = "Movement used - End Turn"
		context_color = Color(1.0, 0.6, 0.2)

	elif is_selected:

		context_info = "Choose destination"

	return {
		"turn_text": "TURN %d - %s" % [current_turn_number, current_turn_phase],
		"command_state": get_command_state_name(),
		"commands_visible": is_player_phase,

		"player_visible": selected_status_token == "player",
		"player_title": "%s - %s" % [GameManager.selected_class, GameManager.selected_race],
		"player_hp": GameManager.get_player_stat("hp"),
		"player_max_hp": GameManager.get_player_stat("max_hp"),
		"player_stats": "ATK %d  DEF %d  AC %d  RNG %d" % [
			GameManager.get_player_stat("attack"),
			GameManager.get_player_stat("defense"),
			GameManager.get_player_stat("ac"),
			GameManager.get_player_stat("attack_range")],

		"context_title": context_title,
		"context_info": context_info,
		"context_color": context_color,
		"status_line": "Moves left: %d/%d   Attack: %s" % [
			movement_remaining,
			get_player_movement_max(),
			"Used" if player_attack_used else "Ready"],
		"show_context_buttons": attack_pending or has_path,
		"confirm_text": "ATTACK" if attack_pending else "CONFIRM",
		"confirm_enabled": attack_pending or not over_limit,

		"enemy_visible": enemy_status_visible,
		"enemy_title": "ENEMY: %s" % str(enemy_data["name"]),
		"enemy_hp": int(enemy_data["hp"]),
		"enemy_max_hp": int(enemy_data["max_hp"]),
		"enemy_stats": "ATK %d  DEF %d  AC %d" % [
			int(enemy_data["attack"]),
			int(enemy_data["defense"]),
			int(enemy_data["ac"])],

		"menu": hud_menu,
		"move_enabled": not player_movement_used,
		"action_enabled": not player_attack_used,
		"back_visible": hud_menu != "" or attack_pending or has_path,

		"message": combat_message}


func _on_hud_command(command: String) -> void:

	_sync_command_state()

	# COMMAND DITOLAK SAAT STATE TIDAK MENGIZINKAN INPUT HUD.
	# Confirmation state hanya menerima confirm/cancel/back.
	if command_state == CommandState.MOVING:
		return
	if command_state == CommandState.ATTACK_CONFIRMATION:
		if command not in ["confirm", "cancel", "back"]:
			return
	if command_state in [CommandState.ENEMY_TURN, CommandState.VICTORY, CommandState.DEFEAT]:
		return

	# PERINTAH DARI TOMBOL HUD HANYA SAAT GILIRAN PEMAIN

	if current_turn_phase != PHASE_PLAYER:
		return

	if is_moving:
		return

	match command:

		"end_turn":
			end_player_turn()

		"confirm":
			if attack_pending:
				confirm_attack()
			else:
				confirm_movement()

		"cancel":
			if attack_pending:
				cancel_attack()
			else:
				clear_destination()
				print("DESTINATION CLEARED")

		"move":
			hud_menu = ""
			is_selected = true
			selected_status_token = "player"
			combat_message = "Tap a tile to choose a destination."

		"action":
			hud_menu = "" if hud_menu == "action" else "action"

		"bonus":
			hud_menu = "" if hud_menu == "bonus" else "bonus"

		"ability_attack":
			hud_menu = ""
			enemy_status_visible = true
			request_attack()

		"back":
			if hud_menu != "":
				hud_menu = ""
			elif attack_pending:
				cancel_attack()
			else:
				clear_destination()

	queue_redraw()
