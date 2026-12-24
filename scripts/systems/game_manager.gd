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
	var stats: Dictionary = StatBuilder.build(selected_class, selected_race, 1)
	if stats.is_empty():
		push_warning("Stat tidak bisa dihitung: %s %s" % [selected_class, selected_race])
		return

	var size: String = RaceData.RACE_DATABASE[selected_race]["size"]

	player_data = {
		"name": "Adventurer",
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
		# Dipakai layar pilih karakter lama; SRD tidak punya defense.
		"attack": stats["attack_bonus"],
		"defense": 0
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
