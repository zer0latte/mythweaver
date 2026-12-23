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

# Public metadata DB references for Character Selection / ability UI.
const CLASS_METADATA: Dictionary = ClassData.CLASS_DATABASE
const ABILITY_METADATA: Dictionary = AbilityData.ABILITY_DATABASE
const RACE_METADATA: Dictionary = RaceData.RACE_DATABASE

# Combat profiles remain Mythweaver prototype stats, not D&D stat conversion.
# Fighter maps to the legacy Warrior combat profile.
const CLASS_COMBAT_PROFILES: Dictionary = {
	"Warrior": {
		"max_hp": 24, "attack": 7, "defense": 3, "ac": 15,
		"attack_range": 1, "movement": 6,
		"description": "A powerful frontline fighter."
	},
	"Fighter": {
		"max_hp": 24, "attack": 7, "defense": 3, "ac": 15,
		"attack_range": 1, "movement": 6,
		"description": "A trained weapon specialist."
	},
	"Barbarian": {
		"max_hp": 26, "attack": 7, "defense": 2, "ac": 13,
		"attack_range": 1, "movement": 6,
		"description": "A fierce frontline combatant."
	},
	"Bard": {
		"max_hp": 18, "attack": 4, "defense": 1, "ac": 12,
		"attack_range": 2, "movement": 6,
		"description": "A versatile performer and support adventurer."
	},
	"Cleric": {
		"max_hp": 20, "attack": 5, "defense": 2, "ac": 14,
		"attack_range": 2, "movement": 6,
		"description": "A divine support and combatant."
	},
	"Druid": {
		"max_hp": 18, "attack": 4, "defense": 1, "ac": 12,
		"attack_range": 3, "movement": 6,
		"description": "A nature-connected spellcaster."
	},
	"Monk": {
		"max_hp": 18, "attack": 6, "defense": 2, "ac": 14,
		"attack_range": 1, "movement": 7,
		"description": "A swift martial artist."
	},
	"Paladin": {
		"max_hp": 22, "attack": 6, "defense": 3, "ac": 15,
		"attack_range": 1, "movement": 6,
		"description": "A resilient holy warrior."
	},
	"Ranger": {
		"max_hp": 18, "attack": 6, "defense": 1, "ac": 13,
		"attack_range": 4, "movement": 6,
		"description": "A ranged fighter skilled with bows."
	},
	"Rogue": {
		"max_hp": 18, "attack": 6, "defense": 1, "ac": 13,
		"attack_range": 2, "movement": 7,
		"description": "A nimble specialist in precision attacks."
	},
	"Sorcerer": {
		"max_hp": 16, "attack": 4, "defense": 0, "ac": 11,
		"attack_range": 4, "movement": 6,
		"description": "A spellcaster with innate magic."
	},
	"Warlock": {
		"max_hp": 18, "attack": 5, "defense": 1, "ac": 12,
		"attack_range": 4, "movement": 6,
		"description": "A spellcaster empowered by a pact."
	},
	"Wizard": {
		"max_hp": 16, "attack": 4, "defense": 0, "ac": 11,
		"attack_range": 4, "movement": 6,
		"description": "A scholarly arcane spellcaster."
	}
}

# Prototype racial bonuses are retained for Human and Elf.
# Other race traits are metadata-only for this bridge stage.
const RACE_COMBAT_PROFILES: Dictionary = {
	"Human": {
		"hp_bonus": 2, "attack_bonus": 0, "defense_bonus": 0,
		"ac_bonus": 0, "range_bonus": 0,
		"description": "Versatile and adaptable."
	},
	"Elf": {
		"hp_bonus": 0, "attack_bonus": 1, "defense_bonus": 0,
		"ac_bonus": 0, "range_bonus": 0,
		"description": "Agile and naturally gifted."
	}
}

var selected_class: String = "Warrior"
var selected_race: String = "Human"

var adventure_active: bool = false
var current_scene_name: String = "main_menu"
var current_turn: int = 1

var player_data: Dictionary = {
	"name": "Adventurer",
	"class": "Warrior",
	"race": "Human",
	"level": 1,
	"max_hp": 26,
	"hp": 26,
	"attack": 7,
	"defense": 3,
	"ac": 15,
	"attack_range": 1,
	"movement": 6
}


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
	selected_class = class_id
	update_character_data()
	character_changed.emit()
	print("CLASS SELECTED: ", selected_class)


func select_race(race_name: String) -> void:
	if not RACE_METADATA.has(race_name):
		push_warning("Invalid race: " + race_name)
		return
	selected_race = race_name
	update_character_data()
	character_changed.emit()
	print("RACE SELECTED: ", selected_race)


func update_character_data() -> void:
	var class_data: Dictionary = CLASS_COMBAT_PROFILES.get(selected_class, CLASS_COMBAT_PROFILES["Warrior"])
	var race_data: Dictionary = RACE_COMBAT_PROFILES.get(selected_race, {
		"hp_bonus": 0, "attack_bonus": 0, "defense_bonus": 0,
		"ac_bonus": 0, "range_bonus": 0
	})

	var calculated_max_hp: int = int(class_data["max_hp"]) + int(race_data["hp_bonus"])
	var calculated_attack: int = int(class_data["attack"]) + int(race_data["attack_bonus"])
	var calculated_defense: int = int(class_data["defense"]) + int(race_data["defense_bonus"])
	var calculated_ac: int = int(class_data["ac"]) + int(race_data["ac_bonus"])
	var calculated_range: int = int(class_data["attack_range"]) + int(race_data["range_bonus"])

	player_data = {
		"name": "Adventurer",
		"class": selected_class,
		"race": selected_race,
		"level": 1,
		"max_hp": calculated_max_hp,
		"hp": calculated_max_hp,
		"attack": calculated_attack,
		"defense": calculated_defense,
		"ac": calculated_ac,
		"attack_range": calculated_range,
		"movement": int(class_data["movement"])
	}


func get_player_data() -> Dictionary:
	return player_data.duplicate(true)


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
	selected_class = "Warrior"
	selected_race = "Human"
	adventure_active = false
	current_turn = 1
	current_scene_name = "main_menu"
	update_character_data()
	print("GAME DATA RESET")
