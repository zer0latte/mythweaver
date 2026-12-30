extends SceneTree

# SIMULASI KESEIMBANGAN E2 DAN E3 (T-109). Bukan tes lulus/gagal.
# Jalankan:  ... --headless --path . -s res://tests/run_balance.gd -- 200 Fighter Wizard
# Argumen: jumlah combat per kotak (bawaan 100), lalu class (bawaan semua). Ras Human,
# skor bawaan. Pemain digantikan bot sederhana, jadi angka = perkiraan, bukan pemain asli:
# fokus musuh HP terendah, pakai spell slot bila lebih kuat, Second Wind / Healing Word
# saat HP <= 50%, Shield dan Hellish Rebuke otomatis. Potion tidak dipakai (tak ada tombolnya).

const SpellDb: GDScript = preload("res://scripts/data/spell_database.gd")
const CLASSES: Array[String] = ["Barbarian", "Bard", "Cleric", "Druid", "Fighter", "Monk",
	"Paladin", "Ranger", "Rogue", "Sorcerer", "Warlock", "Wizard"]
const MOVING: int = 6
const TURN_CAP: int = 40

var gm: Node
var m: Node2D


func _initialize() -> void:
	run.call_deferred()


func run() -> void:
	gm = root.get_node("GameManager")
	gm.save_path = "user://savegame_balance.dat"
	root.size = Vector2i(1280, 720)
	Engine.time_scale = 100.0
	var args: PackedStringArray = OS.get_cmdline_user_args()
	var count: int = int(args[0]) if args.size() > 0 else 100
	var classes: Array = Array(args.slice(1)) if args.size() > 1 else Array(CLASSES)
	for class_id in classes:
		for case in [["E2", true], ["E2", false], ["E3", false]]:
			var wins: int = 0
			var stuck: int = 0
			var hp_left: float = 0.0
			for i in count:
				var result: int = await fight(class_id, case[0], case[1])
				if result > 0:
					wins += 1
					hp_left += float(gm.get_player_stat("hp")) / gm.get_player_stat("max_hp")
				elif result < 0:
					stuck += 1
			print("HASIL %s %s %s menang=%d/%d macet=%d hp_sisa=%d" % [class_id, case[0],
				"duluan" if case[1] else "biasa", wins, count, stuck,
				roundi(100.0 * hp_left / maxi(wins, 1))])
	quit(0)


func over() -> bool:
	return m.current_turn_phase == "VICTORY" or m.current_turn_phase == "DEFEAT"


func settle() -> void:
	while not over() and (m.cmd_state == MOVING or m.current_turn_phase == "ENEMY"
			or not m.acting_ally.is_empty()):
		await process_frame


# 1 = menang, 0 = kalah, -1 = lewat batas giliran
func fight(class_id: String, id: String, player_first: bool) -> int:
	gm.reset_game()
	gm.select_class(class_id)
	gm.start_new_adventure()
	load("res://scripts/main/main.gd").wind_spent_entering = ""
	if id == "E3":
		gm.level_up_to(2)
	gm.adventure_scene_id = id
	gm.player_first = player_first
	m = load("res://scenes/main/main.tscn").instantiate()
	root.add_child(m)
	current_scene = m
	await process_frame
	var turns: int = 0
	await settle()
	while not over() and turns < TURN_CAP:
		await take_turn()
		if not over():
			await m.end_player_turn()
			await settle()
		turns += 1
	var result: int = -1
	if m.current_turn_phase == "VICTORY":
		result = 1
	elif m.current_turn_phase == "DEFEAT":
		result = 0
	m.queue_free()
	await process_frame
	return result


func alive() -> Array:
	return m.enemies.filter(func(e): return int(e["hp"]) > 0)


func average(notation: String) -> float:
	var regex := RegEx.create_from_string("^(\\d+)d(\\d+)([+-]\\d+)?$")
	var found := regex.search(notation)
	if found == null:
		return 0.0
	return int(found.get_string(1)) * (int(found.get_string(2)) + 1) / 2.0 + int(found.get_string(3))


func chance(bonus: int, ac: int) -> float:
	return clampf((21.0 + bonus - ac) / 20.0, 0.05, 0.95)


# Pilihan serangan terbaik dari petak sekarang: {value, enemy, spell}
func best_attack() -> Dictionary:
	var best: Dictionary = {"value": 0.0}
	for i in m.enemies.size():
		var enemy: Dictionary = m.enemies[i]
		if int(enemy["hp"]) <= 0:
			continue
		# bonus kecil untuk menghabisi yang HP-nya paling sedikit
		var focus: float = 1.0 + 2.0 / int(enemy["hp"])
		if m.can_attack_enemy(enemy):
			var p: float = chance(m.weapon_attack_bonus(), int(enemy["ac"]))
			if m.has_player_disadvantage(enemy):
				p *= p
			var value: float = minf(p * average(m.weapon_damage_dice()), int(enemy["hp"])) * focus
			if value > best["value"]:
				best = {"value": value, "enemy": i, "spell": ""}
		for spell_id in m.known_spells("action"):
			var spell: Dictionary = SpellDb.SPELL_DATABASE[spell_id]
			if not spell.has("damage_dice"):
				continue
			m.selected_enemy_index = i
			if m.spell_block_reason(spell_id) != "":
				continue
			var targets: Array = m.spell_targets(spell_id, enemy)
			if targets.is_empty():
				continue
			var numbers: Dictionary = m.spell_numbers()
			var total: float = 0.0
			for target in targets:
				var damage: float = average(spell["damage_dice"]) * int(spell.get("projectiles", 1))
				if spell.has("attack"):
					var p: float = chance(numbers["spell_attack_bonus"], int(target["ac"]))
					if m.is_enemy_adjacent_to_player():
						p *= p
					damage *= p
				elif spell.has("save_ability"):
					var fail: float = chance(numbers["spell_save_dc"] - 1, 10 + int(target.get("dex_mod", 0)))
					damage *= fail + ((1.0 - fail) * 0.5 if spell["save_success"] == "half" else 0.0)
				total += minf(damage, int(target["hp"]))
			total *= focus
			# hemat slot: spell berslot harus jelas lebih kuat
			if int(spell["level"]) > 0:
				total *= 0.85
			if total > best["value"]:
				best = {"value": total, "enemy": i, "spell": spell_id}
	return best


func nearest_distance(tile: Vector2i) -> int:
	var result: int = 999
	for enemy in alive():
		var path: Array = m.find_approach_path(tile, enemy["grid_position"])
		var steps: int = path.size() if not path.is_empty() else m.tile_distance(tile, enemy["grid_position"])
		result = mini(result, steps)
	return result


func move_to_best_tile() -> void:
	if m.movement_remaining <= 0:
		return
	var start: Vector2i = m.player_grid_position
	var tiles: Array = [start]
	tiles.append_array(m.get_reachable_tiles())
	var ranged: bool = m.weapon_max_range() > 1 or not m.known_spells("action").filter(
		func(s): return SpellDb.SPELL_DATABASE[s].has("damage_dice") and int(SpellDb.SPELL_DATABASE[s]["range_ft"]) > 0).is_empty()
	var best_tile: Vector2i = start
	var best_score: float = -INF
	for tile in tiles:
		if tile != start and (m.find_enemy_at(tile) != -1 or m.find_ally_at(tile) != -1):
			continue
		m.player_grid_position = tile
		var value: float = best_attack()["value"]
		var adjacent: int = 0
		for enemy in alive():
			if m.tile_distance(tile, enemy["grid_position"]) <= 1:
				adjacent += 1
		m.player_grid_position = start
		var score: float = value * 100.0
		if ranged:
			score -= adjacent * 150.0
		if value <= 0.0:
			score -= nearest_distance(tile) * 10.0
		else:
			score -= adjacent * 5.0
		if tile != start:
			score -= 1.0
			var path: Array[Vector2i] = m.find_path(start, tile)
			if path.is_empty():
				continue
			if m.path_provokes(path):
				score -= 200.0
		if score > best_score:
			best_score = score
			best_tile = tile
	if best_tile != start:
		m.change_state(1)
		m.handle_tap(m.grid_to_pixel(best_tile))
		m._on_hud_command("confirm")
		await settle()


func cast(spell_id: String) -> void:
	m.request_spell(spell_id)
	m._on_hud_command("confirm")
	await settle()


func heal_if_hurt() -> void:
	if gm.get_player_stat("hp") * 2 > gm.get_player_stat("max_hp") or over():
		return
	if m.has_second_wind and m.get_second_wind_block_reason() == "":
		m._on_hud_command("ability:second_wind")
	elif m.known_spells("bonus_action").has("healing_word") and m.spell_block_reason("healing_word") == "":
		m.request_spell("healing_word")
		m.support_target = {}
		m._on_hud_command("confirm")
		await settle()


func take_turn() -> void:
	m.bonus_action_used = m.bonus_action_used # direset game sendiri tiap giliran
	await heal_if_hurt()
	await move_to_best_tile()
	if over():
		return
	if m.known_spells("bonus_action").has("hunters_mark") and m.spell_block_reason("hunters_mark") == "":
		await cast("hunters_mark")
	var best: Dictionary = best_attack()
	var hurt: bool = gm.get_player_stat("hp") * 3 <= gm.get_player_stat("max_hp")
	if hurt and m.known_spells("action").has("cure_wounds") and not m.known_spells("bonus_action").has("healing_word") \
			and m.spell_block_reason("cure_wounds") == "":
		m.request_spell("cure_wounds")
		m.support_target = {}
		m._on_hud_command("confirm")
		await settle()
	elif best["value"] > 0.0:
		m.selected_enemy_index = best["enemy"]
		if best["spell"] == "":
			m.change_state(1)
			m.request_attack()
			m._on_hud_command("confirm")
			await settle()
		else:
			await cast(best["spell"])
	elif m.can_use_action():
		# tidak ada sasaran: Dash mendekat
		m._on_hud_command("ability:dash")
		await move_to_best_tile()
