extends RefCounted

# Barang inventory (T-101). Senjata ada di weapon_database.gd.
# Inventory menyimpan [{"id": String, "qty": int}].
const ITEM_DATABASE: Dictionary = {
	"potion_of_healing": {"name": "Potion of Healing", "type": "consumable", "heal_dice_count": 2, "heal_die": 4, "heal_bonus": 2},
	"healing_berries": {"name": "Healing Berries", "type": "consumable", "heal_flat": 1}
}

# Bekal awal yang dipilih di buat karakter (T-141): id -> jumlah.
const STARTING_SUPPLIES: Dictionary = {
	"potion_of_healing": 1,
	"healing_berries": 10
}
