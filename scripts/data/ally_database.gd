extends RefCounted

# Data NPC pembantu (T-091). Format mengikuti enemy_database.gd.
# "attack_range" dan "movement" dalam satuan tile.
# Posisi awal (grid_position) bukan bagian database.
const ALLY_DATABASE: Dictionary = {
	"warden_maren": {
		"name": "Warden Maren",
		"max_hp": 16,
		"hp": 16,
		"ac": 16,
		"attack_range": 1,
		"movement": 3,
		"attack_bonus": 4,
		"damage": "1d8+2",
		"dex_mod": 1
	},
	"keep_soldier": {
		"name": "Keep Soldier",
		"max_hp": 11,
		"hp": 11,
		"ac": 16,
		"attack_range": 1,
		"movement": 3,
		"attack_bonus": 3,
		"damage": "1d6+1",
		"dex_mod": 1
	}
}
