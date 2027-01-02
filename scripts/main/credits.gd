extends Control

# ==================================================
# MYTHWEAVER - CREDITS
#
# Teks atribusi disalin persis dari docs/SRD_ATTRIBUTION.txt.
# Ditanam di sini karena file .txt tidak ikut diekspor ke APK.
# Kalau teks di docs berubah, ubah juga di sini.
# ==================================================

const TEAM := """DEVELOPMENT TEAM
Director: Shir0latte
Project management, game design and programming: Shir0latte & Claude (Anthropic) AI team
Art and audio production: Shir0latte & ChatGPT (OpenAI) AI team
Beta tester: Stormrage"""

const ATTRIBUTIONS: Array = [
	"This work includes material taken from the System Reference Document 5.1 (\"SRD 5.1\") by Wizards of the Coast LLC and available at https://dnd.wizards.com/resources/systems-reference-document. The SRD 5.1 is licensed under the Creative Commons Attribution 4.0 International License available at https://creativecommons.org/licenses/by/4.0/legalcode.",
	"This work includes material from the System Reference Document 5.2.1 (“SRD 5.2.1”) by Wizards of the Coast LLC, available at https://www.dndbeyond.com/srd. The SRD 5.2.1 is licensed under the Creative Commons Attribution 4.0 International License, available at https://creativecommons.org/licenses/by/4.0/legalcode.",
]

# FONT (SIL OFL 1.1). Baris copyright disalin dari assets/fonts/*_OFL.txt.
const FONT_CREDITS := """FONTS
Cinzel: Copyright 2020 The Cinzel Project Authors (https://github.com/NDISCOVER/Cinzel)
Alegreya: Copyright 2011 The Alegreya Project Authors (https://github.com/huertatipografica/Alegreya)
Both fonts are licensed under the SIL Open Font License, Version 1.1, available at https://openfontlicense.org"""


func _ready() -> void:
	get_tree().quit_on_go_back = false
	build_interface()


func build_interface() -> void:
	var background_scene = preload(
		"res://addons/mythweaver_ui/mythweaver_background.tscn"
	)
	add_child(background_scene.instantiate())

	var margin := MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	for side in ["left", "right"]:
		margin.add_theme_constant_override("margin_" + side, 120)
	for side in ["top", "bottom"]:
		margin.add_theme_constant_override("margin_" + side, 30)
	add_child(margin)

	var layout := VBoxContainer.new()
	layout.add_theme_constant_override("separation", 16)
	margin.add_child(layout)

	var title := Label.new()
	title.text = "CREDITS"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 28)
	title.add_theme_color_override("font_color", Color(0.90, 0.78, 0.53))
	layout.add_child(title)

	var scroll := ScrollContainer.new()
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	scroll.scroll_deadzone = 16
	layout.add_child(scroll)

	var text := Label.new()
	text.text = TEAM + "\n\n" + "\n\n".join(ATTRIBUTIONS) + "\n\n" + FONT_CREDITS
	text.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	text.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	text.add_theme_font_size_override("font_size", 18)
	scroll.add_child(text)

	var back_button := Button.new()
	back_button.text = "BACK"
	back_button.custom_minimum_size = Vector2(200, 52)
	back_button.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	back_button.pressed.connect(_on_back_pressed)
	layout.add_child(back_button)


func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_GO_BACK_REQUEST:
		_on_back_pressed.call_deferred()


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/ui/main_menu.tscn")
