extends RefCounted

# Data musuh. Dipakai combat lewat create_enemy() di main.gd.
# Musuh ranged diadaptasi dari SRD 5.1 (CC-BY-4.0, lihat docs/SRD_ATTRIBUTION.txt).
# Kunci combat sama dengan daftar "enemies" di main.gd.
# "attack_range" dan "movement" dalam satuan tile.
# Posisi awal (grid_position) bukan bagian database.
# attack_bonus dan damage ("NdX+M") = angka SRD yang dipakai combat (T-025a). dex_mod untuk T-025b.
# Goblin/Skeleton: SRD 5.1. Goblin Boss: SRD 5.2.1. "attack" dan "defense" angka lama, tidak dipakai.
const ENEMY_DATABASE: Dictionary = {
	# SRD 5.1 Goblin: HP 7, AC 15, Scimitar +4 to hit, 1d6+2.
	"goblin_scout": {
		"name": "Goblin Scout",
		"max_hp": 7,
		"hp": 7,
		"attack": 4,
		"defense": 1,
		"ac": 15,
		"attack_range": 1,
		"movement": 3,
		"attack_bonus": 4,
		"damage": "1d6+2",
		"dex_mod": 2
	},
	# SRD 5.1 Skeleton: AC 13, HP 13, Shortbow +4 to hit (80/320 ft).
	# Adaptasi prototipe: defense = 1, attack_range = 16 (80 ft; long range 320 ft tidak dipakai),
	# movement = 3 (SRD 30 ft = 6 tile).
	"skeleton_archer": {
		"name": "Skeleton Archer",
		"max_hp": 13,
		"hp": 13,
		"attack": 4,
		"defense": 1,
		"ac": 13,
		"attack_range": 16,
		"movement": 3,
		"attack_bonus": 4,
		"damage": "1d6+2",
		"dex_mod": 2
	},
	# Adaptasi game, sumber: SRD 5.1 Goblin.
	"goblin_archer": {
		"name": "Goblin Archer",
		"max_hp": 7,
		"hp": 7,
		"attack": 4,
		"defense": 1,
		"ac": 15,
		"attack_range": 16,
		"movement": 3,
		"attack_bonus": 4,
		"damage": "1d6+2",
		"dex_mod": 2
	},
	# Adaptasi game, sumber: SRD 5.1 Skeleton.
	"skeleton_warrior": {
		"name": "Skeleton Warrior",
		"max_hp": 13,
		"hp": 13,
		"attack": 4,
		"defense": 1,
		"ac": 13,
		"attack_range": 1,
		"movement": 3,
		"attack_bonus": 4,
		"damage": "1d6+2",
		"dex_mod": 2
	},
	# Adaptasi game, sumber: SRD 5.2.1 Goblin Boss (HP, AC).
	"goblin_boss": {
		"name": "Goblin Boss",
		"max_hp": 21,
		"hp": 21,
		"attack": 6,
		"defense": 2,
		"ac": 17,
		"attack_range": 1,
		"movement": 3,
		"attack_bonus": 4,
		"damage": "1d6+2",
		"dex_mod": 2
	}
}
