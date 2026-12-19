
extends Node

# ==================================================
# MYTHWEAVER
# GAME MANAGER
# PROTOTYPE 1.0
# GODOT 4.8
# ==================================================

signal character_changed
signal adventure_started

# ==================================================
# CHARACTER SELECTION
# ==================================================

var selected_class: String = "Warrior"
var selected_race: String = "Human"

# ==================================================
# ADVENTURE DATA
# ==================================================

var adventure_active: bool = false
var current_scene_name: String = "main_menu"
var current_turn: int = 1

# ==================================================
# PLAYER DATA
# ==================================================

var player_data: Dictionary = {
	"name": "Adventurer",
	"class": "Warrior",
	"race": "Human",
	"level": 1,
	"max_hp": 20,
	"hp": 20,
	"attack": 5,
	"defense": 2,
	"ac": 15,
	"attack_range": 1,
	"movement": 6
}

# ==================================================
# CLASS DATABASE
# ==================================================

const CLASS_DATABASE = {
	"Warrior": {
		"max_hp": 24,
		"attack": 7,
		"defense": 3,
		"ac": 15,
		"attack_range": 1,
		"movement": 6,
		"description": "A powerful melee fighter."
	},

	"Ranger": {
		"max_hp": 18,
		"attack": 6,
		"defense": 1,
		"ac": 13,
		"attack_range": 4,
		"movement": 6,
		"description": "A ranged fighter skilled with bows."
	}
}

# ==================================================
# RACE DATABASE
# ==================================================

const RACE_DATABASE = {
	"Human": {
		"hp_bonus": 2,
		"attack_bonus": 0,
		"defense_bonus": 0,
		"ac_bonus": 0,
		"range_bonus": 0,
		"description": "Versatile and adaptable."
	},

	"Elf": {
		"hp_bonus": 0,
		"attack_bonus": 1,
		"defense_bonus": 0,
		"ac_bonus": 0,
		"range_bonus": 1,
		"description": "Agile and naturally gifted."
	}
}


# ==================================================
# CHARACTER MANAGEMENT
# ==================================================

func select_class(class_id: String) -> void:

	if not CLASS_DATABASE.has(class_id):
		push_warning("Invalid class: " + class_id)
		return

	selected_class = class_id

	update_character_data()
	character_changed.emit()

	print("CLASS SELECTED: ", selected_class)


func select_race(race_name: String) -> void:

	if not RACE_DATABASE.has(race_name):
		push_warning("Invalid race: " + race_name)
		return

	selected_race = race_name

	update_character_data()
	character_changed.emit()

	print("RACE SELECTED: ", selected_race)


# ==================================================
# UPDATE CHARACTER STATS
# ==================================================

func update_character_data() -> void:

	var class_data: Dictionary = CLASS_DATABASE[selected_class]
	var race_data: Dictionary = RACE_DATABASE[selected_race]

	var calculated_max_hp: int = (
		class_data["max_hp"] + race_data["hp_bonus"]
	)

	var calculated_attack: int = (
		class_data["attack"] + race_data["attack_bonus"]
	)

	var calculated_defense: int = (
		class_data["defense"] + race_data["defense_bonus"]
	)

	var calculated_ac: int = (
		class_data["ac"] + race_data["ac_bonus"]
	)

	var calculated_range: int = (
		class_data["attack_range"] + race_data["range_bonus"]
	)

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
		"movement": class_data["movement"]
	}


# ==================================================
# PLAYER DATA ACCESS
# ==================================================

func get_player_data() -> Dictionary:

	return player_data.duplicate(true)


func get_player_stat(stat_name: String) -> int:

	return int(player_data.get(stat_name, 0))


func set_player_hp(new_hp: int) -> void:

	player_data["hp"] = clampi(
		new_hp,
		0,
		player_data["max_hp"]
	)


func take_damage(damage: int) -> void:

	set_player_hp(
		player_data["hp"] - maxi(damage, 0)
	)

	print("PLAYER HP: ", player_data["hp"])


func heal_player(amount: int) -> void:

	set_player_hp(
		player_data["hp"] + maxi(amount, 0)
	)


# ==================================================
# ADVENTURE MANAGEMENT
# ==================================================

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


# ==================================================
# DEBUG
# ==================================================

func print_character_status() -> void:

	print("========== CHARACTER ==========")
	print("CLASS: ", selected_class)
	print("RACE: ", selected_race)
	print("HP: ", player_data["hp"], "/", player_data["max_hp"])
	print("ATTACK: ", player_data["attack"])
	print("DEFENSE: ", player_data["defense"])
	print("AC: ", player_data["ac"])
	print("RANGE: ", player_data["attack_range"])
	print("MOVEMENT: ", player_data["movement"])
	print("===============================")


func _ready() -> void:

	update_character_data()

	print("MYTHWEAVER GAME MANAGER INITIALIZED")
	print_character_status()
