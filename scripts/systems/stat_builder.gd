extends RefCounted
# ABILITY SCORE DAN STAT TURUNAN (T-024). BELUM DISAMBUNGKAN KE GameManager / COMBAT.
# Acuan: spesifikasi T-021 dan T-027. Semua angka class/race/item dibaca dari scripts/data/.
# Buat SATU instance per karakter baru: hasil random dan jatah lempar ulang disimpan di sini.

const ClassData = preload("res://scripts/data/class_database.gd")
const RaceData = preload("res://scripts/data/race_database.gd")

const ABILITIES: Array[String] = ["str", "dex", "con", "int", "wis", "cha"]
const STANDARD_ARRAY: Array[int] = [15, 14, 13, 12, 10, 8]
const POINT_BUY_BUDGET: int = 27
const POINT_BUY_COST: Dictionary = {8: 0, 9: 1, 10: 2, 11: 3, 12: 4, 13: 5, 14: 7, 15: 9}
const MAX_REROLLS: int = 3
const MAX_SCORE: int = 20
const MAX_LEVEL: int = 4 # DI ATAS INI BUTUH ASI, EXTRA ATTACK, SKALA CANTRIP
const CLASS_ALIASES: Dictionary = {"Warrior": "Fighter"}

var rng: RandomNumberGenerator = RandomNumberGenerator.new()
var random_scores: Array[int] = []
var rerolls_left: int = MAX_REROLLS


func _init() -> void:

	rng.randomize()


# UNTUK TES: SEED SAMA = HASIL SAMA

func set_seed(value: int) -> void:

	rng.seed = value


# ---------- ABILITY SCORE ----------

static func modifier(score: int) -> int:

	return floori((score - 10) / 2.0)


static func proficiency_bonus(level: int) -> int:

	return 2 + floori((level - 1) / 4.0)


# ISIAN OTOMATIS STANDARD ARRAY SESUAI CLASS (BOLEH DITUKAR PEMAIN)

static func standard_scores(class_id: String) -> Dictionary:

	var record: Dictionary = class_record(class_id)

	if record.is_empty():
		return {}

	return record["standard_array"].duplicate()


static func point_buy_start() -> Dictionary:

	var scores: Dictionary = {}

	for ability in ABILITIES:
		scores[ability] = 8

	return scores


# SISA POIN; NEGATIF = KELEBIHAN. SKOR DI LUAR 8-15 TIDAK DIHITUNG (LIHAT check_scores)

static func point_buy_remaining(scores: Dictionary) -> int:

	var spent: int = 0

	for ability in ABILITIES:
		spent += int(POINT_BUY_COST.get(scores.get(ability, 8), 0))

	return POINT_BUY_BUDGET - spent


# LEMPARAN PERTAMA + MAKSIMAL 3 LEMPAR ULANG. JATAH HABIS = HASIL TERAKHIR TETAP

func roll_scores() -> Array[int]:

	if not random_scores.is_empty():
		if rerolls_left <= 0:
			return random_scores.duplicate()

		rerolls_left -= 1

	random_scores = []

	for i in range(ABILITIES.size()):
		random_scores.append(roll_4d6_drop_lowest())

	return random_scores.duplicate()


func roll_4d6_drop_lowest() -> int:

	var total: int = 0
	var lowest: int = 6

	for i in range(4):
		var die: int = rng.randi_range(1, 6)
		total += die
		lowest = mini(lowest, die)

	return total - lowest


# "" = SAH. method: "standard" | "point_buy" | "random". SKOR = SEBELUM BONUS RACE

func check_scores(method: String, scores: Dictionary) -> String:

	if scores.size() != ABILITIES.size():
		return "Need exactly 6 ability scores"

	var values: Array[int] = []

	for ability in ABILITIES:
		if not scores.has(ability):
			return "Missing ability: " + ability

		values.append(int(scores[ability]))

	match method:
		"standard":
			if not same_values(values, STANDARD_ARRAY):
				return "Scores must use 15, 14, 13, 12, 10, 8"
		"point_buy":
			for value in values:
				if not POINT_BUY_COST.has(value):
					return "Point buy scores must be 8 to 15"

			if point_buy_remaining(scores) < 0:
				return "Not enough points"
		"random":
			if random_scores.is_empty():
				return "Roll the dice first"

			if not same_values(values, random_scores):
				return "Scores must match the last roll"
		_:
			return "Unknown method: " + method

	return ""


static func same_values(a: Array[int], b: Array[int]) -> bool:

	var left: Array[int] = a.duplicate()
	var right: Array[int] = b.duplicate()
	left.sort()
	right.sort()
	return left == right


# ---------- BONUS RACE ----------

# choices = ability pilihan (Half-Elf). KOSONG = BELUM DIPILIH (BONUS PILIHAN TIDAK DIBERIKAN).
# HASIL {} = INPUT TIDAK SAH

static func apply_race(base: Dictionary, race_id: String, choices: Array = []) -> Dictionary:

	if not RaceData.RACE_DATABASE.has(race_id):
		return {}

	var race: Dictionary = RaceData.RACE_DATABASE[race_id]
	var bonuses: Dictionary = race["ability_bonuses"].duplicate()
	var rule: Dictionary = race.get("ability_choice", {})

	if not choices.is_empty():
		if rule.is_empty() or choices.size() != int(rule["count"]):
			return {}

		var used: Array = []

		for ability in choices:
			if not ability in ABILITIES or ability in used or ability in rule["exclude"]:
				return {}

			used.append(ability)
			bonuses[ability] = int(bonuses.get(ability, 0)) + int(rule["amount"])

	var result: Dictionary = {}

	for ability in ABILITIES:
		if not base.has(ability):
			return {}

		result[ability] = mini(int(base[ability]) + int(bonuses.get(ability, 0)), MAX_SCORE)

	return result


# ---------- STAT TURUNAN ----------

static func class_record(class_id: String) -> Dictionary:

	return ClassData.CLASS_DATABASE.get(CLASS_ALIASES.get(class_id, class_id), {})


# base_scores = SKOR SEBELUM BONUS RACE; KOSONG = STANDARD ARRAY CLASS.
# HASIL {} = INPUT TIDAK SAH

static func build(class_id: String, race_id: String, level: int = 1,
		base_scores: Dictionary = {}, race_choices: Array = []) -> Dictionary:

	var record: Dictionary = class_record(class_id)

	if record.is_empty() or level < 1 or level > MAX_LEVEL:
		return {}

	var base: Dictionary = base_scores if not base_scores.is_empty() else standard_scores(class_id)
	var abilities: Dictionary = apply_race(base, race_id, race_choices)

	if abilities.is_empty():
		return {}

	var race: Dictionary = RaceData.RACE_DATABASE[race_id]
	var mods: Dictionary = {}

	for ability in ABILITIES:
		mods[ability] = modifier(abilities[ability])

	var equipment: Dictionary = record["starting_equipment"]
	var weapon: Dictionary = ClassData.ITEM_DATABASE[equipment["weapon_id"]]
	var proficiency: int = proficiency_bonus(level)

	# FINESSE DLL: PAKAI ABILITY TERBAIK DARI attack_abilities

	var attack_ability: String = record["attack_abilities"][0]

	for ability in record["attack_abilities"]:
		if mods[ability] > mods[attack_ability]:
			attack_ability = ability

	var movement: int = int(race["movement"])

	# SRD: STR DI BAWAH SYARAT HEAVY ARMOR = SPEED -10 ft (2 TILE). DWARF KEBAL

	if equipment["armor_id"] != "":
		var str_min: int = int(ClassData.ITEM_DATABASE[equipment["armor_id"]].get("str_min", 0))

		if abilities["str"] < str_min and not race.get("ignores_heavy_armor_speed_penalty", false):
			movement -= 2

	# Unarmored Movement (Monk level 2): +10 ft = 2 TILE

	if level >= 2 and "Unarmored Movement" in record["level_2_features"] and equipment["armor_id"] == "":
		movement += 2

	var stats: Dictionary = {
		"class_id": CLASS_ALIASES.get(class_id, class_id),
		"race_id": race_id,
		"level": level,
		"abilities": abilities,
		"modifiers": mods,
		"proficiency_bonus": proficiency,
		"max_hp": max_hp(record, race, level, mods["con"]),
		"ac": armor_class(record, mods),
		"weapon_id": equipment["weapon_id"],
		"attack_ability": attack_ability,
		"attack_bonus": mods[attack_ability] + proficiency,
		"damage_die": int(weapon["damage_die"]),
		"damage_dice": "1d%d" % int(weapon["damage_die"]),
		# CANTRIP TIDAK DITAMBAH MODIFIER
		"damage_bonus": 0 if weapon["type"] == "cantrip" else int(mods[attack_ability]),
		"attack_range": int(weapon["range_tiles"]),
		"movement": movement,
		"pending_ability_choices": 0}

	if race.has("ability_choice") and race_choices.is_empty():
		stats["pending_ability_choices"] = int(race["ability_choice"]["count"])

	if record["spellcasting"]:
		var casting: int = mods[record["spellcasting_ability"]]
		stats["spell_attack_bonus"] = casting + proficiency
		stats["spell_save_dc"] = 8 + casting + proficiency

	return stats


# LEVEL 1: HIT DIE PENUH. LEVEL BERIKUT: die/2 + 1 (MINIMAL 1 HP PER LEVEL)

static func max_hp(record: Dictionary, race: Dictionary, level: int, con_mod: int) -> int:

	var die: int = int(record["hit_die"])
	var bonus: int = int(race.get("hp_bonus_per_level", 0))
	var total: int = maxi(die + con_mod, 1) + bonus

	for i in range(level - 1):
		total += maxi(floori(die / 2.0) + 1 + con_mod, 1) + bonus

	return total


static func armor_class(record: Dictionary, mods: Dictionary) -> int:

	var equipment: Dictionary = record["starting_equipment"]
	var total: int = 10

	if equipment["armor_id"] != "":
		var armor: Dictionary = ClassData.ITEM_DATABASE[equipment["armor_id"]]
		var cap: int = int(armor["dex_cap"])
		var dex: int = mods["dex"]

		# cap 0 = HEAVY ARMOR: DEX DIABAIKAN, TERMASUK YANG NEGATIF. -1 = TANPA BATAS

		if cap == 0:
			dex = 0
		elif cap > 0:
			dex = mini(dex, cap)

		total = int(armor["ac_base"]) + dex
	else:
		for ability in record.get("unarmored_ac_abilities", ["dex"]):
			total += int(mods[ability])

	if equipment["shield_id"] != "":
		total += int(ClassData.ITEM_DATABASE[equipment["shield_id"]]["ac_bonus"])

	return total
