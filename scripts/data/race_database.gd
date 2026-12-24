extends RefCounted

# Data race sesuai SRD 5.1 (CC-BY-4.0, lihat docs/SRD_ATTRIBUTION.txt).
# Subrace SRD sudah digabung ke race induknya (lihat "subrace").
# BELUM dipakai combat: combat masih memakai profil di GameManager.
# "movement" = tile per giliran (speed_ft / 5).
# "ability_bonuses" = bonus tetap; "ability_choice" = bonus pilihan (Half-Elf).
# Kunci opsional (mis. "hp_bonus_per_level") baca dengan .get().
const RACE_DATABASE: Dictionary = {
	"Human": {
		"traits": [
			"Versatile"
		],
		"subrace": "",
		"size": "Medium",
		"speed_ft": 30,
		"movement": 6,
		"ability_bonuses": {"str": 1, "dex": 1, "con": 1, "int": 1, "wis": 1, "cha": 1},
		"darkvision_ft": 0,
		"languages": ["Common"],
		"extra_languages": 1,
		"summary": "Flexible and adaptable."
	},
	"Elf": {
		"traits": [
			"Darkvision",
			"Keen Senses",
			"Fey Ancestry",
			"Trance",
			"Elf Weapon Training",
			"Cantrip",
			"Extra Language"
		],
		"subrace": "High Elf",
		"size": "Medium",
		"speed_ft": 30,
		"movement": 6,
		"ability_bonuses": {"dex": 2, "int": 1},
		"darkvision_ft": 60,
		"languages": ["Common", "Elvish"],
		"extra_languages": 1,
		"weapon_proficiencies": ["Longsword", "Shortsword", "Shortbow", "Longbow"],
		"skill_proficiencies": ["Perception"],
		"bonus_cantrips": 1,
		"summary": "Agile folk with fey ancestry."
	},
	"Dwarf": {
		"traits": [
			"Darkvision",
			"Dwarven Resilience",
			"Dwarven Combat Training",
			"Tool Proficiency",
			"Stonecunning",
			"Dwarven Toughness"
		],
		"subrace": "Hill Dwarf",
		"size": "Medium",
		"speed_ft": 25,
		"movement": 5,
		"ability_bonuses": {"con": 2, "wis": 1},
		"darkvision_ft": 60,
		"languages": ["Common", "Dwarvish"],
		"extra_languages": 0,
		"weapon_proficiencies": ["Battleaxe", "Handaxe", "Light Hammer", "Warhammer"],
		"hp_bonus_per_level": 1,
		"damage_resistances": ["Poison"],
		"ignores_heavy_armor_speed_penalty": true,
		"summary": "Resilient and sturdy."
	},
	"Halfling": {
		"traits": [
			"Lucky",
			"Brave",
			"Halfling Nimbleness",
			"Naturally Stealthy"
		],
		"subrace": "Lightfoot",
		"size": "Small",
		"speed_ft": 25,
		"movement": 5,
		"ability_bonuses": {"dex": 2, "cha": 1},
		"darkvision_ft": 0,
		"languages": ["Common", "Halfling"],
		"extra_languages": 0,
		"summary": "Small, nimble and fortunate."
	},
	"Dragonborn": {
		"traits": [
			"Draconic Ancestry",
			"Breath Weapon",
			"Damage Resistance"
		],
		"subrace": "",
		"size": "Medium",
		"speed_ft": 30,
		"movement": 6,
		"ability_bonuses": {"str": 2, "cha": 1},
		"darkvision_ft": 0,
		"languages": ["Common", "Draconic"],
		"extra_languages": 0,
		"summary": "Draconic heritage with breath power."
	},
	"Gnome": {
		"traits": [
			"Darkvision",
			"Gnome Cunning",
			"Artificer's Lore",
			"Tinker"
		],
		"subrace": "Rock Gnome",
		"size": "Small",
		"speed_ft": 25,
		"movement": 5,
		"ability_bonuses": {"int": 2, "con": 1},
		"darkvision_ft": 60,
		"languages": ["Common", "Gnomish"],
		"extra_languages": 0,
		"summary": "Small folk with clever minds."
	},
	"Half-Elf": {
		"traits": [
			"Darkvision",
			"Fey Ancestry",
			"Skill Versatility"
		],
		"subrace": "",
		"size": "Medium",
		"speed_ft": 30,
		"movement": 6,
		"ability_bonuses": {"cha": 2},
		"darkvision_ft": 60,
		"languages": ["Common", "Elvish"],
		"extra_languages": 1,
		"ability_choice": {"count": 2, "amount": 1, "exclude": ["cha"]},
		"skill_choices": 2,
		"summary": "Blend of human adaptability and elven heritage."
	},
	"Half-Orc": {
		"traits": [
			"Darkvision",
			"Menacing",
			"Relentless Endurance",
			"Savage Attacks"
		],
		"subrace": "",
		"size": "Medium",
		"speed_ft": 30,
		"movement": 6,
		"ability_bonuses": {"str": 2, "con": 1},
		"darkvision_ft": 60,
		"languages": ["Common", "Orc"],
		"extra_languages": 0,
		"skill_proficiencies": ["Intimidation"],
		"summary": "Powerful and tenacious."
	},
	"Tiefling": {
		"traits": [
			"Darkvision",
			"Hellish Resistance",
			"Infernal Legacy"
		],
		"subrace": "",
		"size": "Medium",
		"speed_ft": 30,
		"movement": 6,
		"ability_bonuses": {"cha": 2, "int": 1},
		"darkvision_ft": 60,
		"languages": ["Common", "Infernal"],
		"extra_languages": 0,
		"damage_resistances": ["Fire"],
		"summary": "Infernal heritage and innate magic."
	}
}

# Draconic Ancestry SRD 5.1. Jenis naga menentukan resistance dan Breath Weapon.
# line: 5 x 30 ft (6 tile); cone: 15 ft (3 tile). Breath Weapon belum dipakai combat.
const DRAGON_ANCESTRY_DATABASE: Dictionary = {
	"Black": {"damage_type": "Acid", "breath_shape": "line", "breath_length_tiles": 6, "save_ability": "dex"},
	"Blue": {"damage_type": "Lightning", "breath_shape": "line", "breath_length_tiles": 6, "save_ability": "dex"},
	"Brass": {"damage_type": "Fire", "breath_shape": "line", "breath_length_tiles": 6, "save_ability": "dex"},
	"Bronze": {"damage_type": "Lightning", "breath_shape": "line", "breath_length_tiles": 6, "save_ability": "dex"},
	"Copper": {"damage_type": "Acid", "breath_shape": "line", "breath_length_tiles": 6, "save_ability": "dex"},
	"Gold": {"damage_type": "Fire", "breath_shape": "cone", "breath_length_tiles": 3, "save_ability": "dex"},
	"Green": {"damage_type": "Poison", "breath_shape": "cone", "breath_length_tiles": 3, "save_ability": "con"},
	"Red": {"damage_type": "Fire", "breath_shape": "cone", "breath_length_tiles": 3, "save_ability": "dex"},
	"Silver": {"damage_type": "Cold", "breath_shape": "cone", "breath_length_tiles": 3, "save_ability": "con"},
	"White": {"damage_type": "Cold", "breath_shape": "cone", "breath_length_tiles": 3, "save_ability": "con"}
}
