extends RefCounted

# Barang inventory (T-101). Senjata ada di weapon_database.gd.
# Inventory menyimpan [{"id": String, "qty": int}].
const ITEM_DATABASE: Dictionary = {
	"potion_of_healing": {"name": "Potion of Healing", "type": "consumable", "heal_dice_count": 2, "heal_die": 4, "heal_bonus": 2}
}
