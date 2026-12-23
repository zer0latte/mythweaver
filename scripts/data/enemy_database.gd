extends RefCounted

# Data musuh. BELUM disambungkan ke combat (menunggu T-005).
# Musuh ranged diadaptasi dari SRD 5.1 (CC-BY-4.0, lihat docs/SRD_ATTRIBUTION.txt).
# Kunci combat sama dengan daftar "enemies" di main.gd.
# "attack_range" dan "movement" dalam satuan tile.
# Posisi awal (grid_position) bukan bagian database.
const ENEMY_DATABASE: Dictionary = {
	# Angka sama dengan Goblin Scout yang sekarang di main.gd.
	"goblin_scout": {
		"name": "Goblin Scout",
		"max_hp": 12,
		"hp": 12,
		"attack": 4,
		"defense": 1,
		"ac": 13,
		"attack_range": 1,
		"movement": 3
	},
	# SRD 5.1 Skeleton: AC 13, HP 13, Shortbow +4 to hit (80/320 ft).
	# Adaptasi prototipe: defense = 1, attack_range = 4 (bukan 16 tile),
	# movement = 3 (SRD 30 ft = 6 tile).
	"skeleton_archer": {
		"name": "Skeleton Archer",
		"max_hp": 13,
		"hp": 13,
		"attack": 4,
		"defense": 1,
		"ac": 13,
		"attack_range": 4,
		"movement": 3
	}
}
