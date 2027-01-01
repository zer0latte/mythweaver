extends Node

# ==================================================
# MYTHWEAVER - GAME MANAGER
# GODOT 4.8 | A3c CHARACTER DATA BRIDGE
# ==================================================

signal character_changed
signal adventure_started

const ClassData = preload("res://scripts/data/class_database.gd")
const AbilityData = preload("res://scripts/data/ability_database.gd")
const SpellData = preload("res://scripts/data/spell_database.gd")
const RaceData = preload("res://scripts/data/race_database.gd")
const StatBuilder = preload("res://scripts/systems/stat_builder.gd")
const WeaponData = preload("res://scripts/data/weapon_database.gd")
const ItemData = preload("res://scripts/data/item_database.gd")
const AdventureData = preload("res://scripts/data/adventure_database.gd")

# ---------- SIMPAN / MUAT (T-077a) ----------
const SAVE_VERSION: int = 1
const SAVE_ADVENTURE: String = "ashford_lantern"
# load() saat dipakai, bukan preload: main.gd sendiri memakai GameManager.
const MAIN_SCRIPT_PATH: String = "res://scripts/main/main.gd"
# var, bukan const, agar tes bisa memakai file lain.
var save_path: String = "user://savegame.dat"

# Senjata SRD berproperti heavy: makhluk Small menyerang dengan disadvantage.
const HEAVY_WEAPONS: Array[String] = ["greataxe", "longbow"]

# Public metadata DB references for Character Selection / ability UI.
const CLASS_METADATA: Dictionary = ClassData.CLASS_DATABASE
const ABILITY_METADATA: Dictionary = AbilityData.ABILITY_DATABASE
const RACE_METADATA: Dictionary = RaceData.RACE_DATABASE

# Angka combat dihitung stat_builder.gd (T-025a). Di sini hanya teks layar pilih karakter.
# Warrior memakai data Fighter.
const CLASS_COMBAT_PROFILES: Dictionary = {
	"Warrior": {"description": "A powerful frontline fighter."},
	"Fighter": {"description": "A trained weapon specialist."},
	"Barbarian": {"description": "A fierce frontline combatant."},
	"Bard": {"description": "A versatile performer and support adventurer."},
	"Cleric": {"description": "A divine support and combatant."},
	"Druid": {"description": "A nature-connected spellcaster."},
	"Monk": {"description": "A swift martial artist."},
	"Paladin": {"description": "A resilient holy warrior."},
	"Ranger": {"description": "A ranged fighter skilled with bows."},
	"Rogue": {"description": "A nimble specialist in precision attacks."},
	"Sorcerer": {"description": "A spellcaster with innate magic."},
	"Warlock": {"description": "A spellcaster empowered by a pact."},
	"Wizard": {"description": "A scholarly arcane spellcaster."}
}

var selected_class: String = "Warrior"
var selected_race: String = "Human"

var adventure_active: bool = false
var current_scene_name: String = "main_menu"
var current_turn: int = 1

var player_data: Dictionary = {}

# Pilihan dari layar buat karakter (diisi set_character). Kosong = bawaan.
var character: Dictionary = {}

# ---------- ALUR ADVENTURE (T-087) ----------

# ID di AdventureData.SCENES (mis. "S2", "E1"). "" = tanpa adventure.
var adventure_scene_id: String = ""
# Hasil skill check S4; dipakai E2 lalu direset oleh pemakainya.
var player_first: bool = false
# Lemparan skill check pada scene yang sedang dibuka (T-125), agar Continue tidak
# melempar ulang. {"scene": id, "choice": indeks atau -1, "result": hasil skill_check}
var scene_check: Dictionary = {}
# Bertahan saat data dibangun ulang (mis. restart combat).
var character_level: int = 1

# [{"id": String, "qty": int}]. Terpisah dari player_data agar tidak hilang saat
# data dibangun ulang (mis. RETRY combat).
var inventory: Array = []

const GENDERS: Array[String] = ["Male", "Female"]
const EXPERTISE_COUNT: Dictionary = {"Rogue": 2}
const NAME_PATTERN: String = "^(?=.*[A-Za-z0-9])[A-Za-z0-9 ._-]{2,16}$"


func _init() -> void:
	update_character_data()


func get_class_metadata(class_id: String) -> Dictionary:
	var metadata_id := "Fighter" if class_id == "Warrior" else class_id
	return CLASS_METADATA.get(metadata_id, {}).duplicate(true)


func get_ability_metadata(class_id: String) -> Array:
	# ABILITY_METADATA berkunci NAMA KELAS; isinya array record kemampuan.
	# Warrior memakai data Fighter (sama seperti get_class_metadata).
	var metadata_id := "Fighter" if class_id == "Warrior" else class_id
	var records: Variant = ABILITY_METADATA.get(metadata_id, [])
	var result: Array = []
	if typeof(records) != TYPE_ARRAY:
		return result
	for record in records:
		if record is Dictionary:
			result.append(record.duplicate(true))
	return result


func get_race_metadata(race_id: String) -> Dictionary:
	return RACE_METADATA.get(race_id, {}).duplicate(true)


func select_class(class_id: String) -> void:
	if not CLASS_COMBAT_PROFILES.has(class_id):
		push_warning("Invalid class: " + class_id)
		return
	if class_id != selected_class:
		character = {}
		character_level = 1
	selected_class = class_id
	update_character_data()
	character_changed.emit()
	print("CLASS SELECTED: ", selected_class)


func select_race(race_name: String) -> void:
	if not RACE_METADATA.has(race_name):
		push_warning("Invalid race: " + race_name)
		return
	if race_name != selected_race:
		character = {}
		character_level = 1
	selected_race = race_name
	update_character_data()
	character_changed.emit()
	print("RACE SELECTED: ", selected_race)


func update_character_data() -> void:
	var stats: Dictionary = StatBuilder.build(selected_class, selected_race, 1,
		character.get("base_scores", {}),
		character.get("race_choices", {}).get("abilities", []))
	if stats.is_empty():
		push_warning("Stat tidak bisa dihitung: %s %s" % [selected_class, selected_race])
		return

	var size: String = RaceData.RACE_DATABASE[selected_race]["size"]

	player_data = {
		"name": character.get("name", "Adventurer"),
		"gender": character.get("gender", ""),
		"portrait_id": character.get("portrait_id", ""),
		"abilities": stats["abilities"].duplicate(),
		"skills": character.get("skills", []).duplicate(),
		"expertise": character.get("expertise", []).duplicate(),
		"race_choices": character.get("race_choices", {}).duplicate(true),
		"damage_resistances": get_damage_resistances(),
		"class": selected_class,
		"race": selected_race,
		"level": stats["level"],
		"max_hp": stats["max_hp"],
		"hp": stats["max_hp"],
		"ac": stats["ac"],
		"attack_bonus": stats["attack_bonus"],
		"damage": "%s%+d" % [stats["damage_dice"], stats["damage_bonus"]],
		"attack_disadvantage": size == "Small" and stats["weapon_id"] in HEAVY_WEAPONS,
		"attack_range": stats["attack_range"],
		"movement": stats["movement"],
		"dex_mod": stats["modifiers"]["dex"],

		# Slot spell level 1 (sisa dan maksimum).
		"spell_slots": _level_1_slots(1),
		"spell_slots_max": _level_1_slots(1),
		# Dipakai layar pilih karakter lama; SRD tidak punya defense.
		"attack": stats["attack_bonus"],
		"defense": 0
	}

	_apply_weapon(stats)

	if character_level > 1:
		level_up_to(character_level)


# Senjata terbaik per class + race (T-101). Class yang serangan utamanya cantrip
# tetap memakai cantrip; senjatanya disimpan di player_data["weapon"].
func _apply_weapon(stats: Dictionary) -> void:
	var weapon: Dictionary = WeaponData.weapon_for(stats["class_id"], selected_race)
	var mods: Dictionary = stats["modifiers"]
	var ability: String = "dex" if weapon["ranged"] else "str"
	if (weapon["finesse"] or stats["class_id"] == "Monk") and mods["dex"] > mods["str"]:
		ability = "dex"
	weapon["attack_bonus"] = int(mods[ability]) + int(stats["proficiency_bonus"])
	weapon["damage"] = "%s%+d" % [weapon["damage"], mods[ability]]
	player_data["weapon"] = weapon

	var starting: Dictionary = ClassData.ITEM_DATABASE[stats["weapon_id"]]
	if starting["type"] == "cantrip":
		# Semua cantrip serang saat ini berjarak 120 ft atau kurang; angka
		# per spell ada di spell_database.gd.
		player_data["attack_range_ft"] = int(SpellData.SPELL_DATABASE[stats["weapon_id"]]["range_ft"])
		return

	player_data["attack_bonus"] = weapon["attack_bonus"]
	player_data["attack"] = weapon["attack_bonus"]
	player_data["damage"] = weapon["damage"]
	player_data["attack_range_ft"] = weapon["range_ft"]
	# Jarak tile lama (1 atau 4) dipertahankan sampai main.gd memakai feet (T-104).
	player_data["attack_range"] = 4 if weapon["ranged"] else 1
	# Senjata yang dipilih untuk Small tidak ada yang heavy.
	player_data["attack_disadvantage"] = selected_race in ["Halfling", "Gnome"] and weapon["id"] in HEAVY_WEAPONS

	var shield_id: String = StatBuilder.class_record(selected_class)["starting_equipment"]["shield_id"]
	if weapon["two_handed"] and shield_id != "":
		player_data["ac"] -= int(ClassData.ITEM_DATABASE[shield_id]["ac_bonus"])


# ---------- INVENTORY (T-101) ----------

func get_item_qty(item_id: String) -> int:
	for entry in inventory:
		if entry["id"] == item_id:
			return entry["qty"]
	return 0


func add_item(item_id: String, qty: int = 1) -> bool:
	if not ItemData.ITEM_DATABASE.has(item_id) or qty < 1:
		return false
	for entry in inventory:
		if entry["id"] == item_id:
			entry["qty"] += qty
			character_changed.emit()
			return true
	inventory.append({"id": item_id, "qty": qty})
	character_changed.emit()
	return true


func remove_item(item_id: String, qty: int = 1) -> bool:
	if qty < 1 or get_item_qty(item_id) < qty:
		return false
	for i in inventory.size():
		if inventory[i]["id"] == item_id:
			inventory[i]["qty"] -= qty
			if inventory[i]["qty"] == 0:
				inventory.remove_at(i)
			break
	character_changed.emit()
	return true


# Memulihkan HP; mengembalikan jumlah yang dilempar, 0 bila tidak punya potion.
# Biaya action diatur pemanggil.
func use_potion(dice: RefCounted = null) -> int:
	if not remove_item("potion_of_healing"):
		return 0
	var potion: Dictionary = ItemData.ITEM_DATABASE["potion_of_healing"]
	var roller: RefCounted = dice if dice != null else SkillDice.new()
	var amount: int = roller.roll(potion["heal_dice_count"], potion["heal_die"])["total"] + potion["heal_bonus"]
	heal_player(amount)
	character_changed.emit()
	return amount


# Makan 1 berry. Mengembalikan HP yang ditawarkan, 0 bila tidak punya.
# Biaya bonus action diatur pemanggil.
func use_berry() -> int:
	if not remove_item("healing_berries"):
		return 0
	var amount: int = ItemData.ITEM_DATABASE["healing_berries"]["heal_flat"]
	heal_player(amount)
	character_changed.emit()
	return amount


# ---------- DATA KARAKTER (T-041) ----------

# "" = sah.
func check_name(value: String) -> String:
	var regex := RegEx.create_from_string(NAME_PATTERN)
	if regex.search(value.strip_edges()) == null:
		return "Use 2-16 letters, numbers, spaces, . - _"
	return ""


func get_dragon_ancestries() -> Dictionary:
	return RaceData.DRAGON_ANCESTRY_DATABASE.duplicate(true)


func get_damage_resistances() -> Array:
	var result: Array = RaceData.RACE_DATABASE[selected_race].get("damage_resistances", []).duplicate()
	var ancestry: String = character.get("race_choices", {}).get("dragon_ancestry", "")
	if ancestry != "":
		result.append(RaceData.DRAGON_ANCESTRY_DATABASE[ancestry]["damage_type"])
	return result


# Menyimpan karakter untuk class dan race di data. "" = tersimpan; selain itu
# pesan kesalahan dan tidak ada yang berubah.
# data: class, race, name, gender, portrait_id, method, base_scores,
#       class_skills, expertise,
#       race_choices {abilities, skills, dragon_ancestry}
# builder: instance StatBuilder yang melempar dadu (wajib untuk method "random").
func set_character(data: Dictionary, builder: StatBuilder = null) -> String:
	var class_id: String = data.get("class", "")
	var race_id: String = data.get("race", "")
	if not CLASS_COMBAT_PROFILES.has(class_id):
		return "Invalid class"
	if not RACE_METADATA.has(race_id):
		return "Invalid race"

	# Bekal awal (T-141). "" = tanpa bekal.
	var supply: String = data.get("supply", "")
	if supply != "" and not ItemData.STARTING_SUPPLIES.has(supply):
		return "Invalid supply"

	var name_error := check_name(data.get("name", ""))
	if name_error != "":
		return name_error
	if not data.get("gender", "") in GENDERS:
		return "Choose a gender"

	var base_scores: Dictionary = data.get("base_scores", {})
	var checker: StatBuilder = builder if builder != null else StatBuilder.new()
	var score_error := checker.check_scores(data.get("method", ""), base_scores)
	if score_error != "":
		return score_error

	var race: Dictionary = RACE_METADATA[race_id]
	var choices: Dictionary = data.get("race_choices", {})
	var abilities: Array = choices.get("abilities", [])
	var ability_count: int = int(race.get("ability_choice", {}).get("count", 0))
	if abilities.size() != ability_count or StatBuilder.apply_race(base_scores, race_id, abilities).is_empty():
		return "Choose %d abilities" % ability_count

	var ancestry: String = choices.get("dragon_ancestry", "")
	if race_id == "Dragonborn":
		if not RaceData.DRAGON_ANCESTRY_DATABASE.has(ancestry):
			return "Choose a dragon ancestry"
	elif ancestry != "":
		return "Only Dragonborn has a dragon ancestry"

	var class_record: Dictionary = StatBuilder.class_record(class_id)
	var all_skills: Array = CLASS_METADATA["Bard"]["skill_choices"]["options"]
	var skills: Array = race.get("skill_proficiencies", []).duplicate()

	var race_skills: Array = choices.get("skills", [])
	var race_skill_count: int = int(race.get("skill_choices", 0))
	if race_skills.size() != race_skill_count:
		return "Choose %d race skills" % race_skill_count
	for skill in race_skills:
		if not skill in all_skills or skill in skills:
			return "Invalid or duplicate skill"
		skills.append(skill)

	var class_skills: Array = data.get("class_skills", [])
	var rule: Dictionary = class_record["skill_choices"]
	if class_skills.size() != int(rule["count"]):
		return "Choose %d skills" % int(rule["count"])
	for skill in class_skills:
		if not skill in rule["options"] or skill in skills:
			return "Invalid or duplicate skill"
		skills.append(skill)

	var expertise: Array = data.get("expertise", [])
	var expertise_count: int = EXPERTISE_COUNT.get(class_id, 0)
	if expertise.size() != expertise_count:
		return "Choose %d expertise" % expertise_count
	var picked: Array = []
	for skill in expertise:
		if not skill in skills or skill in picked:
			return "Invalid expertise"
		picked.append(skill)

	selected_class = class_id
	selected_race = race_id
	character_level = 1
	character = {
		"name": str(data["name"]).strip_edges(),
		"gender": data["gender"],
		"portrait_id": data.get("portrait_id", ""),
		"base_scores": base_scores.duplicate(),
		"skills": skills,
		"expertise": expertise.duplicate(),
		"race_choices": choices.duplicate(true),
		"supply": supply
	}
	update_character_data()
	character_changed.emit()
	return ""


# ---------- SKILL CHECK SRD (T-074) ----------

const SkillDice := preload("res://scripts/systems/dice.gd")

const SKILL_ABILITIES: Dictionary = {
	"Acrobatics": "dex", "Animal Handling": "wis", "Arcana": "int",
	"Athletics": "str", "Deception": "cha", "History": "int",
	"Insight": "wis", "Intimidation": "cha", "Investigation": "int",
	"Medicine": "wis", "Nature": "int", "Perception": "wis",
	"Performance": "cha", "Persuasion": "cha", "Religion": "int",
	"Sleight of Hand": "dex", "Stealth": "dex", "Survival": "wis"
}

# SRD: armor ini memberi disadvantage pada Stealth.
const STEALTH_DISADVANTAGE_ARMOR: Array[String] = ["scale_mail", "chain_mail"]


# Modifier ability + proficiency (dua kali bila expertise).
func get_skill_bonus(skill: String) -> int:
	var data: Dictionary = get_player_data()
	var bonus: int = StatBuilder.modifier(data["abilities"][SKILL_ABILITIES[skill]])
	var proficiency: int = StatBuilder.proficiency_bonus(data["level"])
	if skill in data["expertise"]:
		bonus += proficiency * 2
	elif skill in data["skills"]:
		bonus += proficiency
	return bonus


# mode: "normal" | "advantage" | "disadvantage". Berbeda dari serangan,
# natural 20 / 1 pada ability check TIDAK otomatis berhasil / gagal.
static func resolve_check(rolls: Array, bonus: int, dc: int, mode: String = "normal") -> Dictionary:
	var chosen: int = rolls[0]
	if mode == "advantage":
		chosen = maxi(rolls[0], rolls[1])
	elif mode == "disadvantage":
		chosen = mini(rolls[0], rolls[1])
	return {
		"rolls": rolls,
		"chosen": chosen,
		"bonus": bonus,
		"total": chosen + bonus,
		"dc": dc,
		"success": chosen + bonus >= dc
	}


func skill_check(skill: String, dc: int, mode: String = "normal", dice: RefCounted = null) -> Dictionary:
	if not SKILL_ABILITIES.has(skill):
		push_error("Skill tidak dikenal: " + skill)
		return {}
	var roller: RefCounted = dice if dice != null else SkillDice.new()

	# Disadvantage armor saling meniadakan dengan advantage.
	var armor_id: String = CLASS_METADATA[selected_class]["starting_equipment"]["armor_id"]
	if skill == "Stealth" and armor_id in STEALTH_DISADVANTAGE_ARMOR:
		mode = "normal" if mode == "advantage" else "disadvantage"

	var rolls: Array = []
	for i in (1 if mode == "normal" else 2):
		var value: int = roller.roll(1, 20)["total"]
		# Halfling Lucky: natural 1 dilempar ulang sekali.
		if value == 1 and selected_race == "Halfling":
			value = roller.roll(1, 20)["total"]
		rolls.append(value)

	var result: Dictionary = resolve_check(rolls, get_skill_bonus(skill), dc, mode)
	result["skill"] = skill
	result["ability"] = SKILL_ABILITIES[skill]
	return result


# ---------- LEVEL UP DAN ISTIRAHAT (T-087) ----------

# Jumlah slot spell level 1 class terpilih pada level karakter tertentu.
func _level_1_slots(level: int) -> int:
	var record: Dictionary = StatBuilder.class_record(selected_class)
	if record.has("pact_slots"):
		return int(record["pact_slots"]["count"][level - 1])
	if record.has("spell_slots"):
		var slots: Array = record["spell_slots"][level - 1]
		return int(slots[0]) if not slots.is_empty() else 0
	return 0


# SRD 5.1: HP maksimum naik (nilai tetap hit die + mod CON + bonus race) dan
# slot bertambah. Fitur class lain belum diterapkan. Level tidak bisa turun.
func level_up_to(level: int) -> void:
	if level <= int(player_data["level"]):
		return
	var stats: Dictionary = StatBuilder.build(selected_class, selected_race, level,
		character.get("base_scores", {}),
		character.get("race_choices", {}).get("abilities", []))
	if stats.is_empty():
		push_warning("Level tidak sah: %d" % level)
		return
	var hp_gain: int = int(stats["max_hp"]) - int(player_data["max_hp"])
	var slot_gain: int = _level_1_slots(level) - int(player_data["spell_slots_max"])
	character_level = level
	player_data["level"] = level
	player_data["max_hp"] = stats["max_hp"]
	player_data["hp"] = int(player_data["hp"]) + hp_gain
	player_data["spell_slots_max"] += slot_gain
	player_data["spell_slots"] += slot_gain
	character_changed.emit()


func long_rest() -> void:
	player_data["hp"] = player_data["max_hp"]
	player_data["spell_slots"] = player_data["spell_slots_max"]
	character_changed.emit()


func get_player_data() -> Dictionary:
	var data: Dictionary = player_data.duplicate(true)
	data["dex_mod"] = StatBuilder.modifier(data["abilities"]["dex"])
	data["inventory"] = inventory.duplicate(true)
	return data


func get_player_stat(stat_name: String) -> int:
	return int(player_data.get(stat_name, 0))


func set_player_hp(new_hp: int) -> void:
	player_data["hp"] = clampi(new_hp, 0, int(player_data["max_hp"]))


func take_damage(damage: int) -> void:
	set_player_hp(int(player_data["hp"]) - maxi(damage, 0))
	print("PLAYER HP: ", player_data["hp"])


func heal_player(amount: int) -> void:
	set_player_hp(int(player_data["hp"]) + maxi(amount, 0))


func start_new_adventure() -> void:

	adventure_scene_id = ""
	player_first = false
	scene_check = {}
	character_level = 1
	inventory.clear()
	update_character_data()
	# Bekal pilihan pemain (T-141); potion hadiah Persuasion menambah di atasnya.
	var supply: String = character.get("supply", "")
	if supply != "":
		add_item(supply, ItemData.STARTING_SUPPLIES[supply])
	adventure_active = true
	current_turn = 1
	current_scene_name = "dungeon"
	adventure_started.emit()
	print("================================")
	print("MYTHWEAVER ADVENTURE STARTED")
	print("CLASS: ", selected_class)
	print("RACE: ", selected_race)
	print("HP: ", player_data["hp"])
	print("================================")


func end_adventure() -> void:
	adventure_active = false
	current_scene_name = "main_menu"
	print("ADVENTURE ENDED")


func reset_game() -> void:
	adventure_scene_id = ""
	player_first = false
	scene_check = {}
	character_level = 1
	character = {}
	inventory.clear()
	selected_class = "Warrior"
	selected_race = "Human"
	adventure_active = false
	current_turn = 1
	current_scene_name = "main_menu"
	update_character_data()
	print("GAME DATA RESET")


# ---------- SIMPAN / MUAT (T-077a) ----------

# Satu slot. false = tidak ada adventure berjalan atau file gagal ditulis.
func save_game() -> bool:
	if not adventure_active or adventure_scene_id == "":
		return false
	var main_script: Variant = load(MAIN_SCRIPT_PATH)
	var data: Dictionary = {
		"version": SAVE_VERSION,
		"selected_class": selected_class,
		"selected_race": selected_race,
		"character": character,
		"character_level": character_level,
		# Termasuk HP, slot, dan level.
		"player_data": player_data,
		"inventory": inventory,
		"adventure_scene_id": adventure_scene_id,
		"player_first": player_first,
		"scene_check": scene_check,
		# ID combat yang dimasuki tanpa Second Wind; "" = tersedia.
		"wind_spent_entering": main_script.wind_spent_entering,
		# Rage terpakai dan ID combat tujuannya; "" = Rage penuh.
		"rage_spent_entering": main_script.rage_spent_entering,
		"rage_entering_id": main_script.rage_entering_id
	}
	# Tulis ke file sementara dulu agar save lama tidak rusak bila game tertutup.
	var temp_path: String = save_path + ".tmp"
	var file := FileAccess.open(temp_path, FileAccess.WRITE)
	if file == null:
		push_warning("Save gagal dibuka: %d" % FileAccess.get_open_error())
		return false
	file.store_var(data)
	var error: Error = file.get_error()
	file.close()
	if error != OK or DirAccess.rename_absolute(temp_path, save_path) != OK:
		push_warning("Save gagal ditulis")
		return false
	return true


# false = tidak ada save atau rusak; data permainan tidak berubah.
func load_game() -> bool:
	var data: Dictionary = _read_save()
	if data.is_empty():
		return false
	selected_class = data["selected_class"]
	selected_race = data["selected_race"]
	character = data["character"]
	character_level = data["character_level"]
	player_data = data["player_data"]
	inventory = data["inventory"]
	adventure_scene_id = data["adventure_scene_id"]
	player_first = data["player_first"]
	# Save sebelum T-125 tidak punya kunci ini.
	scene_check = data.get("scene_check", {})
	var main_script: Variant = load(MAIN_SCRIPT_PATH)
	main_script.wind_spent_entering = data["wind_spent_entering"]
	# Save sebelum T-126 tidak punya kunci Rage.
	main_script.rage_spent_entering = data.get("rage_spent_entering", 0)
	main_script.rage_entering_id = data.get("rage_entering_id", "")
	adventure_active = true
	current_turn = 1
	current_scene_name = "dungeon"
	character_changed.emit()
	return true


# true hanya bila save bisa dimuat.
func has_save() -> bool:
	return not _read_save().is_empty()


# ---------- HERO TERSIMPAN (T-135) ----------
# Terpisah dari auto-save: tidak ikut terhapus saat adventure tamat.

var heroes_path: String = "user://heroes.dat"


# [] = belum ada; null = file ada tapi tidak terbaca.
func load_heroes() -> Variant:
	if not FileAccess.file_exists(heroes_path):
		return []
	var file := FileAccess.open(heroes_path, FileAccess.READ)
	if file == null or file.get_length() < 8 or file.get_32() != file.get_length() - 4:
		return null
	file.seek(0)
	var value: Variant = file.get_var()
	return value if value is Array else null


func save_hero() -> bool:
	var heroes: Variant = load_heroes()
	if heroes == null:
		return false # jangan menimpa file yang tidak terbaca
	heroes.append({
		"selected_class": selected_class,
		"selected_race": selected_race,
		"character": character.duplicate(true),
		"character_level": character_level,
		"player_data": player_data.duplicate(true),
		"inventory": inventory.duplicate(true)
	})
	var temp_path: String = heroes_path + ".tmp"
	var file := FileAccess.open(temp_path, FileAccess.WRITE)
	if file == null:
		return false
	file.store_var(heroes)
	var error: Error = file.get_error()
	file.close()
	return error == OK and DirAccess.rename_absolute(temp_path, heroes_path) == OK


func delete_save() -> void:
	for path in [save_path, save_path + ".tmp"]:
		if FileAccess.file_exists(path):
			DirAccess.remove_absolute(path)


# {} = tidak ada, rusak, atau isinya tidak sah.
func _read_save() -> Dictionary:
	if not FileAccess.file_exists(save_path):
		return {}
	var file := FileAccess.open(save_path, FileAccess.READ)
	# store_var menulis panjang data (4 byte) di depan; file terpotong ditolak di sini.
	if file == null or file.get_length() < 8 or file.get_32() != file.get_length() - 4:
		return {}
	file.seek(0)
	var value: Variant = file.get_var()
	if not value is Dictionary:
		return {}
	var data: Dictionary = value
	var types: Dictionary = {
		"version": TYPE_INT, "selected_class": TYPE_STRING, "selected_race": TYPE_STRING,
		"character": TYPE_DICTIONARY, "character_level": TYPE_INT,
		"player_data": TYPE_DICTIONARY, "inventory": TYPE_ARRAY,
		"adventure_scene_id": TYPE_STRING, "player_first": TYPE_BOOL,
		"wind_spent_entering": TYPE_STRING
	}
	for key in types:
		if typeof(data.get(key)) != types[key]:
			return {}
	if not data.get("scene_check", {}) is Dictionary:
		return {}
	if (typeof(data.get("rage_spent_entering", 0)) != TYPE_INT
			or typeof(data.get("rage_entering_id", "")) != TYPE_STRING):
		return {}
	if (data["version"] != SAVE_VERSION
			or not CLASS_COMBAT_PROFILES.has(data["selected_class"])
			or not RACE_METADATA.has(data["selected_race"])
			or not AdventureData.SCENES[SAVE_ADVENTURE].has(data["adventure_scene_id"])):
		return {}
	# player_data yang sedang aktif dipakai sebagai contoh bentuk yang sah.
	for key in player_data:
		if typeof(data["player_data"].get(key)) != typeof(player_data[key]):
			return {}
	for entry in data["inventory"]:
		if (not entry is Dictionary or typeof(entry.get("id")) != TYPE_STRING
				or typeof(entry.get("qty")) != TYPE_INT):
			return {}
	return data
