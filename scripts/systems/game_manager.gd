extends Node

# ==================================================
# MYTHWEAVER - GAME MANAGER
# GODOT 4.8 | A3c CHARACTER DATA BRIDGE
# ==================================================

signal character_changed
signal adventure_started

const ClassData = preload("res://scripts/data/class_database.gd")
const AbilityData = preload("res://scripts/data/ability_database.gd")
const RaceData = preload("res://scripts/data/race_database.gd")
const StatBuilder = preload("res://scripts/systems/stat_builder.gd")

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
# Bertahan saat data dibangun ulang (mis. restart combat).
var character_level: int = 1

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

	if character_level > 1:
		level_up_to(character_level)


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
		"race_choices": choices.duplicate(true)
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
	character_level = 1
	update_character_data()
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
	character_level = 1
	character = {}
	selected_class = "Warrior"
	selected_race = "Human"
	adventure_active = false
	current_turn = 1
	current_scene_name = "main_menu"
	update_character_data()
	print("GAME DATA RESET")
