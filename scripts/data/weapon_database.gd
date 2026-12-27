extends RefCounted

# Senjata SRD 5.1 (CC-BY-4.0, lihat docs/SRD_ATTRIBUTION.txt) - T-101.
# Jarak dalam FEET (tile = feet / 5). "damage" = dadu sesuai cara pakai di game:
# senjata versatile di sini selalu dipegang dua tangan.
# long_range_ft 0 = bukan senjata jarak jauh.
const WEAPON_DATABASE: Dictionary = {
	"greataxe": {"name": "Greataxe", "damage": "1d12", "range_ft": 5, "long_range_ft": 0, "two_handed": true, "finesse": false, "ranged": false},
	"greatsword": {"name": "Greatsword", "damage": "2d6", "range_ft": 5, "long_range_ft": 0, "two_handed": true, "finesse": false, "ranged": false},
	"battleaxe": {"name": "Battleaxe", "damage": "1d10", "range_ft": 5, "long_range_ft": 0, "two_handed": true, "finesse": false, "ranged": false},
	"longsword": {"name": "Longsword", "damage": "1d10", "range_ft": 5, "long_range_ft": 0, "two_handed": true, "finesse": false, "ranged": false},
	"warhammer": {"name": "Warhammer", "damage": "1d10", "range_ft": 5, "long_range_ft": 0, "two_handed": true, "finesse": false, "ranged": false},
	"greatclub": {"name": "Greatclub", "damage": "1d8", "range_ft": 5, "long_range_ft": 0, "two_handed": true, "finesse": false, "ranged": false},
	"quarterstaff": {"name": "Quarterstaff", "damage": "1d8", "range_ft": 5, "long_range_ft": 0, "two_handed": true, "finesse": false, "ranged": false},
	"rapier": {"name": "Rapier", "damage": "1d8", "range_ft": 5, "long_range_ft": 0, "two_handed": false, "finesse": true, "ranged": false},
	"scimitar": {"name": "Scimitar", "damage": "1d6", "range_ft": 5, "long_range_ft": 0, "two_handed": false, "finesse": true, "ranged": false},
	"longbow": {"name": "Longbow", "damage": "1d8", "range_ft": 150, "long_range_ft": 600, "two_handed": true, "finesse": false, "ranged": true},
	"shortbow": {"name": "Shortbow", "damage": "1d6", "range_ft": 80, "long_range_ft": 320, "two_handed": true, "finesse": false, "ranged": true},
	"light_crossbow": {"name": "Light Crossbow", "damage": "1d8", "range_ft": 80, "long_range_ft": 320, "two_handed": true, "finesse": false, "ranged": true}
}

# Damage maksimum tertinggi yang cocok dengan ability utama class.
const CLASS_WEAPONS: Dictionary = {
	"Barbarian": "greataxe",
	"Bard": "rapier",
	"Cleric": "greatclub",
	"Druid": "quarterstaff",
	"Fighter": "greatsword",
	"Monk": "quarterstaff",
	"Paladin": "greatsword",
	"Ranger": "longbow",
	"Rogue": "rapier",
	"Sorcerer": "light_crossbow",
	"Warlock": "light_crossbow",
	"Wizard": "light_crossbow"
}

# Penyesuaian ras. Makhluk Small tidak memakai senjata heavy.
const RACE_WEAPONS: Dictionary = {
	"Halfling": {"Barbarian": "battleaxe", "Fighter": "longsword", "Paladin": "longsword", "Ranger": "shortbow"},
	"Gnome": {"Barbarian": "battleaxe", "Fighter": "longsword", "Paladin": "longsword", "Ranger": "shortbow"},
	"Dwarf": {"Cleric": "warhammer"}
}


# Salinan data senjata (plus "id") untuk class dan race. {} = class tidak dikenal.
static func weapon_for(class_id: String, race_id: String) -> Dictionary:
	var id: String = RACE_WEAPONS.get(race_id, {}).get(class_id, CLASS_WEAPONS.get(class_id, ""))
	if id == "":
		return {}
	var weapon: Dictionary = WEAPON_DATABASE[id].duplicate()
	weapon["id"] = id
	return weapon
