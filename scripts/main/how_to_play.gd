extends VBoxContainer

# ==================================================
# MYTHWEAVER - HOW TO PLAY (T-130)
# Dipasang di overlay main menu. Tombol BACK milik main menu.
# ==================================================

const GOLD := Color(0.79, 0.66, 0.40)
const PARCHMENT := Color(0.91, 0.88, 0.80)

const SECTIONS: Array = [
	["Your Turn", "Units act one at a time in initiative order. On your turn you can move, take 1 action and 1 bonus action. Press END TURN when you are done."],
	["Move", "Press MOVE, tap a tile, then CONFIRM. One tile is 5 feet. Walking away from an enemy next to you can give it a free opportunity attack."],
	["Action", "Attack, cast a spell, DASH (move farther) or DISENGAGE (leave enemies without opportunity attacks)."],
	["Bonus Action", "A quick extra move for drinking a potion, eating a healing berry, and for some skills and spells, such as Second Wind, Rage or Healing Word."],
	["d20 vs AC", "To attack, roll a d20 and add your attack bonus. If the total reaches the target's Armor Class (AC), you hit and roll damage. A natural 20 is a critical hit; a natural 1 always misses."],
	["Saving Throw", "Some spells make the target roll instead: d20 + ability bonus against the spell's DC. Reaching the DC is a success, which avoids the effect or halves the damage."],
	["Skill Info", "In the ACTION and BONUS ACTION menus, tap i to read what a skill or spell does."]]


func _ready() -> void:
	size_flags_vertical = Control.SIZE_EXPAND_FILL

	var scroll := ScrollContainer.new()
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	scroll.scroll_deadzone = 16
	add_child(scroll)

	var list := VBoxContainer.new()
	list.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	list.add_theme_constant_override("separation", 6)
	scroll.add_child(list)

	for section in SECTIONS:
		add_line(list, tr(section[0]), 28, GOLD)
		add_line(list, tr(section[1]), 22, PARCHMENT)


func add_line(list: Control, text: String, font_size: int, color: Color) -> void:
	var label := Label.new()
	label.text = text
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	list.add_child(label)
