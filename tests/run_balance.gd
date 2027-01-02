extends SceneTree

# SIMULASI KESEIMBANGAN E2 DAN E3 (T-109, T-127). Bukan tes lulus/gagal.
# Jalankan:  ... --headless --path . -s res://tests/run_balance.gd -- 200 Fighter Wizard
# Argumen: jumlah combat per kotak (bawaan 100), lalu class (bawaan semua), dan kata:
#   potion = bekal 1 Potion of Healing;  berry = bekal 10 Healing Berries (1 HP)
#            Keduanya Bonus Action: potion diminum saat HP <= 50% bila Bonus Action belum
#            terpakai, berry dimakan di akhir giliran bila Bonus Action masih kosong.
#   target = hanya kotak yang dinilai (E2 Perception berhasil dan E3)
#   gagal  = hanya E2 Perception gagal;  duluan = hanya E2 berhasil;  e3 = hanya E3
# Ras Human, skor bawaan. Pemain digantikan bot sederhana, jadi angka = perkiraan:
# fokus musuh HP terendah, pakai spell slot bila lebih kuat, Second Wind / Healing Word
# saat HP <= 50%, Cure Wounds saat HP <= 33%, Rage saat bisa menyerang,
# Unarmed Strike sesudah menyerang. Shield dan Hellish Rebuke otomatis.
# Level 2 (T-140, hanya E3): Reckless saat HP > 50% dan musuh di sebelah; Action Surge
# bila masih ada sasaran; Preserve Life saat bisa; Wild Shape saat HP <= 50%; slot baru
# saat slot habis; Flurry sesudah menyerang; Patient Defense saat HP <= 33% dan ditempel;
# Ki / Cunning Dash bila tidak ada sasaran; Cunning Disengage bila pemanah ditempel;
# Hide dari petak yang tidak terlihat musuh. Divine Smite otomatis.

const SpellDb: GDScript = preload("res://scripts/data/spell_database.gd")
const CLASSES: Array[String] = ["Barbarian", "Bard", "Cleric", "Druid", "Fighter", "Monk",
	"Paladin", "Ranger", "Rogue", "Sorcerer", "Warlock", "Wizard"]
const MOVING: int = 6
const TURN_CAP: int = 40
const FLOOR: int = 55 # batas bawah peluang menang (keputusan 30 Des)
const FLAGS: Array[String] = ["berry", "potion", "target", "gagal", "duluan", "e3"]

var gm: Node
var m: Node2D
var with_potion: bool = false
var with_berry: bool = false
var used: Dictionary = {}


func _initialize() -> void:
	run.call_deferred()


func run() -> void:
	gm = root.get_node("GameManager")
	gm.save_path = "user://savegame_balance.dat"
	root.size = Vector2i(1280, 720)
	Engine.time_scale = 100.0
	var args: PackedStringArray = OS.get_cmdline_user_args()
	var count: int = int(args[0]) if args.size() > 0 else 100
	var words: Array = Array(args.slice(1))
	with_potion = "potion" in words
	with_berry = "berry" in words
	var classes: Array = words.filter(func(w): return not w in FLAGS)
	if classes.is_empty():
		classes = Array(CLASSES)
	var cases: Array = [["E2", true], ["E2", false], ["E3", false]]
	if "target" in words:
		cases = [["E2", true], ["E3", false]]
	elif "gagal" in words:
		cases = [["E2", false]]
	elif "duluan" in words:
		cases = [["E2", true]]
	elif "e3" in words:
		cases = [["E3", false]]
	for class_id in classes:
		for case in cases:
			var wins: int = 0
			var stuck: int = 0
			used = {}
			for i in count:
				var result: int = await fight(class_id, case[0], case[1])
				if result > 0:
					wins += 1
				elif result < 0:
					stuck += 1
			var percent: int = roundi(100.0 * wins / count)
			var judged: bool = case[0] == "E3" or case[1]
			print("HASIL %s %s %s potion=%d berry=%d menang=%d%% (%d/%d) macet=%d pakai=%s%s" % [
				class_id, case[0], "duluan" if case[1] else "biasa", int(with_potion), int(with_berry), percent, wins, count,
				stuck, used,
				"  << DI BAWAH %d%%" % FLOOR if judged and percent < FLOOR else ""])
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
	var script: GDScript = load("res://scripts/main/main.gd")
	script.wind_spent_entering = ""
	script.rage_spent_entering = 0
	script.rage_entering_id = ""
	if with_potion:
		gm.add_item("potion_of_healing", 1)
	if with_berry:
		gm.add_item("healing_berries", 10)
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
			var advantage: bool = m.player_has_advantage(enemy)
			var disadvantage: bool = m.has_player_disadvantage(enemy)
			if disadvantage and not advantage:
				p *= p
			elif advantage and not disadvantage:
				p = 1.0 - (1.0 - p) * (1.0 - p)
			var damage: float = average(m.weapon_damage_dice()) + feature_bonus(enemy)
			var total_hit: float = p * damage
			if gm.selected_class == "Monk" and not m.bonus_action_used and m.get_distance_to_player(enemy) <= 1:
				total_hit += p * (2.5 + 3.0)
			var value: float = minf(total_hit, int(enemy["hp"])) * focus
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


func feature_bonus(enemy: Dictionary) -> float:
	if m.raging:
		return 2.0
	if gm.selected_class != "Rogue":
		return 0.0
	var advantage: bool = m.player_has_advantage(enemy)
	if advantage != m.has_player_disadvantage(enemy):
		return 3.5 if advantage else 0.0
	if m.has_player_disadvantage(enemy):
		return 0.0
	for ally in m.allies:
		if int(ally["hp"]) > 0 and m.tile_distance(ally["grid_position"], enemy["grid_position"]) <= 1:
			return 3.5
	return 0.0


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


func count_use(id: String) -> void:
	used[id] = used.get(id, 0) + 1


# Pakai fitur lewat tombol HUD, hanya bila tombolnya aktif
func use_feature(id: String) -> bool:
	if over():
		return false
	for entry in m.get_bonus_actions() + m.get_actions():
		if entry["id"] == id and entry["enabled"]:
			await m._on_hud_command("ability:" + id)
			count_use(id)
			await settle()
			return true
	return false


func adjacent_enemies() -> int:
	return alive().filter(func(e): return m.get_distance_to_player(e) <= 1).size()


func hp_at_most(fraction: float) -> bool:
	return gm.get_player_stat("hp") <= gm.get_player_stat("max_hp") * fraction


func seen_by_enemy(tile: Vector2i) -> bool:
	return alive().any(func(e): return m.has_line_of_sight(e["grid_position"], tile))


# Rogue: jalan ke petak tersembunyi yang masih bisa disusul serangan, lalu Hide
func try_hide() -> void:
	if gm.selected_class != "Rogue" or gm.get_player_stat("level") < 2 or m.bonus_action_used:
		return
	if seen_by_enemy(m.player_grid_position):
		var start: Vector2i = m.player_grid_position
		var total: int = m.movement_remaining
		for tile in m.get_reachable_tiles():
			if seen_by_enemy(tile) or m.find_ally_at(tile) != -1:
				continue
			var left: int = total - m.find_path(start, tile).size()
			if left <= 0 or m.path_provokes(m.find_path(start, tile)):
				continue
			m.player_grid_position = tile
			m.movement_remaining = left
			var follow_up: bool = m.get_reachable_tiles().any(func(next):
				m.player_grid_position = next
				var can: bool = m.can_attack_any_enemy()
				m.player_grid_position = tile
				return can)
			m.player_grid_position = start
			m.movement_remaining = total
			if follow_up:
				await walk_to(tile)
				break
	await use_feature("hide")


func walk_to(tile: Vector2i) -> void:
	m.change_state(1)
	m.handle_tap(m.grid_to_pixel(tile))
	m._on_hud_command("confirm")
	await settle()


func take_turn() -> void:
	await heal_if_hurt()
	if hp_at_most(0.5):
		await use_feature("potion") # hanya aktif bila Bonus Action belum terpakai
	if hp_at_most(0.5):
		# T-006: wild_shape membuka pilihan bentuk; bot memilih wolf
		if await use_feature("wild_shape"):
			m._on_hud_command("ability:beast:wolf")
	if m.slots_left() == 0:
		await use_feature("create_slot")
	await try_hide()
	# pemanah yang ditempel: lepas dulu supaya tidak disadvantage
	if m.is_player_ranged() and adjacent_enemies() > 0:
		await use_feature("cunning_disengage")
	await move_to_best_tile()
	if over():
		return
	# tidak ada sasaran: dash memakai bonus action, Action tetap untuk menyerang
	if best_attack()["value"] <= 0.0 and alive().size() > 0:
		if await use_feature("cunning_dash") or await use_feature("step_dash"):
			await move_to_best_tile()
	if hp_at_most(0.33) and adjacent_enemies() > 0:
		await use_feature("patient_defense")
	if not hp_at_most(0.5) and adjacent_enemies() > 0 and not m.is_player_ranged():
		await use_feature("reckless")
	await use_feature("preserve_life")
	if m.known_spells("bonus_action").has("hunters_mark") and m.spell_block_reason("hunters_mark") == "":
		await cast("hunters_mark")
	# Rage hanya bila giliran ini bisa menyerang, supaya tidak langsung habis
	if gm.selected_class == "Barbarian" and m.get_rage_block_reason() == "" and best_attack()["value"] > 0.0:
		m._on_hud_command("ability:rage")
		count_use("rage")
	var best: Dictionary = best_attack()
	var hurt: bool = gm.get_player_stat("hp") * 3 <= gm.get_player_stat("max_hp")
	if hurt and m.known_spells("action").has("cure_wounds") and not m.known_spells("bonus_action").has("healing_word") \
			and m.spell_block_reason("cure_wounds") == "":
		m.request_spell("cure_wounds")
		m.support_target = {}
		m._on_hud_command("confirm")
		await settle()
	elif best["value"] > 0.0:
		await strike(best)
	elif m.can_use_action():
		# tidak ada sasaran: Dash mendekat
		m._on_hud_command("ability:dash")
		await move_to_best_tile()
	if await use_feature("action_surge"):
		var again: Dictionary = best_attack()
		if again["value"] > 0.0:
			await strike(again)
	if not await use_feature("flurry"):
		await use_feature("unarmed_strike")
	# giliran bisa berakhir sesudah ini, jadi HP yang baru turun ditangani sekarang
	if hp_at_most(0.5):
		await use_feature("potion")
	# popup jumlah berry: bot tetap makan 1 (jumlah awal popup)
	if await use_feature("berry"):
		m._on_hud_command("berry_confirm")


func strike(best: Dictionary) -> void:
	if over():
		return
	m.selected_enemy_index = best["enemy"]
	if best["spell"] == "":
		m.change_state(1)
		m.request_attack()
		m._on_hud_command("confirm")
		await settle()
	else:
		await cast(best["spell"])
