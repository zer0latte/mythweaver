extends SceneTree

# TES REGRESI COMBAT (T-012). Cara menjalankan: tests/README.md
# Mengunci perilaku saat ini.

const MAIN_SCENE: String = "res://scenes/main/main.tscn"
const TIME_SCALE: float = 10.0 # percepat jeda giliran musuh
const WATCHDOG_SECONDS: float = 250.0
const TEST_SAVE: String = "user://savegame_test.dat"

# Angka CmdState di main.gd (urutan enum)
const IDLE: int = 0
const MOVE_SELECT: int = 1
const ACTION_MENU: int = 2
const BONUS_MENU: int = 3
const CONFIRM_ATTACK: int = 4
const CONFIRM_END_TURN: int = 5
const MOVING: int = 6

var gm: Node
var m: Node2D
var checks: int = 0
var failures: Array[String] = []
var current_test: String = ""
var reached_end: bool = false


func _initialize() -> void:
	# Pemain selalu duluan supaya tes combat pasti (kait T-025b)
	load("res://scripts/main/main.gd").test_player_first = true
	run.call_deferred()


func run() -> void:
	gm = root.get_node("GameManager")
	root.size = Vector2i(1280, 720)
	# T-109: tes tidak boleh menimpa atau menghapus save asli pemain
	gm.save_path = TEST_SAVE
	Engine.time_scale = TIME_SCALE
	create_timer(WATCHDOG_SECONDS, true, false, true).timeout.connect(_on_watchdog)

	var names: Array[String] = []
	for method in get_script().get_script_method_list():
		if str(method["name"]).begins_with("test_"):
			names.append(method["name"])

	for test_name in names:
		current_test = test_name
		reached_end = false
		var before: int = failures.size()
		await setup()
		await call(test_name)
		if not reached_end:
			failures.append("%s: berhenti di tengah (lihat SCRIPT ERROR di atas)" % test_name)
		await teardown()
		print("[%s] %s" % ["LOLOS" if failures.size() == before else "GAGAL", test_name])

	gm.delete_save()
	print("\n==== HASIL ====")
	print("Tes: %d | Pemeriksaan: %d | Gagal: %d" % [names.size(), checks, failures.size()])
	for failure in failures:
		print("  GAGAL -> ", failure)
	quit(0 if failures.is_empty() else 1)


func _on_watchdog() -> void:
	print("\nGAGAL: tes macet di ", current_test)
	quit(2)


# Tiap tes mulai dari scene combat baru: Fighter Human
func setup(class_id: String = "Fighter", race_id: String = "Human") -> void:
	gm.reset_game()
	gm.select_class(class_id)
	gm.select_race(race_id)
	reset_rage_static()
	m = load(MAIN_SCENE).instantiate()
	root.add_child(m)
	current_scene = m
	keep_only_goblin()
	await process_frame


func teardown() -> void:
	if is_instance_valid(current_scene):
		current_scene.queue_free()
	await process_frame
	await process_frame


# ==================================================
# ADAPTER: SATU-SATUNYA TEMPAT YANG MENYENTUH DATA MUSUH.
# Sejak T-008 musuh ada di daftar m.enemies. index 0 = Goblin pertama.
# ==================================================

func enemy_pos(index: int = 0) -> Vector2i:
	return m.enemies[index]["grid_position"]

func set_enemy_pos(tile: Vector2i, index: int = 0) -> void:
	m.enemies[index]["grid_position"] = tile

func enemy_hp(index: int = 0) -> int:
	return int(m.enemies[index]["hp"])

func set_enemy_stat(key: String, value: int, index: int = 0) -> void:
	m.enemies[index][key] = value

func set_enemy_damage(notation: String, index: int = 0) -> void:
	m.enemies[index]["damage"] = notation

# Musuh yang pasti kena (selama d20 bukan 1) dengan damage tepat
func make_enemy_strong(damage: int, index: int = 0) -> void:
	set_enemy_stat("attack_bonus", 100, index)
	set_enemy_damage("0d6+%d" % damage, index)

# Tes perilaku dasar memakai Goblin saja supaya hasilnya pasti
func keep_only_goblin() -> void:
	m.enemies.resize(1)

# Scene combat asli, dengan semua musuh (dipakai tes T-005)
func setup_full(class_id: String = "Fighter") -> void:
	await teardown()
	gm.reset_game()
	gm.select_class(class_id)
	m = load(MAIN_SCENE).instantiate()
	root.add_child(m)
	current_scene = m
	await process_frame

# Rage terpakai disimpan static di main.gd; tanpa ini terbawa antar tes
func reset_rage_static() -> void:
	var script: GDScript = load("res://scripts/main/main.gd")
	script.rage_spent_entering = 0
	script.rage_entering_id = ""

# Musuh tambahan untuk tes: salinan Goblin pertama dengan nama lain
func add_enemy(enemy_name: String, tile: Vector2i) -> void:
	var enemy: Dictionary = m.enemies[0].duplicate(true)
	enemy["name"] = enemy_name
	enemy["grid_position"] = tile
	m.enemies.append(enemy)


# ==================================================
# PEMBANTU
# ==================================================

func check(condition: bool, label: String) -> void:
	checks += 1
	if not condition:
		failures.append("%s: %s" % [current_test, label])

func hud() -> Dictionary:
	return m.build_hud_state()

func place(player: Vector2i, enemy: Vector2i) -> void:
	m.player_grid_position = player
	m.player_pixel_position = m.grid_to_pixel(player)
	set_enemy_pos(enemy)

# corner = geser dari pusat tile (untuk tes tap di pojok)
func tap(tile: Vector2i, corner: Vector2 = Vector2.ZERO) -> void:
	m.handle_tap(m.grid_to_pixel(tile) + corner)

func press_key(code: int) -> void:
	var event: InputEventKey = InputEventKey.new()
	event.keycode = code
	event.pressed = true
	m._unhandled_input(event)

func back() -> void:
	m.notification(Node.NOTIFICATION_WM_GO_BACK_REQUEST)

# Cari seed yang membuat lemparan d20 berikutnya persis seperti yang diminta
func force_d20(values: Array) -> void:
	var probe: RandomNumberGenerator = RandomNumberGenerator.new()
	for candidate in range(1, 200000):
		probe.seed = candidate
		var found: bool = true
		for value in values:
			if probe.randi_range(1, 20) != value:
				found = false
				break
		if found:
			m.dice.set_seed(candidate)
			return
	check(false, "seed untuk d20 %s tidak ketemu" % [values])

func wait(seconds: float) -> void:
	await create_timer(seconds).timeout

func wait_until_idle() -> void:
	while m.cmd_state == MOVING or m.current_turn_phase == "ENEMY":
		await process_frame


# ==================================================
# TES
# ==================================================

func test_01_data_karakter() -> void:
	check(gm.get_player_stat("max_hp") == 12, "Fighter Human HP 12")
	check(gm.get_player_stat("attack_bonus") == 5, "Fighter Human ATK +5")
	check(gm.player_data["damage"] == "2d6+3", "greatsword 2d6+3")
	check(gm.get_player_stat("ac") == 16, "AC 16: chain mail, tanpa shield")
	check(gm.get_player_stat("attack_range") == 1, "Fighter Human range 1")
	gm.select_race("Elf")
	check(gm.get_player_stat("attack_range") == 1, "Fighter Elf range 1 (T-009)")
	check(gm.get_player_stat("attack_bonus") == 4, "Fighter Elf ATK +4 (tanpa bonus STR)")
	gm.select_class("Ranger")
	check(gm.get_player_stat("attack_range") == 4, "Ranger Elf range 4")
	reached_end = true


func test_02_awal_combat() -> void:
	await setup_full()
	check(m.current_turn_phase == "PLAYER", "fase awal PLAYER")
	check(m.current_turn_number == 1, "turn 1")
	check(m.cmd_state == MOVE_SELECT, "pemain otomatis terpilih")
	check(m.movement_remaining == 6, "gerak 6")
	check(not m.player_attack_used, "serangan masih ada")
	check(m.enemies.size() == 2, "combat mulai dengan 2 musuh")
	check(m.enemies[1]["name"] == "Skeleton Archer" and enemy_pos(1) == Vector2i(15, 4), "Archer di (15,4)")
	check(enemy_hp(1) == 13 and int(m.enemies[1]["attack_range"]) == 16, "Archer HP 13, range 16")
	check(enemy_hp() == 7, "Goblin HP 7")
	reached_end = true


func test_03_pathfinding_dan_rintangan() -> void:
	check(not m.is_tile_walkable(m.BLOCKED_TILES[0]), "batu tidak bisa dilewati")
	check(not m.is_tile_walkable(m.WATER_TILES[0]), "air tidak bisa dilewati")
	check(not m.is_tile_walkable(enemy_pos()), "tile musuh terblokir")
	check(not m.is_tile_walkable(Vector2i(-1, 0)), "luar grid ditolak")
	check(m.find_path(m.player_grid_position, m.BLOCKED_TILES[0]).is_empty(), "tidak ada jalur ke batu")
	for tile in m.get_reachable_tiles():
		var path: Array = m.find_path(m.player_grid_position, tile)
		if path.is_empty() or path.size() > m.movement_remaining:
			check(false, "highlight biru %s tidak cocok dengan find_path" % tile)
			break
	reached_end = true


func test_04_preview_dan_gerak() -> void:
	place(Vector2i(3, 5), Vector2i(15, 10))
	tap(Vector2i(5, 5))
	check(m.selected_destination == Vector2i(5, 5), "tap memilih tujuan")
	check(m.player_grid_position == Vector2i(3, 5), "preview belum memindahkan pemain")
	check(hud()["show_context_buttons"], "tombol CONFIRM muncul")
	m._on_hud_command("confirm")
	check(m.cmd_state == MOVING, "state MOVING saat berjalan")
	await wait_until_idle()
	check(m.player_grid_position == Vector2i(5, 5), "pemain sampai tujuan")
	check(m.movement_remaining == 4, "sisa gerak 4")
	check(m.cmd_state == MOVE_SELECT, "tetap terpilih setelah jalan")
	reached_end = true


func test_05_melebihi_jatah_gerak() -> void:
	place(Vector2i(3, 5), Vector2i(15, 10))
	m.movement_remaining = 1
	tap(Vector2i(6, 5))
	check(not hud()["confirm_enabled"], "CONFIRM mati bila kejauhan")
	press_key(KEY_ENTER)
	check(m.player_grid_position == Vector2i(3, 5) and m.movement_remaining == 1, "Enter tidak memindahkan")
	reached_end = true


func test_06_tile_tak_terjangkau() -> void:
	for blocked in [m.BLOCKED_TILES[0], m.WATER_TILES[0]]:
		tap(Vector2i(4, 5))
		tap(blocked)
		check(m.proposed_path.is_empty(), "preview lama dibuang (%s)" % blocked)
		check(hud()["message"] == "Can't reach that tile.", "pesan tampil (%s)" % blocked)
	reached_end = true


func test_07_keyboard() -> void:
	place(Vector2i(3, 5), Vector2i(4, 5))
	press_key(KEY_D)
	check(m.proposed_path.is_empty(), "kursor tidak masuk tile musuh")
	press_key(KEY_A)
	check(m.selected_destination == Vector2i(2, 5), "A memilih tile kiri")
	press_key(KEY_ESCAPE)
	check(m.proposed_path.is_empty() and m.cmd_state == MOVE_SELECT, "Esc menghapus preview")
	press_key(KEY_ESCAPE)
	check(m.cmd_state == IDLE, "Esc kedua batal pilih")
	reached_end = true


func test_08_pilih_token_dan_kartu_musuh() -> void:
	tap(m.player_grid_position)
	check(m.cmd_state == IDLE, "tap token sendiri = batal pilih")
	tap(enemy_pos())
	check(hud()["enemy_visible"], "tap musuh saat IDLE = kartu muncul")
	m._on_hud_command("close_enemy")
	check(not hud()["enemy_visible"], "tombol X menutup kartu")
	tap(m.player_grid_position)
	check(m.cmd_state == MOVE_SELECT, "tap token = terpilih lagi")
	reached_end = true


func test_09_serang_di_luar_jangkauan() -> void:
	place(Vector2i(3, 5), Vector2i(6, 5))
	tap(enemy_pos())
	check(m.cmd_state == MOVE_SELECT, "tidak masuk konfirmasi")
	check(hud()["message"] == "Target is out of range!", "pesan di luar jangkauan")
	check(not m.player_attack_used, "serangan tidak terpakai")
	reached_end = true


func test_10_tap_pojok_dan_batal_serang() -> void:
	place(Vector2i(3, 5), Vector2i(4, 5))
	for corner in [Vector2(-31, -31), Vector2(31, -31), Vector2(-31, 31), Vector2(31, 31)]:
		tap(enemy_pos(), corner)
		check(m.cmd_state == CONFIRM_ATTACK, "pojok %s membuka konfirmasi (T-007)" % corner)
		m._on_hud_command("cancel")
	check(m.cmd_state == MOVE_SELECT and not m.player_attack_used, "batal tidak memakai serangan")
	reached_end = true


func test_11_serangan_kena() -> void:
	place(Vector2i(3, 5), Vector2i(4, 4)) # diagonal = bersebelahan
	set_enemy_stat("hp", 100)
	force_d20([10]) # 10 + 5 = 15 vs AC 15
	tap(enemy_pos())
	m._on_hud_command("confirm")
	var left: int = enemy_hp()
	check(100 - left >= 4 and 100 - left <= 11, "damage 1d8+3 (dapat %d)" % (100 - left))
	check(m.player_attack_used, "serangan terpakai")
	check(not hud()["action_enabled"], "tombol ACTION mati")
	tap(enemy_pos())
	check(m.cmd_state != CONFIRM_ATTACK and enemy_hp() == left, "tidak bisa serang dua kali")
	reached_end = true


func test_12_serangan_meleset() -> void:
	place(Vector2i(3, 5), Vector2i(4, 5))
	force_d20([9]) # 9 + 5 = 14 vs AC 15
	m._on_hud_command("action")
	m._on_hud_command("ability_attack")
	m._on_hud_command("confirm")
	check(enemy_hp() == 7, "HP musuh tetap")
	check(m.player_attack_used, "meleset tetap memakai serangan")
	check(str(hud()["message"]) == "d20 (9) +5 = 14 vs AC 15 - MISS", "pesan MISS lengkap")
	reached_end = true


func test_13_end_turn_butuh_dua_tekan() -> void:
	m._on_hud_command("end_turn")
	check(m.cmd_state == CONFIRM_END_TURN and m.current_turn_phase == "PLAYER", "tekan 1 = konfirmasi")
	tap(Vector2i(4, 5))
	check(m.cmd_state == CONFIRM_END_TURN, "tap peta diabaikan")
	m._on_hud_command("cancel")
	check(m.cmd_state == MOVE_SELECT, "cancel kembali")
	reached_end = true


func test_14_giliran_musuh_mendekat() -> void:
	place(Vector2i(3, 5), Vector2i(11, 5))
	m.movement_remaining = 0
	m.player_attack_used = true
	m.end_player_turn()
	check(m.current_turn_phase == "ENEMY", "fase ENEMY")
	check(not hud()["commands_visible"], "tombol perintah disembunyikan")
	m._on_hud_command("move")
	check(m.cmd_state == IDLE, "perintah diabaikan saat giliran musuh")
	await wait_until_idle()
	check(maxi(absi(enemy_pos().x - 3), absi(enemy_pos().y - 5)) == 5, "Goblin maju 3 tile")
	check(m.current_turn_number == 2 and m.current_turn_phase == "PLAYER", "kembali ke turn 2")
	check(m.movement_remaining == 6 and not m.player_attack_used, "jatah direset")
	check(gm.get_player_stat("hp") == 12, "HP utuh")
	reached_end = true


func test_15_musuh_menyerang() -> void:
	place(Vector2i(3, 5), Vector2i(4, 5))
	make_enemy_strong(97)
	force_d20([10])
	gm.player_data["max_hp"] = 500
	gm.player_data["hp"] = 500
	m.end_player_turn()
	await wait_until_idle()
	check(gm.get_player_stat("hp") == 403, "damage diambil dari notasi musuh")
	set_enemy_stat("attack_bonus", -100)
	force_d20([10])
	m.end_player_turn()
	await wait_until_idle()
	check(gm.get_player_stat("hp") == 403, "meleset tidak mengurangi HP")
	check(str(hud()["message"]).contains("- MISS"), "pesan MISS")
	reached_end = true


func test_16_back_android() -> void:
	check(not quit_on_go_back, "Back tidak menutup game saat combat")
	place(Vector2i(3, 5), Vector2i(4, 5))
	tap(Vector2i(2, 5))
	back()
	check(m.proposed_path.is_empty() and m.cmd_state == MOVE_SELECT, "Back hapus preview")
	back()
	check(m.cmd_state == IDLE, "Back batal pilih")
	for command in ["action", "bonus", "end_turn"]:
		m._on_hud_command(command)
		back()
		check(m.cmd_state == MOVE_SELECT, "Back menutup %s" % command)
	tap(enemy_pos())
	back()
	check(m.cmd_state == MOVE_SELECT, "Back batal serang")
	m.end_player_turn()
	back()
	check(m.current_turn_phase == "ENEMY", "Back diabaikan saat giliran musuh")
	await wait_until_idle()
	reached_end = true


func test_17_menang_dan_restart() -> void:
	place(Vector2i(3, 5), Vector2i(4, 5))
	force_d20([15])
	set_enemy_stat("hp", 1)
	gm.take_damage(5)
	tap(enemy_pos())
	m._on_hud_command("confirm")
	check(enemy_hp() == 0 and m.current_turn_phase == "VICTORY", "VICTORY")
	await wait(2.0)
	check(m.result_layer != null, "layar hasil tampil")
	m._on_restart_pressed()
	await process_frame
	await process_frame
	m = current_scene
	check(m != null and m.current_turn_phase == "PLAYER" and enemy_hp() == 7, "RESTART mengulang combat")
	check(m.enemies.size() == 2 and enemy_hp(1) == 13, "RESTART memunculkan 2 musuh lagi")
	check(gm.get_player_stat("hp") == 12, "HP pulih")
	reached_end = true


func test_18_kalah_dan_main_menu() -> void:
	place(Vector2i(3, 5), Vector2i(4, 5))
	make_enemy_strong(97)
	force_d20([10])
	m.end_player_turn()
	await wait_until_idle()
	check(m.current_turn_phase == "DEFEAT", "DEFEAT")
	await wait(2.0)
	check(m.result_layer != null, "layar hasil tampil")
	m._on_result_menu_pressed()
	await process_frame
	await process_frame
	check(current_scene != null and current_scene.scene_file_path.ends_with("main_menu.tscn"), "pindah ke main menu")
	check(not quit_on_go_back, "Main menu menangani Back sendiri (tanya keluar)")
	reached_end = true


func test_19_tap_vs_geser() -> void:
	place(Vector2i(3, 5), Vector2i(15, 10))
	var start: Vector2 = m.to_global(m.grid_to_pixel(Vector2i(5, 5)))
	var button: InputEventMouseButton = InputEventMouseButton.new()
	button.button_index = MOUSE_BUTTON_LEFT
	button.position = start
	button.pressed = true
	m._unhandled_input(button)
	var motion: InputEventMouseMotion = InputEventMouseMotion.new()
	motion.position = start + Vector2(60, 0)
	motion.relative = Vector2(60, 0)
	m._unhandled_input(motion)
	button = button.duplicate()
	button.pressed = false
	m._unhandled_input(button)
	check(m.proposed_path.is_empty(), "geser peta tidak dianggap tap")
	button.position = m.to_global(m.grid_to_pixel(Vector2i(5, 5)))
	button.pressed = true
	m._unhandled_input(button)
	button.pressed = false
	m._unhandled_input(button)
	check(m.selected_destination == Vector2i(5, 5), "klik biasa memilih tujuan")
	reached_end = true


# ---------- 2 MUSUH (T-008) ----------

func test_20_dua_musuh_blokir_dan_pilih() -> void:
	place(Vector2i(3, 5), Vector2i(10, 5))
	add_enemy("Goblin B", Vector2i(10, 8))
	check(not m.is_tile_walkable(enemy_pos(0)) and not m.is_tile_walkable(enemy_pos(1)), "kedua tile terblokir")
	tap(m.player_grid_position) # batal pilih
	tap(enemy_pos(1))
	check(hud()["enemy_title"] == "ENEMY: Goblin B" and hud()["enemy_visible"], "kartu musuh kedua")
	tap(enemy_pos(0))
	check(hud()["enemy_title"] == "ENEMY: Goblin Scout" and hud()["enemy_visible"], "pindah kartu tanpa menutup")
	reached_end = true


func test_21_attack_pindah_target() -> void:
	place(Vector2i(3, 5), Vector2i(10, 5))
	add_enemy("Goblin B", Vector2i(4, 5))
	m._on_hud_command("action")
	m._on_hud_command("ability_attack")
	check(m.cmd_state == CONFIRM_ATTACK, "masuk konfirmasi")
	check(str(hud()["context_info"]).begins_with("Goblin B"), "target = musuh yang terjangkau")
	reached_end = true


func test_22_menang_setelah_semua_mati() -> void:
	place(Vector2i(3, 5), Vector2i(4, 5))
	add_enemy("Goblin B", Vector2i(2, 5))
	for i in [0, 1]:
		set_enemy_stat("ac", 1, i)
		set_enemy_stat("hp", 1, i)
	force_d20([10])
	tap(enemy_pos(0))
	m._on_hud_command("confirm")
	check(m.current_turn_phase == "PLAYER", "1 musuh mati belum menang")
	check(m.is_tile_walkable(enemy_pos(0)), "tile musuh mati bisa dilewati")
	m.player_attack_used = false # anggap giliran baru
	force_d20([10])
	tap(enemy_pos(1))
	m._on_hud_command("confirm")
	check(m.current_turn_phase == "VICTORY", "semua mati = VICTORY")
	await wait(2.0)
	reached_end = true


func test_23_semua_musuh_hidup_bergiliran() -> void:
	place(Vector2i(3, 5), Vector2i(4, 5))
	add_enemy("Goblin B", Vector2i(2, 5))
	add_enemy("Goblin Mati", Vector2i(3, 4))
	set_enemy_stat("hp", 0, 2)
	for i in [0, 1, 2]:
		make_enemy_strong(97, i)
	gm.player_data["max_hp"] = 500
	gm.player_data["hp"] = 500
	force_d20([10, 11])
	m.end_player_turn()
	await wait_until_idle()
	check(gm.get_player_stat("hp") == 306, "2 serangan x 97, musuh mati tidak ikut")
	check(str(hud()["message"]).count(" | ") == 1, "pesan dua musuh digabung")
	reached_end = true


# ---------- T-005: LINE OF SIGHT, ARCHER, R1, R2 ----------
# Batu (5,2) berada di antara (4,2) dan (6,2)

func test_24_aturan_line_of_sight() -> void:
	check(m.BLOCKED_TILES.has(Vector2i(5, 2)), "prasyarat: batu di (5,2)")
	check(not m.has_line_of_sight(Vector2i(4, 2), Vector2i(6, 2)), "batu menghalangi")
	var water: Vector2i = m.WATER_TILES[0]
	var sides: Array = [water + Vector2i(-1, 0), water + Vector2i(1, 0)]
	if m.BLOCKED_TILES.has(sides[0]) or m.BLOCKED_TILES.has(sides[1]):
		sides = [water + Vector2i(0, -1), water + Vector2i(0, 1)]
	check(m.has_line_of_sight(sides[0], sides[1]), "air tidak menghalangi")
	var asymmetric: int = 0
	for ax in range(m.GRID_WIDTH):
		for ay in range(m.GRID_HEIGHT):
			var a: Vector2i = Vector2i(ax, ay)
			for offset in [Vector2i(3, 1), Vector2i(4, 4), Vector2i(1, -3), Vector2i(4, -2)]:
				var b: Vector2i = a + offset
				if m.is_inside_grid(b) and m.has_line_of_sight(a, b) != m.has_line_of_sight(b, a):
					asymmetric += 1
	check(asymmetric == 0, "LoS sama dari dua arah (%d beda)" % asymmetric)
	reached_end = true


func test_25_b1_pemain_tidak_tembus_batu() -> void:
	await setup_full("Ranger")
	keep_only_goblin()
	place(Vector2i(4, 2), Vector2i(6, 2))
	check(not m.can_attack_enemy(m.enemies[0]), "tidak disorot merah")
	tap(enemy_pos())
	check(m.cmd_state == MOVE_SELECT and hud()["message"] == "No line of sight!", "pesan No line of sight")
	m.attack_enemy()
	check(not m.player_attack_used and enemy_hp() == 7, "attack_enemy juga menolak")
	place(Vector2i(4, 5), Vector2i(6, 5))
	tap(enemy_pos())
	check(m.cmd_state == CONFIRM_ATTACK, "tanpa batu bisa menyerang")
	reached_end = true


func test_26_archer_tidak_menembak_tembus_batu() -> void:
	await setup_full()
	m.enemies.remove_at(0) # tinggal Archer
	place(Vector2i(4, 2), Vector2i(6, 2))
	make_enemy_strong(3)
	force_d20([10])
	check(not m.can_enemy_hit(m.enemies[0]), "Archer terhalang batu")
	m.end_player_turn()
	await wait_until_idle()
	check(enemy_pos() != Vector2i(6, 2), "Archer pindah dulu")
	check(gm.get_player_stat("hp") < 12, "lalu menembak")
	check(m.has_line_of_sight(enemy_pos(), Vector2i(4, 2)), "dari tile yang punya LoS")
	reached_end = true


func test_27_archer_diam_bila_sudah_bisa_menembak() -> void:
	await setup_full()
	m.enemies.remove_at(0)
	place(Vector2i(4, 7), Vector2i(8, 7))
	make_enemy_strong(3)
	force_d20([10])
	m.end_player_turn()
	await wait_until_idle()
	check(enemy_pos() == Vector2i(8, 7), "tidak bergerak")
	check(gm.get_player_stat("hp") < 12, "menembak dari jarak 4")
	reached_end = true


func test_28_r1_musuh_terpilih_mati() -> void:
	await setup_full()
	place(Vector2i(3, 5), Vector2i(4, 5))
	force_d20([10])
	set_enemy_stat("hp", 1)
	tap(enemy_pos())
	m._on_hud_command("confirm")
	check(not hud()["enemy_visible"], "kartu dan ring tertutup")
	check(hud()["enemy_title"] == "ENEMY: Skeleton Archer", "pilihan pindah ke musuh hidup")
	check(m.current_turn_phase == "PLAYER", "belum VICTORY")
	reached_end = true


func test_29_r2_pesan_attack() -> void:
	await setup_full()
	place(Vector2i(3, 5), Vector2i(4, 5))
	set_enemy_stat("hp", 0)
	m.player_attack_used = true
	m._on_hud_command("ability_attack")
	check(hud()["message"] == "Attack action already used!", "serangan sudah dipakai")
	m.player_attack_used = false
	m._on_hud_command("ability_attack")
	check(hud()["message"] == "Target is out of range!", "musuh hidup kejauhan")
	reached_end = true


# ---------- T-004: SECOND WIND ----------

func open_bonus_menu() -> void:
	m._on_hud_command("bonus")
	await process_frame
	await process_frame

func second_wind() -> Dictionary:
	return hud()["bonus_actions"][0]

func use_wind() -> void:
	m._on_hud_command("ability:second_wind")

func set_hp(value: int) -> void:
	gm.player_data["hp"] = value


func test_30_second_wind_kontrak_dan_kelas() -> void:
	var actions: Array = hud()["bonus_actions"]
	check(actions.size() == 1, "Fighter punya 1 bonus action")
	for key in ["id", "name", "enabled", "reason"]:
		check(second_wind().has(key), "field %s ada" % key)
	check(second_wind()["id"] == "second_wind", "id benar")
	check(not second_wind()["enabled"] and second_wind()["reason"] == "HP is full", "HP penuh = nonaktif")
	for class_id in ["Wizard", "Rogue", "Ranger", "Cleric"]:
		await teardown()
		await setup(class_id)
		check(not hud()["bonus_actions"].any(func(a): return a["id"] == "second_wind"), "%s tidak punya Second Wind" % class_id)
		set_hp(1)
		use_wind()
		check(gm.get_player_stat("hp") == 1, "%s: command ditolak" % class_id)
	reached_end = true


func test_31_second_wind_dipakai() -> void:
	set_hp(1)
	await open_bonus_menu()
	use_wind()
	var healed: int = gm.get_player_stat("hp") - 1
	check(healed >= 2 and healed <= 11, "pulih 1d10+1 (dapat %d)" % healed)
	check(m.cmd_state == MOVE_SELECT, "submenu tertutup")
	check(not m.player_attack_used and m.movement_remaining == 6, "Action dan gerak utuh")
	check(str(hud()["message"]).contains("+%d HP" % healed), "pesan sesuai HP")
	check(not second_wind()["enabled"] and second_wind()["reason"] == "Already used this combat", "jadi nonaktif")
	var hp: int = gm.get_player_stat("hp")
	use_wind()
	check(gm.get_player_stat("hp") == hp, "tidak bisa dua kali")
	m.end_player_turn()
	await wait_until_idle()
	check(not second_wind()["enabled"], "tetap terpakai di turn berikutnya")
	reached_end = true


func test_32_second_wind_batas_hp() -> void:
	set_hp(11)
	use_wind()
	check(gm.get_player_stat("hp") == 12, "tidak melebihi max_hp")
	check(str(hud()["message"]).contains("+1 HP"), "pesan menyebut HP yang benar-benar pulih")
	reached_end = true


func test_33_second_wind_rentang_dadu() -> void:
	seed(12345)
	var lowest: int = 999
	var highest: int = 0
	for i in 300:
		m.second_wind_used = false
		set_hp(1)
		use_wind()
		lowest = mini(lowest, gm.get_player_stat("hp") - 1)
		highest = maxi(highest, gm.get_player_stat("hp") - 1)
	check(lowest == 2 and highest == 11, "rentang 2-11 (dapat %d-%d)" % [lowest, highest])
	randomize()
	reached_end = true


func test_34_second_wind_ditolak_tidak_hangus() -> void:
	use_wind()
	check(not m.second_wind_used, "HP penuh: jatah tidak hangus")
	set_hp(10)
	place(Vector2i(3, 7), Vector2i(15, 10))
	tap(Vector2i(5, 7))
	m._on_hud_command("confirm")
	use_wind()
	check(gm.get_player_stat("hp") == 10 and not m.second_wind_used, "ditolak saat berjalan")
	await wait_until_idle()
	m.end_player_turn()
	use_wind()
	check(not m.second_wind_used, "ditolak saat giliran musuh")
	await wait_until_idle()
	reached_end = true


func test_35_second_wind_tombol_hud() -> void:
	set_hp(5)
	await open_bonus_menu()
	var button: Button = m.hud.bonus_buttons["second_wind"]
	check(button.is_visible_in_tree() and not button.disabled, "tombol tampil dan aktif")
	check(not m.hud.bonus_label.visible, "label kosong tersembunyi")
	button.pressed.emit()
	check(gm.get_player_stat("hp") > 5, "menekan tombol memulihkan")
	await open_bonus_menu()
	check(button.disabled and button.text.contains("Already used"), "abu-abu dengan alasan")
	await teardown()
	await setup("Wizard")
	await open_bonus_menu()
	check(m.hud.bonus_buttons.is_empty() and m.hud.bonus_label.visible, "Wizard: pesan kosong")
	reached_end = true


func test_36_second_wind_restart() -> void:
	set_hp(5)
	use_wind()
	m._on_restart_pressed()
	await process_frame
	await process_frame
	m = current_scene
	check(not m.second_wind_used and gm.get_player_stat("hp") == 12, "RESTART mereset jatah dan HP")
	reached_end = true


# ---------- T-025a: DADU DAN ATURAN SRD ----------

const DiceScript: GDScript = preload("res://scripts/systems/dice.gd")
const Builder: GDScript = preload("res://scripts/systems/stat_builder.gd")


func rolls_of(values: Array) -> Array[int]:
	var result: Array[int] = []
	result.assign(values)
	return result


func test_37_dadu_notasi() -> void:
	check(DiceScript.parse("1d6+2") == {"count": 1, "sides": 6, "bonus": 2}, "1d6+2")
	check(DiceScript.parse("1d8-1") == {"count": 1, "sides": 8, "bonus": -1}, "1d8-1")
	check(DiceScript.parse(" 2d10+0 ") == {"count": 2, "sides": 10, "bonus": 0}, "spasi di tepi")
	check(DiceScript.parse("1d10") == {"count": 1, "sides": 10, "bonus": 0}, "tanpa bonus")
	for bad in ["", "d6", "1d", "abc", "1d6++2", "1d6+2x"]:
		check(DiceScript.parse(bad).is_empty(), "ditolak: '%s'" % bad)
	reached_end = true


func test_38_dadu_lemparan() -> void:
	var dice: RefCounted = DiceScript.new()
	dice.set_seed(1)
	for sides in [4, 6, 8, 10, 12, 20, 100]:
		var seen: Dictionary = {}
		for i in 3000:
			seen[dice.roll(1, sides)["total"]] = true
		check(seen.size() == sides and seen.has(1) and seen.has(sides), "d%d mencakup 1-%d" % [sides, sides])
	var result: Dictionary = dice.roll(3, 6, 2)
	var total: int = 2
	for value in result["rolls"]:
		total += value
	check(result["rolls"].size() == 3 and result["total"] == total, "total = dadu + bonus")
	check(dice.roll(1, 4, -10)["total"] == 0, "damage minimal 0")
	check(dice.damage("2d6+3")["rolls"].size() == 2, "2 dadu")
	var critical: Dictionary = dice.damage("2d6+3", true)
	check(critical["rolls"].size() == 4, "critical = dadu 2x")
	var sum: int = 3
	for value in critical["rolls"]:
		sum += value
	check(critical["total"] == sum, "critical: modifier sekali")
	var other: RefCounted = DiceScript.new()
	dice.set_seed(5)
	other.set_seed(5)
	check(dice.roll(5, 20) == other.roll(5, 20), "seed sama = hasil sama")
	check(dice.attack_test(0, 10)["rolls"].size() == 1, "normal = 1 d20")
	check(dice.attack_test(0, 10, "advantage")["rolls"].size() == 2, "advantage = 2 d20")
	reached_end = true


func test_39_aturan_serangan() -> void:
	var r: Dictionary = DiceScript.resolve_attack(rolls_of([10]), 5, 15)
	check(r["success"] and not r["critical"] and r["total"] == 15, "sama dengan AC = kena")
	check(not DiceScript.resolve_attack(rolls_of([9]), 5, 15)["success"], "di bawah AC = meleset")
	r = DiceScript.resolve_attack(rolls_of([20]), -5, 100)
	check(r["success"] and r["critical"], "natural 20 selalu kena dan critical")
	check(not DiceScript.resolve_attack(rolls_of([1]), 100, 2)["success"], "natural 1 selalu meleset")
	check(DiceScript.resolve_attack(rolls_of([4, 17]), 0, 10, "advantage")["chosen"] == 17, "advantage ambil tinggi")
	r = DiceScript.resolve_attack(rolls_of([20, 3]), 5, 10, "disadvantage")
	check(r["chosen"] == 3 and not r["critical"], "disadvantage ambil rendah")
	check(DiceScript.describe(r) == "d20 (20,3 > 3) +5 = 8 vs AC 10 - MISS", "teks disadvantage")
	check(DiceScript.describe(DiceScript.resolve_attack(rolls_of([14]), -1, 13)) == "d20 (14) -1 = 13 vs AC 13 - HIT", "teks bonus negatif")
	reached_end = true


func test_40_critical_dan_natural_1_di_combat() -> void:
	place(Vector2i(3, 5), Vector2i(4, 5))
	set_enemy_stat("hp", 100)
	set_enemy_stat("ac", 100)
	force_d20([20])
	tap(enemy_pos())
	m._on_hud_command("confirm")
	var damage: int = 100 - enemy_hp()
	check(damage >= 7 and damage <= 27, "critical 4d6+3 (dapat %d)" % damage)
	check(str(hud()["message"]).contains("CRITICAL"), "pesan CRITICAL")
	m.player_attack_used = false
	set_enemy_stat("ac", 1)
	var before: int = enemy_hp()
	force_d20([1])
	tap(enemy_pos())
	m._on_hud_command("confirm")
	check(enemy_hp() == before, "natural 1 meleset walau AC 1")
	reached_end = true


# T-101: Halfling/Gnome tidak lagi memakai senjata heavy
func test_41_disadvantage_small_heavy() -> void:
	var cases: Array = [["Ranger", "shortbow"], ["Barbarian", "battleaxe"], ["Fighter", "longsword"], ["Paladin", "longsword"]]
	for race_id in ["Halfling", "Gnome"]:
		for case in cases:
			await teardown()
			await setup(case[0], race_id)
			check(gm.player_data["weapon"]["id"] == case[1], "%s %s memakai %s" % [race_id, case[0], case[1]])
			check(not gm.player_data["attack_disadvantage"], "%s %s tanpa disadvantage" % [race_id, case[0]])
	# Mekanik disadvantage di combat tetap diuji dengan menyalakannya langsung
	await teardown()
	await setup("Ranger")
	gm.player_data["attack_disadvantage"] = true
	place(Vector2i(3, 7), Vector2i(6, 7))
	tap(enemy_pos())
	check(str(hud()["context_info"]).ends_with("(disadvantage)"), "konfirmasi menyebut disadvantage")
	force_d20([18, 2])
	m._on_hud_command("confirm")
	check(str(hud()["message"]).begins_with("d20 (18,2 > 2)"), "dua angka, ambil rendah")
	reached_end = true


func test_42_teks_kartu_hud() -> void:
	check(hud()["player_stats"] == "ATK +5  DMG 2d6+3  AC 16  RNG 1", "kartu pemain")
	check(hud()["enemy_stats"] == "ATK +4  DMG 1d6+2  AC 15", "kartu Goblin")
	reached_end = true


func test_43_damage_musuh_dari_database() -> void:
	place(Vector2i(3, 5), Vector2i(4, 5))
	set_enemy_stat("attack_bonus", 100)
	for case in [[10, 3, 8], [20, 4, 14]]:
		gm.player_data["hp"] = 100
		gm.player_data["max_hp"] = 100
		force_d20([case[0]])
		m.end_player_turn()
		await wait_until_idle()
		var damage: int = 100 - gm.get_player_stat("hp")
		check(damage >= case[1] and damage <= case[2], "d20 %d: damage %d-%d (dapat %d)" % [case[0], case[1], case[2], damage])
	reached_end = true


# Senjata dan AC diketik dari docs/TIKET_PT1.md, bukan dari weapon_database
func test_44_game_manager_sama_dengan_stat_builder() -> void:
	var weapons: Dictionary = {"Barbarian": ["greataxe", "1d12"], "Bard": ["rapier", "1d8"], "Cleric": ["greatclub", "1d8"],
		"Druid": ["quarterstaff", "1d8"], "Fighter": ["greatsword", "2d6"], "Monk": ["quarterstaff", "1d8"],
		"Paladin": ["greatsword", "2d6"], "Ranger": ["longbow", "1d8"], "Rogue": ["rapier", "1d8"],
		"Sorcerer": ["light_crossbow", "1d8"], "Warlock": ["light_crossbow", "1d8"], "Wizard": ["light_crossbow", "1d8"]}
	var small: Dictionary = {"Barbarian": ["battleaxe", "1d10"], "Fighter": ["longsword", "1d10"],
		"Paladin": ["longsword", "1d10"], "Ranger": ["shortbow", "1d6"]}
	for class_id in gm.CLASS_METADATA:
		for race_id in gm.RACE_METADATA:
			gm.select_class(class_id)
			gm.select_race(race_id)
			var tag: String = "%s %s" % [race_id, class_id]
			var want: Dictionary = Builder.build(class_id, race_id, 1)
			var weapon: Array = weapons[class_id]
			if race_id in ["Halfling", "Gnome"]:
				weapon = small.get(class_id, weapon)
			if race_id == "Dwarf" and class_id == "Cleric":
				weapon = ["warhammer", "1d10"]
			# Keempat class berperisai kini memakai senjata dua tangan: shield (+2) hilang
			var ac: int = want["ac"] - (2 if class_id in ["Cleric", "Druid", "Fighter", "Paladin"] else 0)
			check(gm.player_data["weapon"]["id"] == weapon[0], tag + " senjata")
			check(gm.get_player_stat("ac") == ac, tag + " AC")
			for key in ["max_hp", "attack_range", "movement"]:
				check(gm.get_player_stat(key) == want[key], "%s %s" % [tag, key])
			check(gm.get_player_stat("hp") == want["max_hp"], tag + " HP penuh")
			# Sorcerer, Warlock, Wizard masih menyerang dengan cantrip (dipisah di T-104)
			if class_id in ["Sorcerer", "Warlock", "Wizard"]:
				check(gm.get_player_stat("attack_bonus") == want["attack_bonus"], tag + " cantrip ATK")
				continue
			var str_mod: int = want["modifiers"]["str"]
			var dex_mod: int = want["modifiers"]["dex"]
			var mod: int = str_mod
			if class_id == "Ranger":
				mod = dex_mod
			elif class_id in ["Bard", "Rogue", "Monk"]:
				mod = maxi(str_mod, dex_mod)
			check(gm.get_player_stat("attack_bonus") == mod + 2, tag + " ATK")
			check(gm.player_data["damage"] == "%s%+d" % [weapon[1], mod], tag + " damage")
	reached_end = true


# ==================================================
# T-044: DATA KARAKTER, INITIATIVE, C4, LAYAR BUAT KARAKTER
# ==================================================

func rogue_data() -> Dictionary:
	return {"class": "Rogue", "race": "Human", "name": " Dev.2 ", "gender": "Male", "portrait_id": "",
		"method": "standard", "base_scores": load("res://scripts/systems/stat_builder.gd").standard_scores("Rogue"),
		"class_skills": ["Stealth", "Perception", "Acrobatics", "Deception"],
		"expertise": ["Stealth", "Perception"],
		"race_choices": {"abilities": [], "skills": [], "dragon_ancestry": ""}}


func test_45_set_character_tersimpan() -> void:
	check(gm.set_character(rogue_data()) == "", "karakter sah ditolak")
	var p: Dictionary = gm.get_player_data()
	check(p["name"] == "Dev.2", "nama tidak dipangkas")
	check(p["expertise"].size() == 2 and p["skills"].size() == 4, "skill/expertise")
	gm.start_new_adventure()
	check(gm.get_player_data()["name"] == "Dev.2", "hilang saat mulai petualangan")
	gm.select_class("Fighter")
	check(gm.get_player_data()["name"] == "Adventurer", "ganti class tidak menghapus karakter")
	reached_end = true


func test_46_set_character_ditolak() -> void:
	var cases: Array = [["name", "..."], ["name", "a"], ["gender", ""], ["method", "cheat"],
		["class_skills", ["Stealth"]], ["expertise", ["Stealth", "Stealth"]], ["expertise", ["Arcana", "Stealth"]]]
	for case in cases:
		var data: Dictionary = rogue_data()
		data[case[0]] = case[1]
		check(gm.set_character(data) != "", "harusnya ditolak: %s %s" % case)
	var dragon: Dictionary = rogue_data()
	dragon["race"] = "Dragonborn"
	check(gm.set_character(dragon) != "", "Dragonborn tanpa ancestry")
	reached_end = true


func test_47_str_13_chain_mail() -> void:
	var builder = load("res://scripts/systems/stat_builder.gd")
	var weak: Dictionary = {"str": 8, "dex": 14, "con": 14, "int": 10, "wis": 10, "cha": 10}
	check(builder.build("Fighter", "Elf", 1, weak)["movement"] == 4, "STR < 13 harus -2 tile")
	check(builder.build("Fighter", "Dwarf", 1, weak)["movement"] == builder.build("Fighter", "Dwarf")["movement"], "Dwarf kebal")
	reached_end = true


func test_48_turn_order() -> void:
	var order: Array = m.get_turn_order()
	check(order.size() == 2, "pemain dan goblin")
	for unit in order:
		for key in ["id", "name", "side", "initiative", "active"]:
			check(unit.has(key), "turn_order tanpa " + key)
	m.test_player_first = false
	m.player_initiative = 10
	m.player_dex_mod = 1
	m.enemies[0]["initiative"] = 10
	m.enemies[0]["dex_mod"] = 1
	check(not m.goes_before_player(m.enemies[0]), "seri penuh: pemain dulu")
	m.enemies[0]["dex_mod"] = 2
	check(m.goes_before_player(m.enemies[0]), "seri: DEX lebih tinggi dulu")
	m.enemies[0]["initiative"] = 9
	check(not m.goes_before_player(m.enemies[0]), "initiative lebih rendah")
	check(m.get_turn_order()[0]["side"] == "player", "urutan")
	m.test_player_first = true
	reached_end = true


func test_49_disadvantage_jarak_jauh() -> void:
	await teardown()
	await setup("Ranger", "Human")
	set_enemy_pos(m.player_grid_position + Vector2i(1, 0))
	check(m.has_player_disadvantage(), "Ranger menempel harus disadvantage")
	set_enemy_pos(m.player_grid_position + Vector2i(3, 0))
	check(not m.has_player_disadvantage(), "Ranger jarak 3 normal")
	await teardown()
	await setup()
	set_enemy_pos(m.player_grid_position + Vector2i(1, 0))
	check(not m.has_player_disadvantage(), "melee tidak kena C4")
	reached_end = true


func test_50_layar_karakter_semua_kombinasi() -> void:
	var screen: Control = load("res://scenes/ui/character_select.tscn").instantiate()
	root.add_child(screen)
	var saved: int = 0
	for race in gm.RACE_METADATA:
		for cls in gm.CLASS_METADATA:
			var d: Dictionary = screen.new_draft()
			screen.d = d
			d["race"] = race
			d["class"] = cls
			d["scores"]["standard"] = load("res://scripts/systems/stat_builder.gd").standard_scores(cls)
			if race == "Half-Elf":
				d["abilities"] = ["str", "dex"]
				d["race_skills"] = ["Arcana", "History"]
			if race == "Dragonborn":
				d["ancestry"] = "Red"
			var owned: Array = screen.all_skills()
			var rule: Dictionary = gm.CLASS_METADATA[cls]["skill_choices"]
			for skill in rule["options"]:
				if d["class_skills"].size() < int(rule["count"]) and not skill in owned:
					d["class_skills"].append(skill)
			d["expertise"] = d["class_skills"].slice(0, gm.EXPERTISE_COUNT.get(cls, 0))
			d["gender"] = "Female"
			d["name"] = "Tes"
			for step in range(5):
				d["step"] = step
				check(screen.blocker() == "", "%s %s langkah %d: %s" % [race, cls, step, screen.blocker()])
			screen.render()
			saved += 1
	check(saved == 108, "kombinasi")
	screen.queue_free()
	screen.draft = {}
	reached_end = true


func test_51_dex_mod_dari_karakter() -> void:
	gm.player_data["abilities"]["dex"] = 18
	check(gm.get_player_data().get("dex_mod", null) == 4, "dex_mod dari skor karakter")
	reached_end = true


func test_52_expertise_setelah_ganti_race() -> void:
	var screen: Control = load("res://scenes/ui/character_select.tscn").instantiate()
	root.add_child(screen)
	screen.d = screen.new_draft()
	screen.choose("Elf")
	screen.d["step"] = 1
	screen.choose("Rogue")
	screen.d["class_skills"] = ["Stealth", "Acrobatics", "Deception", "Insight"]
	screen.d["expertise"] = ["Perception", "Stealth"] # Perception dari Elf
	screen.d["step"] = 0
	screen.choose("Human")
	check(screen.d["expertise"] == ["Stealth"], "expertise race lama harus dibuang, yang sah tetap")
	screen.queue_free()
	screen.draft = {}
	reached_end = true


# ---------- T-047: CHIP TURN ORDER ----------

func frames() -> void:
	await process_frame
	await process_frame


func chip_ids() -> Array:
	return m.hud.chip_buttons.keys()


func order_ids() -> Array:
	return m.get_turn_order().map(func(unit): return unit["id"])


func test_53_chip_urutan_dan_teks() -> void:
	await setup_full()
	await frames()
	check(chip_ids() == order_ids() and chip_ids().size() == 3, "3 chip sesuai urutan giliran")
	for unit in m.get_turn_order():
		var chip: Button = m.hud.chip_buttons[unit["id"]]
		check(chip.text.ends_with("\n%d" % unit["initiative"]), "angka initiative %s" % unit["name"])
		check((chip.custom_minimum_size.y > 88) == unit["active"], "hanya chip aktif yang besar")
	check(m.hud.turn_label.text == "ROUND %d" % m.current_turn_number, "label ROUND")
	set_enemy_stat("hp", 0, 0)
	await frames()
	check(chip_ids() == order_ids() and chip_ids().size() == 2, "musuh mati hilang dari deretan")
	reached_end = true


func test_54_tap_chip_fokus_kamera() -> void:
	await setup_full()
	m.zoom_at(Vector2(640, 360), 1.4)
	await frames()
	var state: int = m.cmd_state
	for id in order_ids():
		var target: Vector2 = m.player_pixel_position
		if id != "player":
			target = m.grid_to_pixel(enemy_pos(int(str(id).get_slice("#", 1))))
		m.position = Vector2.ZERO
		m.hud.chip_buttons[id].pressed.emit()
		var want: Vector2 = m.clamp_pan(m.get_viewport_rect().size * 0.5 - target * m.scale.x).floor()
		check(m.position.is_equal_approx(want), "kamera ke %s" % id)
	check(m.cmd_state == state and m.proposed_path.is_empty(), "tap chip tidak mengubah perintah")
	reached_end = true


func test_55_chip_lebih_dari_lima() -> void:
	for i in 7:
		add_enemy("Goblin %d" % i, Vector2i(10, i))
	await frames()
	check(chip_ids().size() == 6 and chip_ids().has("+"), "5 chip + penanda sisa")
	check(m.hud.chip_buttons["+"].text == "+%d" % (order_ids().size() - 5), "jumlah sisa benar")
	check(chip_ids().has("player"), "unit aktif (pemain) terlihat")
	reached_end = true


# ---------- T-071: ALUR ADVENTURE, OA, DASH, DISENGAGE ----------

const AdventureData: GDScript = preload("res://scripts/data/adventure_database.gd")


func current_path() -> String:
	return "" if current_scene == null else current_scene.scene_file_path


func start_adventure(class_id: String = "Fighter") -> void:
	await teardown()
	gm.reset_game()
	gm.select_class(class_id)
	gm.start_new_adventure()
	reset_rage_static()
	change_scene_to_file("res://scenes/ui/prologue.tscn")
	await frames()
	await frames()


func open_combat(id: String) -> void:
	await teardown()
	gm.adventure_scene_id = id
	change_scene_to_file("res://scenes/main/main.tscn")
	await frames()
	await frames()
	m = current_scene


func close_story() -> void:
	for button in m.find_children("*", "Button", true, false):
		if m.story_active and button.text == "CONTINUE":
			button.pressed.emit()
	await frames()


func win_combat() -> void:
	await wait_until_idle()
	for enemy in m.enemies:
		enemy["hp"] = 0
	m.end_combat("VICTORY")
	await wait(2.0)


func test_56_alur_s2_sampai_s6() -> void:
	await start_adventure()
	var visited: Array = []
	var enemy_counts: Array = []
	var e2_count: int = 0
	for step in 200:
		if current_path().ends_with("main_menu.tscn"):
			break
		var id: String = gm.adventure_scene_id
		if not visited.has(id):
			visited.append(id)
		if current_path().ends_with("main.tscn"):
			m = current_scene
			enemy_counts.append(m.enemies.size())
			if id == "E2":
				e2_count = 2 if gm.player_first else 3
			await close_story()
			await win_combat()
			m._on_continue_pressed()
		else:
			current_scene._on_continue_pressed()
		await frames()
		await frames()
		if id == "S5" and gm.adventure_scene_id == "S5A":
			check(gm.player_data["level"] == 2, "level 2 sesudah istirahat")
			check(gm.get_player_stat("max_hp") == 20 and gm.get_player_stat("hp") == 20, "HP 20/20")
	check(visited == ["S2", "S2A", "S2B", "S3", "S3P", "S3E", "S3R", "E1", "S4", "E2", "S4B", "S5", "S5A", "E3", "S5T", "S5B", "S5C", "S6"], "urutan scene %s" % [visited])
	check(enemy_counts == [1, e2_count, 2], "jumlah musuh E1-E3 %s" % [enemy_counts])
	check(current_path().ends_with("main_menu.tscn") and gm.adventure_scene_id == "", "selesai di main menu")
	check(gm.player_data["level"] == 1, "level direset")
	reached_end = true


# Jumlah lemparan acak, jadi hasil tiap lemparan dikumpulkan dulu lalu
# diperiksa sekali: jumlah pemeriksaan run_tests selalu sama (T-109).
func test_57_skill_check_s4() -> void:
	var seen: Dictionary = {}
	var no_early: bool = true
	var rolled: bool = true
	var first_ok: bool = true
	var lines_ok: bool = true
	for i in 60:
		await start_adventure()
		var screen: Node = current_scene
		screen.open_scene("S4")
		screen._on_continue_pressed()
		no_early = no_early and screen.check_result.is_empty()
		screen._on_continue_pressed()
		var passed: bool = screen.check_result.get("success", false)
		rolled = rolled and not screen.check_result.is_empty()
		first_ok = first_ok and gm.player_first == passed
		lines_ok = lines_ok and screen.lines == (["YARD_OK", "YARD_OK2"] if passed else ["YARD_FAIL", "YARD_FAIL2"])
		seen[passed] = true
		if seen.size() == 2:
			break
	check(no_early, "belum melempar sebelum baris terakhir")
	check(rolled, "lemparan terjadi di baris terakhir")
	check(first_ok, "player_first mengikuti hasil")
	check(lines_ok, "naskah sesuai hasil")
	check(seen.size() == 2, "berhasil dan gagal sama-sama muncul")
	reached_end = true


func test_58_player_first_di_e2() -> void:
	await start_adventure()
	gm.player_first = true
	var script: GDScript = load("res://scripts/main/main.gd")
	script.test_player_first = false # setup() menyalakannya; matikan supaya teruji
	await open_combat("E2")
	for enemy in m.enemies:
		enemy["initiative"] = 99
		check(not m.goes_before_player(enemy), "%s tidak mendahului" % enemy["name"])
	check(m.current_turn_phase == "PLAYER", "pemain mulai")
	script.test_player_first = true
	await win_combat()
	m._on_continue_pressed()
	check(not gm.player_first, "player_first direset sesudah menang")
	await frames()
	reached_end = true


func test_59_retry_dan_kalah_di_e3() -> void:
	await start_adventure()
	gm.level_up_to(2)
	await open_combat("E3")
	check(not m.story_active, "E3 langsung combat (naskah boss ada di S5A)")
	await close_story()
	await wait_until_idle()
	gm.player_data["hp"] = 0
	m.end_combat("DEFEAT")
	await wait(2.0)
	var texts: Array = m.result_layer.find_children("*", "Label", true, false).map(func(label): return label.text)
	check(texts.has(AdventureData.LINES["DEFEAT_01"]["text"]), "naskah kalah tampil")
	m._on_restart_pressed()
	await frames()
	await frames()
	m = current_scene
	check(gm.adventure_scene_id == "E3" and m.enemies[0]["id"] == "goblin_boss", "RETRY mengulang E3")
	check(gm.player_data["level"] == 2 and gm.get_player_stat("hp") == 20, "level 2 dan HP penuh")
	await close_story()
	await wait_until_idle()
	m._on_result_menu_pressed()
	await frames()
	check(gm.adventure_scene_id == "" and not gm.player_first, "main menu mereset alur")
	reached_end = true


func test_60_second_wind_antar_encounter() -> void:
	await start_adventure()
	await open_combat("E1")
	await wait_until_idle()
	m.second_wind_used = true
	await win_combat()
	m._on_continue_pressed()
	await open_combat("E2")
	check(m.second_wind_used, "tetap terpakai di E2")
	await win_combat()
	m._on_continue_pressed()
	await open_combat("E3")
	check(not m.second_wind_used, "tersedia lagi sesudah istirahat")
	await close_story()
	await wait_until_idle()
	reached_end = true


func walk_to(tile: Vector2i) -> void:
	tap(tile)
	m._on_hud_command("confirm")
	await wait_until_idle()


func test_61_opportunity_attack_musuh() -> void:
	place(Vector2i(3, 7), Vector2i(4, 7))
	gm.player_data["hp"] = 500
	gm.player_data["max_hp"] = 500
	make_enemy_strong(7)
	force_d20([10])
	await walk_to(Vector2i(2, 7))
	check(gm.get_player_stat("hp") == 493, "keluar jangkauan = diserang")
	check(m.player_grid_position == Vector2i(2, 7), "tetap sampai tujuan")
	place(Vector2i(3, 7), Vector2i(4, 7))
	await walk_to(Vector2i(2, 7))
	check(gm.get_player_stat("hp") == 493, "reaction hanya sekali per giliran")
	m.enemies[0]["reaction_used"] = false
	set_enemy_stat("attack_range", 4)
	place(Vector2i(3, 7), Vector2i(4, 7))
	await walk_to(Vector2i(2, 7))
	check(gm.get_player_stat("hp") == 493, "musuh ranged tidak OA")
	reached_end = true


func test_62_disengage_dan_dash() -> void:
	place(Vector2i(3, 7), Vector2i(4, 7))
	make_enemy_strong(7)
	m._on_hud_command("ability:disengage")
	check(m.player_attack_used and m.player_disengaged, "Disengage memakai Action")
	await walk_to(Vector2i(2, 7))
	check(gm.get_player_stat("hp") == 12, "tidak kena OA")
	m.end_player_turn()
	await wait_until_idle()
	check(not m.player_disengaged, "Disengage hilang di giliran berikutnya")
	m.begin_player_turn("tes")
	m._on_hud_command("ability:dash")
	check(m.movement_remaining == 12 and m.player_attack_used, "Dash: gerak 12, Action terpakai")
	m._on_hud_command("ability:dash")
	check(m.movement_remaining == 12, "tidak bisa Dash dua kali")
	reached_end = true


func test_63_opportunity_attack_mematikan() -> void:
	place(Vector2i(3, 7), Vector2i(4, 7))
	make_enemy_strong(97)
	force_d20([10])
	await walk_to(Vector2i(1, 7))
	check(m.current_turn_phase == "DEFEAT", "DEFEAT")
	check(m.player_grid_position == Vector2i(3, 7), "pemain berhenti di tempat")
	await wait(2.0)
	reached_end = true


func test_64_opportunity_attack_pemain() -> void:
	m.enemies.clear()
	m.enemies.append(m.create_enemy("skeleton_warrior", Vector2i(4, 7)))
	m.player_grid_position = Vector2i(3, 7)
	set_enemy_stat("hp", 100)
	force_d20([10])
	var path: Array[Vector2i] = [Vector2i(5, 7)]
	await m.move_enemy(m.enemies[0], path, false)
	check(m.player_reaction_used and enemy_hp() < 100, "musuh pergi = diserang")
	m.player_reaction_used = false
	m.enemies[0] = m.create_enemy("goblin_scout", Vector2i(4, 7))
	await m.move_enemy(m.enemies[0], path, false)
	check(not m.player_reaction_used, "Nimble Escape menghindari OA")
	reached_end = true


func test_65_boss_menyerang_dua_kali() -> void:
	m.enemies.clear()
	m.enemies.append(m.create_enemy("goblin_boss", Vector2i(4, 7)))
	m.player_grid_position = Vector2i(3, 7)
	make_enemy_strong(5)
	gm.player_data["hp"] = 100
	gm.player_data["max_hp"] = 100
	force_d20([10, 11])
	m.end_player_turn()
	await wait_until_idle()
	check(gm.get_player_stat("hp") == 90, "2 serangan x 5")
	reached_end = true


# ---------- T-109: AUTO-SAVE, PERSUASION, RETRY, SENJATA DAN CANTRIP ----------

const SpellDb: GDScript = preload("res://scripts/data/spell_database.gd")
const CLASSES: Array[String] = ["Barbarian", "Bard", "Cleric", "Druid", "Fighter", "Monk",
	"Paladin", "Ranger", "Rogue", "Sorcerer", "Warlock", "Wizard"]


func menu_continue(verify: bool = true) -> void:
	await teardown()
	gm.reset_game()
	change_scene_to_file("res://scenes/ui/main_menu.tscn")
	await frames()
	await frames()
	if verify:
		check(current_scene.continue_button != null, "tombol Continue ada")
	current_scene._on_continue_pressed()
	for i in 6:
		await frames()


func test_66_continue_di_tiap_titik_simpan() -> void:
	for id in ["S3", "S3P", "E1", "S4", "E2", "S5", "S5A", "E3", "S6"]:
		await start_adventure("Wizard")
		if id in ["S5A", "E3", "S6"]:
			gm.level_up_to(2)
		gm.add_item("potion_of_healing", 1)
		gm.player_data["hp"] = 3
		gm.adventure_scene_id = id
		current_scene.open_scene(id)
		await frames()
		await frames()
		var saved: Dictionary = gm.player_data.duplicate(true)
		await menu_continue()
		check(gm.adventure_scene_id == id, "%s: scene dipulihkan (%s)" % [id, gm.adventure_scene_id])
		check(gm.selected_class == "Wizard", "%s: class dipulihkan" % id)
		check(gm.player_data["hp"] == saved["hp"] and gm.player_data["level"] == saved["level"]
			and gm.player_data["spell_slots"] == saved["spell_slots"], "%s: HP, level, slot dipulihkan" % id)
		check(gm.get_item_qty("potion_of_healing") == 1, "%s: inventory dipulihkan" % id)
		var expected: String = "main.tscn" if id.begins_with("E") else "prologue.tscn"
		check(current_path().ends_with(expected), "%s: membuka %s" % [id, expected])
		if current_path().ends_with("main.tscn"):
			m = current_scene
			await wait_until_idle()
	reached_end = true


func test_67_tamat_menghapus_save() -> void:
	await start_adventure()
	gm.adventure_scene_id = "S6"
	current_scene.open_scene("S6")
	check(gm.has_save(), "ada save sebelum tamat")
	for i in 5:
		if is_instance_valid(current_scene) and current_path().ends_with("prologue.tscn"):
			current_scene._on_continue_pressed()
		await frames()
	check(not gm.has_save(), "save dihapus sesudah ending")
	reached_end = true


func test_68_persuasion_berhasil_dan_gagal() -> void:
	var seen: Dictionary = {}
	var items_ok: bool = true
	var lines_ok: bool = true
	var next_ok: bool = true
	for i in 80:
		await start_adventure("Bard")
		var screen: Node = current_scene
		gm.adventure_scene_id = "S3P"
		screen.open_scene("S3P")
		screen.choose(0)
		var passed: bool = screen.check_result.get("success", false)
		items_ok = items_ok and gm.get_item_qty("potion_of_healing") == (1 if passed else 0)
		lines_ok = lines_ok and screen.lines == (["PER_OK", "ITEM_01"] if passed else ["PER_FAIL"])
		for step in 3:
			if screen.scene_id == "S3P":
				screen._on_continue_pressed()
		next_ok = next_ok and screen.scene_id == "S3E"
		seen[passed] = true
		if seen.size() == 2:
			break
	check(items_ok, "potion hanya saat berhasil")
	check(lines_ok, "naskah sesuai hasil")
	check(next_ok, "kedua cabang lanjut ke S3E")
	check(seen.size() == 2, "berhasil dan gagal sama-sama muncul")
	reached_end = true


func test_69_kalah_lalu_retry_tiap_encounter() -> void:
	for id in ["E1", "E2", "E3"]:
		await start_adventure("Cleric")
		if id == "E3":
			gm.level_up_to(2)
		gm.add_item("potion_of_healing", 1)
		gm.adventure_scene_id = id
		current_scene.open_scene(id)
		await frames()
		await frames()
		m = current_scene
		await close_story()
		await wait_until_idle()
		var entry: Dictionary = gm.player_data.duplicate(true)
		var enemy_total: int = m.enemies.size()
		gm.player_data["hp"] = 0
		gm.player_data["spell_slots"] = 0
		gm.remove_item("potion_of_healing")
		m.end_combat("DEFEAT")
		await wait(2.0)
		check(gm.has_save(), "%s: kalah tidak menghapus save" % id)
		m._on_restart_pressed()
		await frames()
		await frames()
		m = current_scene
		check(gm.player_data["hp"] == entry["hp"] and gm.player_data["spell_slots"] == entry["spell_slots"],
			"%s: RETRY memulihkan HP dan slot" % id)
		check(gm.get_item_qty("potion_of_healing") == 1, "%s: RETRY memulihkan inventory" % id)
		check(m.enemies.size() == enemy_total and m.enemies.all(
			func(e): return e["hp"] == e["max_hp"]), "%s: musuh kembali penuh" % id)
		await close_story()
		await wait_until_idle()
	reached_end = true


func test_70_senjata_tiap_class() -> void:
	for class_id in CLASSES:
		await teardown()
		await setup(class_id)
		place(Vector2i(3, 7), Vector2i(4, 7))
		set_enemy_stat("hp", 100)
		m.begin_player_turn("tes")
		force_d20([19])
		m._on_hud_command("ability:attack")
		m._on_hud_command("confirm")
		await frames()
		check(enemy_hp() < 100, "%s: serangan senjata melukai" % class_id)
	reached_end = true


func test_71_cantrip_tiap_class() -> void:
	var casters: Dictionary = {}
	for class_id in CLASSES:
		for spell_id in SpellDb.SPELL_DATABASE:
			var spell: Dictionary = SpellDb.SPELL_DATABASE[spell_id]
			if int(spell["level"]) != 0 or not class_id in spell["classes"]:
				continue
			casters[class_id] = true
			await teardown()
			await setup(class_id)
			place(Vector2i(3, 7), Vector2i(6, 7))
			set_enemy_stat("hp", 100)
			set_enemy_stat("dex_mod", -100) # save DEX pasti gagal
			m.begin_player_turn("tes")
			# Vicious Mockery memakai save WIS: ulang sampai gagal save
			for attempt in 30:
				m.player_attack_used = false
				force_d20([19])
				m.request_spell(spell_id)
				m._on_hud_command("confirm")
				await frames()
				if enemy_hp() < 100 or not spell.has("save_ability"):
					break
				m.dice.set_seed(attempt + 1)
				m.player_attack_used = false
				m.request_spell(spell_id)
				m._on_hud_command("confirm")
				if enemy_hp() < 100:
					break
			check(enemy_hp() < 100, "%s: %s melukai" % [class_id, spell_id])
	check(casters.size() == 6, "6 class punya cantrip serang: %s" % [casters.keys()])
	reached_end = true


func test_72_menu_ke_buat_karakter_ke_prolog() -> void:
	await teardown()
	gm.reset_game()
	gm.delete_save()
	change_scene_to_file("res://scenes/ui/main_menu.tscn")
	await frames()
	await frames()
	check(current_scene.continue_button == null, "tanpa save tidak ada Continue")
	current_scene.open_adventures()
	current_scene.selected_adventure = "ashford_lantern"
	current_scene._on_next_pressed()
	for i in 4:
		await frames()
	check(current_path().ends_with("character_select.tscn"), "NEXT membuka buat karakter")
	var screen: Node = current_scene
	screen.d = screen.new_draft()
	screen.d["class_skills"] = ["Athletics", "Perception"]
	screen.d["gender"] = "Female"
	screen.d["name"] = "Tes"
	screen.d["step"] = 4
	screen.go_next()
	for i in 4:
		await frames()
	check(current_path().ends_with("prologue.tscn") and current_scene.scene_id == "S2", "BEGIN membuka S2")
	screen = null
	load("res://scripts/main/character_select.gd").draft = {}
	reached_end = true


# ---------- T-124: POTION, RAGE, SNEAK ATTACK, MARTIAL ARTS ----------

func entry_ids(list: Array) -> Array:
	return list.map(func(entry): return entry["id"])


func prepare(class_id: String, enemy_tile: Vector2i = Vector2i(4, 7)) -> void:
	await teardown()
	await setup(class_id)
	place(Vector2i(3, 7), enemy_tile)
	set_enemy_stat("hp", 100)
	m.begin_player_turn("tes")


func test_73_potion_di_combat() -> void:
	await prepare("Fighter")
	check(not "potion" in entry_ids(m.get_bonus_actions()), "tanpa potion tidak ada tombol")
	gm.add_item("potion_of_healing", 2)
	check("potion" in entry_ids(m.get_bonus_actions()), "tombol POTION muncul")
	check(m.get_potion_block_reason() != "", "ditolak saat HP penuh")
	m._on_hud_command("ability:potion")
	check(gm.get_item_qty("potion_of_healing") == 2 and not m.bonus_action_used, "penolakan tidak memakai apa pun")
	gm.player_data["hp"] = 1
	m._on_hud_command("ability:potion")
	var healed: int = gm.get_player_stat("hp") - 1
	check(healed >= 4 and healed <= 10, "pulih 2d4+2 (%d)" % healed)
	check(gm.get_item_qty("potion_of_healing") == 1 and m.bonus_action_used and not m.player_attack_used,
		"stok berkurang, Bonus Action terpakai, Action utuh")
	gm.player_data["hp"] = 1
	m._on_hud_command("ability:potion")
	check(gm.get_player_stat("hp") == 1 and gm.get_item_qty("potion_of_healing") == 1, "tidak bisa dua kali segiliran")
	reached_end = true


func test_74_rage_efek_dan_jatah() -> void:
	await prepare("Fighter")
	check(not "rage" in entry_ids(m.get_bonus_actions()), "class lain tanpa RAGE")
	await prepare("Barbarian")
	check("rage" in entry_ids(m.get_bonus_actions()), "Barbarian punya RAGE")
	m.dice.set_seed(7)
	var normal: int = m.weapon_damage(m.enemies[0], false)
	m._on_hud_command("ability:rage")
	check(m.raging and m.rage_uses_spent == 1 and m.bonus_action_used, "Rage aktif, Bonus Action terpakai")
	m.dice.set_seed(7)
	check(m.weapon_damage(m.enemies[0], false) == normal + 2, "damage melee +2")
	gm.player_data["hp"] = 14
	check(m.damage_player(9) == 4 and gm.get_player_stat("hp") == 10, "damage diterima setengah")
	m.attacked_since_last_turn = true
	check(not m.update_rage_at_turn_end() and m.raging, "tetap aktif bila menyerang")
	m.damaged_since_last_turn = true
	check(not m.update_rage_at_turn_end() and m.raging, "tetap aktif bila kena damage")
	check(m.update_rage_at_turn_end() and not m.raging, "habis bila diam dan tidak kena")
	m.bonus_action_used = false
	m.use_rage()
	m.rage_rounds = 1
	m.attacked_since_last_turn = true
	check(m.update_rage_at_turn_end() and not m.raging, "habis sesudah 10 ronde")
	m.bonus_action_used = false
	m.use_rage()
	check(not m.raging and m.rage_uses_spent == 2, "hanya 2x per long rest")
	reached_end = true


func test_75_rage_antar_encounter() -> void:
	await start_adventure("Barbarian")
	await open_combat("E1")
	await wait_until_idle()
	m.rage_uses_spent = 1
	await win_combat()
	m._on_continue_pressed()
	await open_combat("E2")
	await wait_until_idle()
	check(m.rage_uses_spent == 1 and not m.raging, "terpakai 1 terbawa ke E2")
	m.rage_uses_spent = 2
	gm.player_data["hp"] = 0
	m.end_combat("DEFEAT")
	await wait(2.0)
	m._on_restart_pressed()
	await frames()
	await frames()
	m = current_scene
	await wait_until_idle()
	check(m.rage_uses_spent == 1, "RETRY kembali ke jatah saat masuk")
	await win_combat()
	m._on_continue_pressed()
	await open_combat("E3")
	check(m.rage_uses_spent == 0, "penuh lagi sesudah istirahat")
	await close_story()
	await wait_until_idle()
	reached_end = true


func test_76_sneak_attack() -> void:
	var hit: Dictionary = {"mode": "normal", "critical": false}
	await prepare("Rogue")
	var enemy: Dictionary = m.enemies[0]
	check(m.sneak_attack_damage(enemy, hit) == 0, "tanpa kawan dan advantage: tidak ada")
	var bonus: int = m.sneak_attack_damage(enemy, {"mode": "advantage", "critical": false})
	check(bonus >= 1 and bonus <= 6, "advantage: 1d6")
	m.allies.append(m.create_ally("keep_soldier", Vector2i(5, 7)))
	bonus = m.sneak_attack_damage(enemy, hit)
	check(bonus >= 1 and bonus <= 6, "kawan di sebelah target: 1d6")
	check(m.sneak_attack_damage(enemy, {"mode": "disadvantage", "critical": false}) == 0, "disadvantage membatalkan")
	bonus = m.sneak_attack_damage(enemy, {"mode": "normal", "critical": true})
	check(bonus >= 2 and bonus <= 12, "critical: 2d6")
	force_d20([19])
	m._on_hud_command("ability:attack")
	m._on_hud_command("confirm")
	await frames()
	check("Sneak Attack" in m.combat_message, "serangan asli memakai Sneak Attack")
	await prepare("Fighter")
	m.allies.append(m.create_ally("keep_soldier", Vector2i(5, 7)))
	check(m.sneak_attack_damage(m.enemies[0], hit) == 0, "class lain tidak dapat")
	reached_end = true


func test_77_martial_arts() -> void:
	await prepare("Fighter")
	check(not "unarmed_strike" in entry_ids(m.get_bonus_actions()), "class lain tanpa UNARMED STRIKE")
	await prepare("Monk")
	m._on_hud_command("ability:unarmed_strike")
	check(enemy_hp() == 100 and not m.bonus_action_used, "harus ATTACK dulu")
	force_d20([2])
	m._on_hud_command("ability:attack")
	m._on_hud_command("confirm")
	await frames()
	var before: int = enemy_hp()
	check(m.get_unarmed_block_reason() == "", "tersedia sesudah ATTACK")
	force_d20([19])
	m._on_hud_command("ability:unarmed_strike")
	await frames()
	check(before - enemy_hp() >= 4 and before - enemy_hp() <= 7, "damage 1d4+3")
	check(m.bonus_action_used and m.get_unarmed_block_reason() != "", "sekali per giliran")
	await prepare("Monk", Vector2i(8, 7))
	m.weapon_attack_action_used = true
	check(m.get_unarmed_block_reason() != "", "musuh harus di sebelah")
	reached_end = true


# ---------- T-125: DADU TIDAK BISA DIULANG LEWAT CONTINUE ----------

# Jumlah percobaan acak, jadi hasil dikumpulkan lalu diperiksa sekali.
func kept_roll_case(id: String) -> void:
	var seen: Dictionary = {}
	var same_result: bool = true
	var same_lines: bool = true
	var no_reroll: bool = true
	var same_state: bool = true
	for i in 80:
		await start_adventure("Bard")
		gm.adventure_scene_id = id
		var screen: Node = current_scene
		screen.open_scene(id)
		if id == "S3P":
			screen.choose(0)
		else:
			screen._on_continue_pressed()
			screen._on_continue_pressed()
		var result: Dictionary = screen.check_result.duplicate(true)
		var lines: Array = screen.lines.duplicate()
		var potions: int = gm.get_item_qty("potion_of_healing")
		var first: bool = gm.player_first
		# keluar saat dadu masih berputar, Continue dua kali
		for again in 2:
			await menu_continue(false)
			screen = current_scene
			same_result = same_result and current_path().ends_with("prologue.tscn")
			same_result = same_result and screen.check_result == result
			same_lines = same_lines and screen.lines == lines
			no_reroll = no_reroll and not screen.at_choice() and not screen.waiting_for_check() \
				and not screen.check_button.visible
			same_state = same_state and gm.get_item_qty("potion_of_healing") == potions and gm.player_first == first
		seen[result.get("success", false)] = true
		if seen.size() == 2:
			break
	check(same_result, "%s: hasil dadu sama" % id)
	check(same_lines, "%s: cabang naskah sama" % id)
	check(no_reroll, "%s: tidak bisa melempar lagi" % id)
	check(same_state, "%s: potion dan player_first tidak berubah" % id)
	check(seen.size() == 2, "%s: berhasil dan gagal sama-sama diuji" % id)


func test_78_persuasion_tidak_bisa_diulang() -> void:
	await kept_roll_case("S3P")
	reached_end = true


func test_79_perception_tidak_bisa_diulang() -> void:
	await kept_roll_case("S4")
	reached_end = true


func test_80_hasil_dadu_dibersihkan_dan_save_lama() -> void:
	await start_adventure("Bard")
	gm.adventure_scene_id = "S3P"
	current_scene.open_scene("S3P")
	current_scene.choose(0)
	gm.start_new_adventure()
	check(gm.scene_check.is_empty(), "adventure baru: hasil dibersihkan")
	gm.adventure_scene_id = "S4"
	check(gm.save_game(), "save dibuat")
	var file := FileAccess.open(gm.save_path, FileAccess.READ)
	var data: Dictionary = file.get_var()
	file.close()
	data.erase("scene_check")
	file = FileAccess.open(gm.save_path, FileAccess.WRITE)
	file.store_var(data)
	file.close()
	gm.scene_check = {"scene": "S4"}
	check(gm.load_game() and gm.scene_check.is_empty(), "save lama tanpa scene_check tetap dimuat")
	reached_end = true


func test_81_rage_tersimpan() -> void:
	await start_adventure("Barbarian")
	var script: GDScript = load("res://scripts/main/main.gd")
	script.rage_spent_entering = 1
	script.rage_entering_id = "E2"
	gm.adventure_scene_id = "S4"
	check(gm.save_game(), "save dibuat")
	reset_rage_static()
	check(gm.load_game() and script.rage_spent_entering == 1 and script.rage_entering_id == "E2",
		"jatah Rage dipulihkan dari save")
	var file := FileAccess.open(gm.save_path, FileAccess.READ)
	var data: Dictionary = file.get_var()
	file.close()
	data.erase("rage_spent_entering")
	data.erase("rage_entering_id")
	file = FileAccess.open(gm.save_path, FileAccess.WRITE)
	file.store_var(data)
	file.close()
	check(gm.load_game() and script.rage_spent_entering == 0 and script.rage_entering_id == "",
		"save lama: Rage penuh")
	reset_rage_static()
	reached_end = true


# ---------- TK-007: KESESUAIAN SPELL DENGAN SRD 5.1 ----------
# Tes 82-86 = aturan yang sesuai. Tes 87-88 = BUG YANG SUDAH DIKETAHUI, sengaja
# gagal sampai scripts/ diperbaiki (lihat docs/laporan/TK-007_laporan_spell.md).

# [level, casting_time, range_ft, concentration, dice, save]
const SRD_SPELLS: Dictionary = {
	"fire_bolt": [0, "action", 120, false, "1d10", ""],
	"sacred_flame": [0, "action", 60, false, "1d8", "dex"],
	"eldritch_blast": [0, "action", 120, false, "1d10", ""],
	"vicious_mockery": [0, "action", 60, false, "1d4", "wis"],
	"produce_flame": [0, "action", 30, false, "1d8", ""],
	"ray_of_frost": [0, "action", 60, false, "1d8", ""],
	"magic_missile": [1, "action", 120, false, "1d4+1", ""],
	"healing_word": [1, "bonus_action", 60, false, "1d4", ""],
	"cure_wounds": [1, "action", 5, false, "1d8", ""],
	"guiding_bolt": [1, "action", 120, false, "4d6", ""],
	"thunderwave": [1, "action", 0, false, "2d8", "con"],
	"burning_hands": [1, "action", 0, false, "3d6", "dex"],
	"bless": [1, "action", 30, true, "", ""],
	"shield": [1, "reaction", 0, false, "", ""],
	"hellish_rebuke": [1, "reaction", 60, false, "2d10", "dex"],
	"hunters_mark": [1, "bonus_action", 90, true, "", ""]}


func cast_now(id: String) -> void:
	m.request_spell(id)
	m._on_hud_command("confirm")
	await frames()


func test_82_data_spell_sesuai_srd() -> void:
	check(SpellDb.SPELL_DATABASE.size() == SRD_SPELLS.size(), "jumlah spell %d" % SpellDb.SPELL_DATABASE.size())
	for id in SRD_SPELLS:
		var spell: Dictionary = SpellDb.SPELL_DATABASE.get(id, {})
		var got: Array = [int(spell.get("level", -1)), spell.get("casting_time", ""), int(spell.get("range_ft", -1)),
			spell.get("concentration", false), spell.get("damage_dice", spell.get("heal_dice", "")),
			spell.get("save_ability", "")]
		check(got == SRD_SPELLS[id], "%s: %s" % [id, got])
	reached_end = true


func test_83_disadvantage_spell_attack_di_sebelah_musuh() -> void:
	await prepare("Wizard")
	await cast_now("fire_bolt")
	check(" > " in m.combat_message, "di sebelah musuh: 2d20 (%s)" % m.combat_message)
	await prepare("Wizard", Vector2i(6, 7))
	await cast_now("fire_bolt")
	check(not " > " in m.combat_message, "berjarak: 1d20 (%s)" % m.combat_message)
	reached_end = true


func test_84_spell_bonus_action_dan_cantrip() -> void:
	await prepare("Cleric", Vector2i(6, 7))
	gm.player_data["hp"] = 1
	await cast_now("healing_word")
	check(m.spell_block_reason("guiding_bolt") != "", "sesudah spell Bonus Action: spell berslot ditolak")
	check(m.spell_block_reason("sacred_flame") == "", "cantrip tetap boleh")
	await prepare("Cleric", Vector2i(6, 7))
	gm.player_data["hp"] = 1
	await cast_now("guiding_bolt")
	check(m.spell_block_reason("healing_word") != "", "sesudah spell berslot: Healing Word ditolak")
	reached_end = true


func test_85_concentration_dan_reaction() -> void:
	await prepare("Cleric")
	m.start_concentration("bless")
	gm.player_data["abilities"]["con"] = 40
	await m.on_player_damaged(1, m.enemies[0])
	check(m.concentration == "bless", "DC 10 lolos: tetap concentration")
	await m.on_player_damaged(200, m.enemies[0])
	check(m.concentration == "", "DC setengah damage gagal: hilang")
	m.start_concentration("bless")
	m.start_concentration("hunters_mark")
	check(m.concentration == "hunters_mark", "hanya satu concentration")

	await prepare("Wizard")
	set_enemy_stat("attack_bonus", m.player_ac() - 9)
	var slots: int = m.slots_left()
	force_d20([10])
	var result: Dictionary = m.enemy_attack_roll(m.enemies[0], false)
	check(not result["success"] and m.slots_left() == slots - 1, "Shield menggagalkan serangan, 1 slot")
	force_d20([10])
	result = m.enemy_attack_roll(m.enemies[0], false)
	check(not result["success"] and m.slots_left() == slots - 1, "+5 AC bertahan tanpa slot tambahan")

	await prepare("Warlock")
	set_enemy_stat("dex_mod", -100)
	await m.on_player_damaged(2, m.enemies[0])
	var hurt: int = enemy_hp()
	check(hurt < 100 and m.player_reaction_used, "Hellish Rebuke melukai")
	gm.player_data["spell_slots"] = 1
	await m.on_player_damaged(2, m.enemies[0])
	check(enemy_hp() == hurt and m.slots_left() == 1, "reaction hanya sekali per ronde")
	reached_end = true


func test_86_slot_level_1_dan_2() -> void:
	var expected: Dictionary = {"Bard": [2, 3], "Cleric": [2, 3], "Druid": [2, 3], "Sorcerer": [2, 3],
		"Wizard": [2, 3], "Warlock": [1, 2], "Paladin": [0, 2], "Ranger": [0, 2]}
	for class_id in expected:
		gm.reset_game()
		gm.select_class(class_id)
		var first: int = gm.get_player_stat("spell_slots_max")
		gm.level_up_to(2)
		check([first, gm.get_player_stat("spell_slots_max")] == expected[class_id], "%s: slot level 1-2" % class_id)
	reached_end = true


# BUG: SRD "each creature" di area ikut kena, termasuk kawan
func test_87_bug_area_melewati_kawan() -> void:
	for id in ["burning_hands", "thunderwave"]:
		await prepare("Wizard")
		m.allies.append(m.create_ally("keep_soldier", Vector2i(5, 8)))
		m.allies[0]["hp"] = 100
		await cast_now(id)
		check(int(m.allies[0]["hp"]) < 100, "[BUG] %s: kawan di area ikut kena" % id)
	reached_end = true


# BUG: memindahkan Hunter's Mark bukan casting spell menurut SRD
func test_88_bug_pindah_hunters_mark() -> void:
	await prepare("Ranger", Vector2i(6, 7))
	gm.level_up_to(2)
	var second: Dictionary = m.enemies[0].duplicate(true)
	second["grid_position"] = Vector2i(6, 8)
	m.enemies.append(second)
	await cast_now("hunters_mark")
	m.enemies[0]["hp"] = 0
	m.begin_player_turn("tes")
	gm.player_data["hp"] = 1
	await cast_now("hunters_mark")
	check(m.spell_block_reason("cure_wounds") == "", "[BUG] sesudah pindah mark, Cure Wounds tetap boleh (%s)" % m.spell_block_reason("cure_wounds"))
	reached_end = true
