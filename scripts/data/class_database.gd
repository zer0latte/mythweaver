extends RefCounted

# Mythweaver class data baseline (D&D 5e 2014 / SRD 5.1 reference).
# Descriptions are summarized. Adapt balance to Mythweaver's own rules.
# Data class sesuai SRD 5.1 (CC-BY-4.0, lihat docs/SRD_ATTRIBUTION.txt),
# mengikuti spesifikasi T-021 dan T-027. BELUM dipakai combat.
# Larik 20 elemen: indeks = level - 1. spell_slots[level - 1][level_spell - 1].
# Kunci opsional baca dengan .get(). dex_cap -1 = tanpa batas.
# damage_die 0 = tidak ada damage; range_tiles 0 = belum ditentukan.
# Spell disiapkan = mod ability + floor(level * prepared_level_factor), minimal 1.
const CLASS_DATABASE: Dictionary = {
	"Barbarian": {
		"hit_die": 12,
		"primary_abilities": [
			"Strength"
		],
		"saving_throws": [
			"Strength",
			"Constitution"
		],
		"armor": [
			"Light",
			"Medium",
			"Shield"
		],
		"weapons": [
			"Simple",
			"Martial"
		],
		"level_1_features": [
			"Rage",
			"Unarmored Defense"
		],
		"spellcasting": false,
		"level_2_features": ["Reckless Attack", "Danger Sense"],
		"standard_array": {"Strength": 15, "Dexterity": 13, "Constitution": 14, "Intelligence": 8, "Wisdom": 12, "Charisma": 10},
		"skill_choices": {"count": 2, "options": ["Animal Handling", "Athletics", "Intimidation", "Nature", "Perception", "Survival"]},
		"starting_equipment": {"weapon_id": "greataxe", "armor_id": "", "shield_id": ""},
		"attack_abilities": ["Strength"],
		"unarmored_ac_abilities": ["Dexterity", "Constitution"]
	},
	"Bard": {
		"hit_die": 8,
		"primary_abilities": [
			"Charisma"
		],
		"saving_throws": [
			"Dexterity",
			"Charisma"
		],
		"armor": [
			"Light"
		],
		"weapons": [
			"Simple",
			"Hand Crossbow",
			"Longsword",
			"Rapier",
			"Shortsword"
		],
		"level_1_features": [
			"Spellcasting",
			"Bardic Inspiration"
		],
		"spellcasting": true,
		"level_2_features": ["Jack of All Trades", "Song of Rest"],
		"standard_array": {"Strength": 8, "Dexterity": 14, "Constitution": 13, "Intelligence": 10, "Wisdom": 12, "Charisma": 15},
		"skill_choices": {"count": 3, "options": ["Acrobatics", "Animal Handling", "Arcana", "Athletics", "Deception", "History", "Insight", "Intimidation", "Investigation", "Medicine", "Nature", "Perception", "Performance", "Persuasion", "Religion", "Sleight of Hand", "Stealth", "Survival"]},
		"starting_equipment": {"weapon_id": "rapier", "armor_id": "leather", "shield_id": ""},
		"attack_abilities": ["Strength", "Dexterity"],
		"spellcasting_ability": "Charisma",
		"spell_mode": "known",
		"cantrip_options": {"attack": ["vicious_mockery"], "support": ["true_strike", "minor_illusion"]},
		"cantrips_known": [2, 2, 2, 3, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4],
		"spells_known": [4, 5, 6, 7, 8, 9, 10, 11, 12, 14, 15, 15, 16, 18, 19, 19, 20, 22, 22, 22],
		"spell_slots": [[2], [3], [4, 2], [4, 3], [4, 3, 2], [4, 3, 3], [4, 3, 3, 1], [4, 3, 3, 2], [4, 3, 3, 3, 1], [4, 3, 3, 3, 2], [4, 3, 3, 3, 2, 1], [4, 3, 3, 3, 2, 1], [4, 3, 3, 3, 2, 1, 1], [4, 3, 3, 3, 2, 1, 1], [4, 3, 3, 3, 2, 1, 1, 1], [4, 3, 3, 3, 2, 1, 1, 1], [4, 3, 3, 3, 2, 1, 1, 1, 1], [4, 3, 3, 3, 3, 1, 1, 1, 1], [4, 3, 3, 3, 3, 2, 1, 1, 1], [4, 3, 3, 3, 3, 2, 2, 1, 1]]
	},
	"Cleric": {
		"hit_die": 8,
		"primary_abilities": [
			"Wisdom"
		],
		"saving_throws": [
			"Wisdom",
			"Charisma"
		],
		"armor": [
			"Light",
			"Medium",
			"Shield"
		],
		"weapons": [
			"Simple"
		],
		"level_1_features": [
			"Spellcasting",
			"Divine Domain"
		],
		"spellcasting": true,
		"level_2_features": ["Channel Divinity", "Divine Domain Feature"],
		"standard_array": {"Strength": 14, "Dexterity": 8, "Constitution": 13, "Intelligence": 10, "Wisdom": 15, "Charisma": 12},
		"skill_choices": {"count": 2, "options": ["History", "Insight", "Medicine", "Persuasion", "Religion"]},
		"starting_equipment": {"weapon_id": "mace", "armor_id": "scale_mail", "shield_id": "shield"},
		"attack_abilities": ["Strength"],
		"spellcasting_ability": "Wisdom",
		"spell_mode": "prepared",
		"cantrip_options": {"attack": ["sacred_flame"], "support": ["guidance", "spare_the_dying"]},
		"cantrips_known": [3, 3, 3, 4, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5],
		"prepared_level_factor": 1,
		"spell_slots": [[2], [3], [4, 2], [4, 3], [4, 3, 2], [4, 3, 3], [4, 3, 3, 1], [4, 3, 3, 2], [4, 3, 3, 3, 1], [4, 3, 3, 3, 2], [4, 3, 3, 3, 2, 1], [4, 3, 3, 3, 2, 1], [4, 3, 3, 3, 2, 1, 1], [4, 3, 3, 3, 2, 1, 1], [4, 3, 3, 3, 2, 1, 1, 1], [4, 3, 3, 3, 2, 1, 1, 1], [4, 3, 3, 3, 2, 1, 1, 1, 1], [4, 3, 3, 3, 3, 1, 1, 1, 1], [4, 3, 3, 3, 3, 2, 1, 1, 1], [4, 3, 3, 3, 3, 2, 2, 1, 1]]
	},
	"Druid": {
		"hit_die": 8,
		"primary_abilities": [
			"Wisdom"
		],
		"saving_throws": [
			"Intelligence",
			"Wisdom"
		],
		"armor": [
			"Light",
			"Medium (nonmetal)",
			"Shield (nonmetal)"
		],
		"weapons": [
			"Club",
			"Dagger",
			"Dart",
			"Javelin",
			"Mace",
			"Quarterstaff",
			"Scimitar",
			"Sickle",
			"Sling",
			"Spear"
		],
		"level_1_features": [
			"Druidic",
			"Spellcasting"
		],
		"spellcasting": true,
		"level_2_features": ["Wild Shape", "Druid Circle"],
		"standard_array": {"Strength": 8, "Dexterity": 13, "Constitution": 14, "Intelligence": 12, "Wisdom": 15, "Charisma": 10},
		"skill_choices": {"count": 2, "options": ["Arcana", "Animal Handling", "Insight", "Medicine", "Nature", "Perception", "Religion", "Survival"]},
		"starting_equipment": {"weapon_id": "scimitar", "armor_id": "leather", "shield_id": "shield"},
		"attack_abilities": ["Strength", "Dexterity"],
		"spellcasting_ability": "Wisdom",
		"spell_mode": "prepared",
		"cantrip_options": {"attack": ["produce_flame", "poison_spray"], "support": ["guidance", "resistance"]},
		"cantrips_known": [2, 2, 2, 3, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4],
		"prepared_level_factor": 1,
		"spell_slots": [[2], [3], [4, 2], [4, 3], [4, 3, 2], [4, 3, 3], [4, 3, 3, 1], [4, 3, 3, 2], [4, 3, 3, 3, 1], [4, 3, 3, 3, 2], [4, 3, 3, 3, 2, 1], [4, 3, 3, 3, 2, 1], [4, 3, 3, 3, 2, 1, 1], [4, 3, 3, 3, 2, 1, 1], [4, 3, 3, 3, 2, 1, 1, 1], [4, 3, 3, 3, 2, 1, 1, 1], [4, 3, 3, 3, 2, 1, 1, 1, 1], [4, 3, 3, 3, 3, 1, 1, 1, 1], [4, 3, 3, 3, 3, 2, 1, 1, 1], [4, 3, 3, 3, 3, 2, 2, 1, 1]]
	},
	"Fighter": {
		"hit_die": 10,
		"primary_abilities": [
			"Strength",
			"Dexterity"
		],
		"saving_throws": [
			"Strength",
			"Constitution"
		],
		"armor": [
			"All",
			"Shield"
		],
		"weapons": [
			"Simple",
			"Martial"
		],
		"level_1_features": [
			"Fighting Style",
			"Second Wind"
		],
		"spellcasting": false,
		"level_2_features": ["Action Surge"],
		"standard_array": {"Strength": 15, "Dexterity": 13, "Constitution": 14, "Intelligence": 8, "Wisdom": 12, "Charisma": 10},
		"skill_choices": {"count": 2, "options": ["Acrobatics", "Animal Handling", "Athletics", "History", "Insight", "Intimidation", "Perception", "Survival"]},
		"starting_equipment": {"weapon_id": "longsword", "armor_id": "chain_mail", "shield_id": "shield"},
		"attack_abilities": ["Strength"]
	},
	"Monk": {
		"hit_die": 8,
		"primary_abilities": [
			"Dexterity",
			"Wisdom"
		],
		"saving_throws": [
			"Strength",
			"Dexterity"
		],
		"armor": [
			"None"
		],
		"weapons": [
			"Simple",
			"Shortsword"
		],
		"level_1_features": [
			"Unarmored Defense",
			"Martial Arts"
		],
		"spellcasting": false,
		"level_2_features": ["Ki", "Unarmored Movement"],
		"standard_array": {"Strength": 10, "Dexterity": 15, "Constitution": 13, "Intelligence": 8, "Wisdom": 14, "Charisma": 12},
		"skill_choices": {"count": 2, "options": ["Acrobatics", "Athletics", "History", "Insight", "Religion", "Stealth"]},
		"starting_equipment": {"weapon_id": "shortsword", "armor_id": "", "shield_id": ""},
		"attack_abilities": ["Strength", "Dexterity"],
		"unarmored_ac_abilities": ["Dexterity", "Wisdom"]
	},
	"Paladin": {
		"hit_die": 10,
		"primary_abilities": [
			"Strength",
			"Charisma"
		],
		"saving_throws": [
			"Wisdom",
			"Charisma"
		],
		"armor": [
			"All",
			"Shield"
		],
		"weapons": [
			"Simple",
			"Martial"
		],
		"level_1_features": [
			"Divine Sense",
			"Lay on Hands"
		],
		"spellcasting": false,
		"level_2_features": ["Fighting Style", "Spellcasting", "Divine Smite"],
		"standard_array": {"Strength": 15, "Dexterity": 8, "Constitution": 13, "Intelligence": 10, "Wisdom": 12, "Charisma": 14},
		"skill_choices": {"count": 2, "options": ["Athletics", "Insight", "Intimidation", "Medicine", "Persuasion", "Religion"]},
		"starting_equipment": {"weapon_id": "longsword", "armor_id": "chain_mail", "shield_id": "shield"},
		"attack_abilities": ["Strength"],
		"spellcasting_ability": "Charisma",
		"spell_mode": "prepared",
		"prepared_level_factor": 0.5,
		"spell_slots": [[], [2], [3], [3], [4, 2], [4, 2], [4, 3], [4, 3], [4, 3, 2], [4, 3, 2], [4, 3, 3], [4, 3, 3], [4, 3, 3, 1], [4, 3, 3, 1], [4, 3, 3, 2], [4, 3, 3, 2], [4, 3, 3, 3, 1], [4, 3, 3, 3, 1], [4, 3, 3, 3, 2], [4, 3, 3, 3, 2]]
	},
	"Ranger": {
		"hit_die": 10,
		"primary_abilities": [
			"Dexterity",
			"Wisdom"
		],
		"saving_throws": [
			"Strength",
			"Dexterity"
		],
		"armor": [
			"Light",
			"Medium",
			"Shield"
		],
		"weapons": [
			"Simple",
			"Martial"
		],
		"level_1_features": [
			"Favored Enemy",
			"Natural Explorer"
		],
		"spellcasting": false,
		"level_2_features": ["Fighting Style", "Spellcasting"],
		"standard_array": {"Strength": 10, "Dexterity": 15, "Constitution": 13, "Intelligence": 8, "Wisdom": 14, "Charisma": 12},
		"skill_choices": {"count": 3, "options": ["Animal Handling", "Athletics", "Insight", "Investigation", "Nature", "Perception", "Stealth", "Survival"]},
		"starting_equipment": {"weapon_id": "longbow", "armor_id": "scale_mail", "shield_id": ""},
		"attack_abilities": ["Dexterity"],
		"spellcasting_ability": "Wisdom",
		"spell_mode": "known",
		"spells_known": [0, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 11, 11],
		"spell_slots": [[], [2], [3], [3], [4, 2], [4, 2], [4, 3], [4, 3], [4, 3, 2], [4, 3, 2], [4, 3, 3], [4, 3, 3], [4, 3, 3, 1], [4, 3, 3, 1], [4, 3, 3, 2], [4, 3, 3, 2], [4, 3, 3, 3, 1], [4, 3, 3, 3, 1], [4, 3, 3, 3, 2], [4, 3, 3, 3, 2]]
	},
	"Rogue": {
		"hit_die": 8,
		"primary_abilities": [
			"Dexterity"
		],
		"saving_throws": [
			"Dexterity",
			"Intelligence"
		],
		"armor": [
			"Light"
		],
		"weapons": [
			"Simple",
			"Hand Crossbow",
			"Longsword",
			"Rapier",
			"Shortsword"
		],
		"level_1_features": [
			"Expertise",
			"Sneak Attack",
			"Thieves' Cant"
		],
		"spellcasting": false,
		"level_2_features": ["Cunning Action"],
		"standard_array": {"Strength": 8, "Dexterity": 15, "Constitution": 14, "Intelligence": 13, "Wisdom": 12, "Charisma": 10},
		"skill_choices": {"count": 4, "options": ["Acrobatics", "Athletics", "Deception", "Insight", "Intimidation", "Investigation", "Perception", "Performance", "Persuasion", "Sleight of Hand", "Stealth"]},
		"starting_equipment": {"weapon_id": "rapier", "armor_id": "leather", "shield_id": ""},
		"attack_abilities": ["Strength", "Dexterity"]
	},
	"Sorcerer": {
		"hit_die": 6,
		"primary_abilities": [
			"Charisma"
		],
		"saving_throws": [
			"Constitution",
			"Charisma"
		],
		"armor": [
			"None"
		],
		"weapons": [
			"Dagger",
			"Dart",
			"Sling",
			"Quarterstaff",
			"Light Crossbow"
		],
		"level_1_features": [
			"Spellcasting",
			"Sorcerous Origin"
		],
		"spellcasting": true,
		"level_2_features": ["Font of Magic"],
		"standard_array": {"Strength": 8, "Dexterity": 13, "Constitution": 14, "Intelligence": 10, "Wisdom": 12, "Charisma": 15},
		"skill_choices": {"count": 2, "options": ["Arcana", "Deception", "Insight", "Intimidation", "Persuasion", "Religion"]},
		"starting_equipment": {"weapon_id": "fire_bolt", "armor_id": "", "shield_id": ""},
		"attack_abilities": ["Charisma"],
		"unarmored_ac_abilities": ["Dexterity"],
		"spellcasting_ability": "Charisma",
		"spell_mode": "known",
		"cantrip_options": {"attack": ["fire_bolt", "chill_touch"], "support": ["true_strike", "light"]},
		"cantrips_known": [4, 4, 4, 5, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6],
		"spells_known": [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 12, 13, 13, 14, 14, 15, 15, 15, 15],
		"spell_slots": [[2], [3], [4, 2], [4, 3], [4, 3, 2], [4, 3, 3], [4, 3, 3, 1], [4, 3, 3, 2], [4, 3, 3, 3, 1], [4, 3, 3, 3, 2], [4, 3, 3, 3, 2, 1], [4, 3, 3, 3, 2, 1], [4, 3, 3, 3, 2, 1, 1], [4, 3, 3, 3, 2, 1, 1], [4, 3, 3, 3, 2, 1, 1, 1], [4, 3, 3, 3, 2, 1, 1, 1], [4, 3, 3, 3, 2, 1, 1, 1, 1], [4, 3, 3, 3, 3, 1, 1, 1, 1], [4, 3, 3, 3, 3, 2, 1, 1, 1], [4, 3, 3, 3, 3, 2, 2, 1, 1]]
	},
	"Warlock": {
		"hit_die": 8,
		"primary_abilities": [
			"Charisma"
		],
		"saving_throws": [
			"Wisdom",
			"Charisma"
		],
		"armor": [
			"Light"
		],
		"weapons": [
			"Simple"
		],
		"level_1_features": [
			"Otherworldly Patron",
			"Pact Magic"
		],
		"spellcasting": true,
		"level_2_features": ["Eldritch Invocations"],
		"standard_array": {"Strength": 8, "Dexterity": 13, "Constitution": 14, "Intelligence": 12, "Wisdom": 10, "Charisma": 15},
		"skill_choices": {"count": 2, "options": ["Arcana", "Deception", "History", "Intimidation", "Investigation", "Nature", "Religion"]},
		"starting_equipment": {"weapon_id": "eldritch_blast", "armor_id": "leather", "shield_id": ""},
		"attack_abilities": ["Charisma"],
		"spellcasting_ability": "Charisma",
		"spell_mode": "known",
		"cantrip_options": {"attack": ["eldritch_blast", "chill_touch"], "support": ["true_strike", "minor_illusion"]},
		"cantrips_known": [2, 2, 2, 3, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4],
		"spells_known": [2, 3, 4, 5, 6, 7, 8, 9, 10, 10, 11, 11, 12, 12, 13, 13, 14, 14, 15, 15],
		"pact_slots": {"count": [1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3, 4, 4, 4, 4], "level": [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5]}
	},
	"Wizard": {
		"hit_die": 6,
		"primary_abilities": [
			"Intelligence"
		],
		"saving_throws": [
			"Intelligence",
			"Wisdom"
		],
		"armor": [
			"None"
		],
		"weapons": [
			"Dagger",
			"Dart",
			"Sling",
			"Quarterstaff",
			"Light Crossbow"
		],
		"level_1_features": [
			"Spellcasting",
			"Arcane Recovery"
		],
		"spellcasting": true,
		"level_2_features": ["Arcane Tradition"],
		"standard_array": {"Strength": 8, "Dexterity": 13, "Constitution": 14, "Intelligence": 15, "Wisdom": 12, "Charisma": 10},
		"skill_choices": {"count": 2, "options": ["Arcana", "History", "Insight", "Investigation", "Medicine", "Religion"]},
		"starting_equipment": {"weapon_id": "fire_bolt", "armor_id": "", "shield_id": ""},
		"attack_abilities": ["Intelligence"],
		"unarmored_ac_abilities": ["Dexterity"],
		"spellcasting_ability": "Intelligence",
		"spell_mode": "prepared",
		"cantrip_options": {"attack": ["fire_bolt", "ray_of_frost"], "support": ["mage_hand", "light"]},
		"cantrips_known": [3, 3, 3, 4, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5],
		"prepared_level_factor": 1,
		"spell_slots": [[2], [3], [4, 2], [4, 3], [4, 3, 2], [4, 3, 3], [4, 3, 3, 1], [4, 3, 3, 2], [4, 3, 3, 3, 1], [4, 3, 3, 3, 2], [4, 3, 3, 3, 2, 1], [4, 3, 3, 3, 2, 1], [4, 3, 3, 3, 2, 1, 1], [4, 3, 3, 3, 2, 1, 1], [4, 3, 3, 3, 2, 1, 1, 1], [4, 3, 3, 3, 2, 1, 1, 1], [4, 3, 3, 3, 2, 1, 1, 1, 1], [4, 3, 3, 3, 3, 1, 1, 1, 1], [4, 3, 3, 3, 3, 2, 1, 1, 1], [4, 3, 3, 3, 3, 2, 2, 1, 1]],
		"spellbook": {"level_1": 6, "per_level": 2}
	}
}

const ITEM_DATABASE: Dictionary = {
	"greataxe": {"id": "greataxe", "name": "Greataxe", "type": "weapon", "damage_die": 12, "range_tiles": 1},
	"rapier": {"id": "rapier", "name": "Rapier", "type": "weapon", "damage_die": 8, "range_tiles": 1, "finesse": true},
	"mace": {"id": "mace", "name": "Mace", "type": "weapon", "damage_die": 6, "range_tiles": 1},
	"scimitar": {"id": "scimitar", "name": "Scimitar", "type": "weapon", "damage_die": 6, "range_tiles": 1, "finesse": true},
	"longsword": {"id": "longsword", "name": "Longsword", "type": "weapon", "damage_die": 8, "range_tiles": 1},
	"shortsword": {"id": "shortsword", "name": "Shortsword", "type": "weapon", "damage_die": 6, "range_tiles": 1, "finesse": true},
	"longbow": {"id": "longbow", "name": "Longbow", "type": "weapon", "damage_die": 8, "range_tiles": 4},
	"leather": {"id": "leather", "name": "Leather", "type": "armor", "ac_base": 11, "dex_cap": -1, "ac_bonus": 0},
	"scale_mail": {"id": "scale_mail", "name": "Scale Mail", "type": "armor", "ac_base": 14, "dex_cap": 2, "ac_bonus": 0},
	"chain_mail": {"id": "chain_mail", "name": "Chain Mail", "type": "armor", "ac_base": 16, "dex_cap": 0, "ac_bonus": 0},
	"shield": {"id": "shield", "name": "Shield", "type": "shield", "ac_base": 0, "dex_cap": 0, "ac_bonus": 2},
	"fire_bolt": {"id": "fire_bolt", "name": "Fire Bolt", "type": "cantrip", "damage_die": 10, "range_tiles": 4, "damage_type": "Fire"},
	"eldritch_blast": {"id": "eldritch_blast", "name": "Eldritch Blast", "type": "cantrip", "damage_die": 10, "range_tiles": 4, "damage_type": "Force"},
	"ray_of_frost": {"id": "ray_of_frost", "name": "Ray of Frost", "type": "cantrip", "damage_die": 8, "range_tiles": 4, "damage_type": "Cold", "speed_penalty_tiles": 2},
	"chill_touch": {"id": "chill_touch", "name": "Chill Touch", "type": "cantrip", "damage_die": 8, "range_tiles": 4, "damage_type": "Necrotic"},
	"produce_flame": {"id": "produce_flame", "name": "Produce Flame", "type": "cantrip", "damage_die": 8, "range_tiles": 4, "damage_type": "Fire"},
	"poison_spray": {"id": "poison_spray", "name": "Poison Spray", "type": "cantrip", "damage_die": 12, "range_tiles": 2, "damage_type": "Poison", "save_ability": "Constitution"},
	"sacred_flame": {"id": "sacred_flame", "name": "Sacred Flame", "type": "cantrip", "damage_die": 8, "range_tiles": 4, "damage_type": "Radiant", "save_ability": "Dexterity"},
	"vicious_mockery": {"id": "vicious_mockery", "name": "Vicious Mockery", "type": "cantrip", "damage_die": 4, "range_tiles": 4, "damage_type": "Psychic", "save_ability": "Wisdom"},
	"true_strike": {"id": "true_strike", "name": "True Strike", "type": "cantrip", "damage_die": 0, "range_tiles": 0},
	"guidance": {"id": "guidance", "name": "Guidance", "type": "cantrip", "damage_die": 0, "range_tiles": 0},
	"resistance": {"id": "resistance", "name": "Resistance", "type": "cantrip", "damage_die": 0, "range_tiles": 0},
	"spare_the_dying": {"id": "spare_the_dying", "name": "Spare the Dying", "type": "cantrip", "damage_die": 0, "range_tiles": 0},
	"minor_illusion": {"id": "minor_illusion", "name": "Minor Illusion", "type": "cantrip", "damage_die": 0, "range_tiles": 0},
	"light": {"id": "light", "name": "Light", "type": "cantrip", "damage_die": 0, "range_tiles": 0},
	"mage_hand": {"id": "mage_hand", "name": "Mage Hand", "type": "cantrip", "damage_die": 0, "range_tiles": 0}
}
