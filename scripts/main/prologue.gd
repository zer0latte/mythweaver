extends Control

# ==================================================
# MYTHWEAVER - LAYAR NARASI + SKILL CHECK (T-073, T-106)
# Scene dan naskah dari adventure_database.gd.
# Scene aktif = GameManager.adventure_scene_id.
# Selesai: id = next; combat -> main.tscn, selain itu tetap di layar ini.
# Chat bubble: tap = tampilkan penuh, tap lagi = lanjut.
# Ikon AUTO, SPEED, SKIP menempel di tepi bawah bubble (T-121).
# ==================================================

const AdventureData = preload("res://scripts/data/adventure_database.gd")
const CharacterSelect = preload("res://scripts/main/character_select.gd")

const ADVENTURE: String = "ashford_lantern"
const MAIN_SCENE: String = "res://scenes/main/main.tscn"
const MENU_SCENE: String = "res://scenes/ui/main_menu.tscn"
const CHARACTER_SCENE: String = "res://scenes/ui/character_select.tscn"
const ART: String = "res://assets/art/environments/ashford_keep/illustration_ashford_%s.png"
# Gambar pengganti "art" di data: untuk satu scene, atau mulai dari satu baris.
const SCENE_ART: Dictionary = {}
# Pop up benda (T-139): id baris -> berkas item. Tanpa berkas tampil "?".
const ITEM_ART: String = "res://assets/art/items/item_%s.webp"
const LINE_ITEM: Dictionary = {"ITEM_01": "potion_of_healing", "OFF_02": "flamestone_pendant",
	"BOSS_01": "flamestone", "LIGHT_02": "flamestone", "PEND_02": "flamestone_pendant"}
const DIM_ITEM_LINES: Array = ["PEND_02"] # liontin padam
const LIGHTS_ON_LINE: String = "LIGHT_03"
var item_popup: PanelContainer
# Nama dan keterangan benda (tombol "i").
const ITEM_TEXT: Dictionary = {
	"potion_of_healing": ["Potion of Healing", "A red draught that closes wounds. Drink it to regain 2d4+2 HP."],
	"flamestone": ["Flamestone", "The burning heart of Ashford's lantern. Warm to the touch, and never quite still."],
	"flamestone_pendant": ["Flamestone Pendant", "The Warden's key to the sealed chamber. It answers the First Warden's sword."]}
var lights: ColorRect
const LINE_ART: Dictionary = {"GATE_02": "02b_handing_quest", "BOSS_00": "10_met_goblin_boss",
	"AFT_04": "03b_retreating", "SIEGE_01": "10_battle_on_keep_hall",
	"LIGHT_02B": "05_lantern_lit", "LIGHT_03": "06b_tower_lights"}

# Token speaker: "center" dan "radius" = area wajah (UV 0..1).
const SPEAKER_TOKENS: Dictionary = {
	"Maren": {"path": "res://assets/art/characters/npcs/portrait_npc_warden_maren_01.png",
		"center": Vector2(0.46, 0.21), "radius": Vector2(0.25, 0.167)},
	"Bram": {"path": "res://assets/art/characters/npcs/token_human_keep_soldier_01.png",
		"center": Vector2(0.5, 0.35), "radius": Vector2(0.31, 0.31)},
	"Goblin Scout": {"path": "res://assets/art/enemies/token_goblin_scout_01.png",
		"center": Vector2(0.53, 0.42), "radius": Vector2(0.39, 0.39)},
	"Goblin Boss": {"path": "res://assets/art/enemies/token_goblin_boss_01.png",
		"center": Vector2(0.5, 0.39), "radius": Vector2(0.36, 0.36)}}
const PLAYER_CROP: float = 0.28
const TOKEN_SIZE: float = 128.0

const GOLD := Color("c9a867")
const PARCHMENT := Color("e8e0cc")
const PANEL := Color(Color("1f2725"), 0.88)
const DiceD20 = preload("res://scripts/main/dice_d20.gd")
const SUCCESS_COLOR := Color("8fe38a")
const FAILURE_COLOR := Color("ff8a7a")

const BUBBLE_W: float = 1040.0
const BUBBLE_TOP: float = -268.0 # diukur dari tepi bawah layar
const BUBBLE_BOTTOM: float = -52.0
const ICON_SIZE: float = 64.0 # target sentuh di HP
const REST_NOTICE_SECONDS: float = 3.0
# Gambar yang bagian atasnya penting: dipotong dari bawah saja.
const TOP_ART: Array = ["03a_keep_road"]
const TITLE_FONT: FontFile = preload("res://assets/fonts/Cinzel-Bold.ttf")
const STORY_FONT: FontFile = preload("res://assets/fonts/Alegreya-Bold.ttf")
const CHARS_PER_SECOND: float = 45.0
const AUTO_DELAY: float = 1.5 # ditambah 1 detik per 30 karakter

var scene_id: String = ""
var lines: Array = []
var line_index: int = 0
var check_result: Dictionary = {}
var choice_made: bool = false
var leaving: bool = false # sedang pindah ke scene Godot lain

var auto_on: bool = false
var speed: int = 1
var typed: float = 0.0
var auto_wait: float = 0.0

var illustration: TextureRect
var bubble: PanelContainer
var deco: Control # hiasan, papan nama, dan ikon di tepi bubble
var name_plate: PanelContainer
var npc_token: Control
# ---------- ANIMASI (T-128): semuanya <= 0,3 detik dan tidak menahan input ----------
const EPILOGUE_SCENE: String = "res://scenes/ui/epilogue.tscn"
# Baris yang menggetarkan ilustrasi: id baris -> kekuatan (piksel). Tambah baris di sini.
const LINE_SHAKE: Dictionary = {"QUAKE_01": 14.0}
const SHAKE_TIME: float = 0.6
var shake_tween: Tween
const ART_FADE: float = 0.25
const POP_FADE: float = 0.18
const PRESS_SCALE: float = 0.94
var art_fader: TextureRect # gambar lama, memudar di atas gambar baru
var shown_art: String = ""
var shown_speaker: String = "" # "adegan/pembicara" yang bubble-nya sedang tampil
var instant: bool = false # true selama SKIP

var player_token: Control
var speaker_label: Label
var story_text: Label
var info_label: Label
var check_button: Button
var choice_box: VBoxContainer
var auto_button: Button
var speed_button: Button
var skip_button: Button
var leave_overlay: Control
var dice: DiceD20


func _ready() -> void:
	get_tree().quit_on_go_back = false
	build_interface()
	# Panel gelap supaya hasil dadu terbaca di atas gambar terang.
	var box := StyleBoxFlat.new()
	box.bg_color = Color(0.05, 0.06, 0.05, 0.92)
	box.border_color = GOLD
	box.set_border_width_all(2)
	box.set_corner_radius_all(8)
	box.set_content_margin_all(12)
	info_label.add_theme_stylebox_override("normal", box)
	info_label.add_theme_font_size_override("font_size", 30)
	info_label.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	info_label.autowrap_mode = TextServer.AUTOWRAP_OFF
	dice = DiceD20.new()
	add_child(dice)
	dice.dice_finished.connect(refresh_info)
	# start_new_adventure() mengosongkan id: berarti mulai dari scene pertama.
	if GameManager.adventure_scene_id == "":
		GameManager.adventure_scene_id = AdventureData.START_SCENE[ADVENTURE]
	open_scene(GameManager.adventure_scene_id)


# ---------- SCENE ----------

func scene_data() -> Dictionary:
	return AdventureData.SCENES[ADVENTURE].get(scene_id, {})


func open_scene(id: String) -> void:
	scene_id = id
	line_index = 0
	check_result = {}
	choice_made = false
	var data := scene_data()
	if GameManager.scene_check.get("scene", "") != id:
		GameManager.scene_check = {}

	if data.is_empty():
		push_error("Scene adventure tidak dikenal: " + id)
		return_to_menu()
		return
	# Auto-save combat terjadi di sini, sebelum pindah ke main.tscn (T-077b).
	if data["type"] == "combat":
		GameManager.save_game()
		leaving = true
		fade_to_combat.call_deferred()
		get_tree().change_scene_to_file.call_deferred(MAIN_SCENE)
		return

	lines = data["lines"]
	info_label.text = ""
	info_label.add_theme_color_override("font_color", PARCHMENT)

	if data["type"] == "rest":
		if data.has("level_up_to"):
			GameManager.level_up_to(data["level_up_to"])
		if data.get("long_rest", false):
			GameManager.long_rest()
		var player: Dictionary = GameManager.get_player_data()
		info_label.text = "%s    %s %d    HP %d/%d" % [tr("Long rest complete."),
			tr("Level"), player["level"], player["hp"], player["max_hp"]]
		# Notif hanya sebentar, tidak menempel sepanjang scene.
		get_tree().create_timer(REST_NOTICE_SECONDS).timeout.connect(clear_notice.bind(id))

	restore_check()
	# Sesudah level up dan long rest, supaya hasilnya ikut tersimpan.
	GameManager.save_game()
	show_line()


func line_text(line_id: String) -> String:
	# ID naskah = kunci terjemahan; tanpa terjemahan pakai teks Inggris.
	var text: String = tr(line_id)
	return AdventureData.LINES[line_id]["text"] if text == line_id else text


func current_art() -> String:
	var art: String = SCENE_ART.get(scene_id, scene_data().get("art", ""))
	for i in mini(line_index + 1, lines.size()):
		art = LINE_ART.get(lines[i], art)
	return ART % art


func clear_notice(id: String) -> void:
	if scene_id == id:
		info_label.text = ""
		refresh_info()


# Gambar di TOP_ART dipangkas sesuai rasio layar, bagian atas dipertahankan.
func load_art(path: String) -> Texture2D:
	if not ResourceLoader.exists(path):
		return null
	var texture: Texture2D = load(path)
	for art_name in TOP_ART:
		if path == ART % art_name:
			var screen := get_viewport_rect().size
			var height: float = texture.get_width() * screen.y / screen.x
			if height < texture.get_height():
				var cropped := AtlasTexture.new()
				cropped.atlas = texture
				cropped.region = Rect2(0, 0, texture.get_width(), height)
				return cropped
	return texture


# Benda yang sedang dibicarakan muncul di atas bubble.
func show_item(line_id: String) -> void:
	if item_popup != null:
		item_popup.queue_free()
		item_popup = null
	if not LINE_ITEM.has(line_id):
		return
	item_popup = PanelContainer.new()
	item_popup.name = "ItemPopup"
	item_popup.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var style := make_box(Color(0.02, 0.03, 0.025, 0.96), GOLD)
	style.set_border_width_all(3)
	style.set_corner_radius_all(14)
	style.set_content_margin_all(10)
	item_popup.add_theme_stylebox_override("panel", style)
	add_child(item_popup)
	# Pojok kanan atas, supaya wajah di tengah ilustrasi tidak tertutup.
	item_popup.set_anchors_and_offsets_preset(Control.PRESET_TOP_RIGHT)
	item_popup.offset_left = -300.0
	item_popup.offset_right = -40.0
	item_popup.offset_top = 60.0
	item_popup.offset_bottom = 320.0
	var column := VBoxContainer.new()
	column.mouse_filter = Control.MOUSE_FILTER_IGNORE
	item_popup.add_child(column)
	var path: String = ITEM_ART % LINE_ITEM[line_id]
	if ResourceLoader.exists(path):
		var picture := TextureRect.new()
		picture.texture = load(path)
		picture.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		picture.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		picture.mouse_filter = Control.MOUSE_FILTER_IGNORE
		if line_id in DIM_ITEM_LINES:
			picture.modulate = Color(0.35, 0.35, 0.4)
		picture.size_flags_vertical = Control.SIZE_EXPAND_FILL
		column.add_child(picture)
	else:
		var mark := make_label("?", 120, GOLD)
		mark.size_flags_vertical = Control.SIZE_EXPAND_FILL
		column.add_child(mark)
	add_item_caption(column, LINE_ITEM[line_id], column.get_child(0))
	fade_in(item_popup)


# Baris nama + tombol "i"; "i" menukar gambar dengan keterangan.
func add_item_caption(column: VBoxContainer, item: String, picture: Control) -> void:
	var text: Array = ITEM_TEXT.get(item, ["?", "?"])
	var about := make_label(tr(text[1]), 20, PARCHMENT)
	about.size_flags_vertical = Control.SIZE_EXPAND_FILL
	about.custom_minimum_size.x = 230
	about.visible = false
	column.add_child(about)
	var row := HBoxContainer.new()
	row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	column.add_child(row)
	var title := make_label(tr(text[0]), 18, GOLD)
	title.name = "ItemName"
	title.add_theme_font_override("font", TITLE_FONT)
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(title)
	var info := make_button("i", func():
		set_auto(false)
		about.visible = not about.visible
		picture.visible = not about.visible, 48)
	info.name = "ItemInfo"
	info.custom_minimum_size = Vector2(48, 48)
	row.add_child(info)


# Gelap -> kilau hangat -> terang: lentera menara menyala.
func lights_on(line_id: String) -> void:
	if lights != null:
		lights.queue_free()
		lights = null
	if line_id != LIGHTS_ON_LINE or instant:
		return
	lights = ColorRect.new()
	lights.name = "LightsOn"
	lights.mouse_filter = Control.MOUSE_FILTER_IGNORE
	lights.color = Color(0.0, 0.0, 0.03, 0.9)
	add_child(lights)
	move_child(lights, maxi(illustration.get_index(), art_fader.get_index()) + 1)
	lights.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var tween := lights.create_tween()
	tween.tween_interval(0.35)
	tween.tween_property(lights, "color", Color(1.0, 0.78, 0.35, 0.55), 0.45)
	tween.tween_property(lights, "color", Color(1.0, 0.85, 0.5, 0.0), 0.9)


func show_line() -> void:
	show_art(current_art())
	stop_shake()
	var line_id: String = "" if at_choice() else lines[line_index]
	show_item(line_id)
	lights_on(line_id)
	var deco_was_hidden: bool = not deco.visible or shown_speaker == ""

	for child in choice_box.get_children():
		choice_box.remove_child(child)
		child.queue_free()
	bubble.visible = not at_choice()
	deco.visible = bubble.visible
	choice_box.visible = at_choice()
	if at_choice():
		shown_speaker = ""
		show_choices()
		fade_in(choice_box)
	else:
		show_bubble()
		if LINE_SHAKE.has(lines[line_index]) and not instant:
			shake(LINE_SHAKE[lines[line_index]])
		# Hanya saat adegan atau pembicara berganti, supaya tidak berkedip tiap baris.
		var key: String = "%s/%s" % [scene_id, AdventureData.LINES[lines[line_index]]["speaker"]]
		if key != shown_speaker or instant:
			shown_speaker = key
			fade_in(bubble)
			fade_in(name_plate)
		if deco_was_hidden or instant:
			fade_in(deco)
	update_check_button()
	refresh_info()


# Getar ilustrasi yang mereda. Tidak menahan input; bubble tidak ikut bergetar.
func shake(strength: float) -> void:
	stop_shake()
	shake_tween = create_tween()
	shake_tween.tween_method(shake_step.bind(strength), 0.0, 1.0, SHAKE_TIME)
	shake_tween.tween_callback(stop_shake)


func shake_step(t: float, strength: float) -> void:
	var offset := Vector2(sin(t * TAU * 8.0), 0.6 * sin(t * TAU * 11.0)) * strength * (1.0 - t)
	for art in [illustration, art_fader]:
		# Sedikit diperbesar supaya tepi gambar tidak terlihat.
		art.pivot_offset = art.size / 2.0
		art.scale = Vector2.ONE * (1.0 + strength / 200.0)
		art.position = offset


func stop_shake() -> void:
	if shake_tween != null:
		shake_tween.kill()
		shake_tween = null
	for art in [illustration, art_fader]:
		art.scale = Vector2.ONE
		art.position = Vector2.ZERO


# Crossfade saat ilustrasi berganti; gambar pertama muncul dari latar.
func show_art(path: String) -> void:
	if path == shown_art and not instant:
		return
	var old: Texture2D = illustration.texture
	illustration.texture = load_art(path)
	shown_art = path
	stop_fade(illustration)
	stop_fade(art_fader)
	art_fader.texture = old
	art_fader.visible = old != null and not instant
	if instant:
		return
	if old == null:
		fade_in(illustration, ART_FADE)
		return
	var tween := art_fader.create_tween()
	art_fader.set_meta("tween", tween)
	tween.tween_property(art_fader, "modulate:a", 0.0, ART_FADE)
	tween.tween_callback(art_fader.hide)


func stop_fade(node: CanvasItem) -> void:
	var tween: Tween = node.get_meta("tween") if node.has_meta("tween") else null
	if tween != null:
		tween.kill()
	node.modulate.a = 1.0


# Hanya tampilan: node tetap menerima tap sejak awal animasi.
func fade_in(node: CanvasItem, duration: float = POP_FADE) -> void:
	stop_fade(node)
	if instant:
		return
	node.modulate.a = 0.0
	var tween := node.create_tween()
	node.set_meta("tween", tween)
	tween.tween_property(node, "modulate:a", 1.0, duration)


# Tombol mengecil saat ditekan lalu kembali.
func press_effect(button: Button, target: float) -> void:
	var old: Tween = button.get_meta("press") if button.has_meta("press") else null
	if old != null:
		old.kill()
	button.pivot_offset = button.size / 2.0
	var tween := button.create_tween()
	button.set_meta("press", tween)
	tween.tween_property(button, "scale", Vector2(target, target), 0.08)


# Fade ke combat (T-133) tanpa mengubah main.gd. Scene combat tetap dimuat seketika
# (SKIP tidak tertahan); tirai di root menampilkan cuplikan layar narasi yang meredup
# ke hitam, lalu membuka combat. Total 0,3 detik.
func fade_to_combat() -> void:
	var layer := CanvasLayer.new()
	layer.name = "CombatFade"
	layer.layer = 100
	var still := TextureRect.new()
	if DisplayServer.get_name() != "headless": # headless tidak punya gambar layar
		still.texture = ImageTexture.create_from_image(get_viewport().get_texture().get_image())
	still.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	still.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	still.mouse_filter = Control.MOUSE_FILTER_IGNORE
	layer.add_child(still)
	var black := ColorRect.new()
	black.color = Color.BLACK
	black.modulate.a = 0.0
	black.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	layer.add_child(black) # menahan tap hanya selama combat belum terlihat
	get_tree().root.add_child(layer)
	var tween := layer.create_tween()
	tween.tween_property(black, "modulate:a", 1.0, 0.15)
	tween.tween_callback(still.hide)
	tween.tween_callback(black.set.bind("mouse_filter", Control.MOUSE_FILTER_IGNORE))
	tween.tween_property(black, "modulate:a", 0.0, 0.15)
	tween.tween_callback(layer.queue_free)


# Hasil baru terlihat sesudah dadu selesai.
func refresh_info() -> void:
	info_label.visible = info_label.text != "" and not dice.active


func show_bubble() -> void:
	var line_id: String = lines[line_index]
	var speaker: String = AdventureData.LINES[line_id]["speaker"]
	var is_player := speaker == "Player"

	name_plate.visible = speaker != ""
	speaker_label.text = player_name() if is_player else tr(speaker)
	place_name_plate(is_player)
	story_text.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER if speaker == "" \
		else HORIZONTAL_ALIGNMENT_LEFT
	set_token(player_token, player_art() if is_player else {})
	set_token(npc_token, SPEAKER_TOKENS.get(speaker, {}))

	story_text.text = line_text(line_id)
	story_text.visible_characters = 0
	typed = 0.0
	auto_wait = 0.0


func player_name() -> String:
	var character_name: String = str(GameManager.character.get("name", "")).strip_edges()
	return tr("Player") if character_name == "" else character_name


# Potongan potret pilihan pemain; {} bila tanpa potret.
func player_art() -> Dictionary:
	var portrait_id: String = str(GameManager.get_player_data().get("portrait_id", ""))
	for portrait in CharacterSelect.PORTRAITS:
		if portrait["id"] == portrait_id and ResourceLoader.exists(portrait["path"]):
			var pixels: Vector2 = (load(portrait["path"]) as Texture2D).get_size()
			return {"path": portrait["path"], "center": portrait["face_center"],
				"radius": Vector2(PLAYER_CROP, PLAYER_CROP * pixels.x / pixels.y)}
	return {}


# ---------- KETIK DAN AUTO ----------

func is_typing() -> bool:
	return bubble.visible and story_text.visible_characters >= 0


func reveal_text() -> void:
	story_text.visible_characters = -1


func _process(delta: float) -> void:
	if leaving or leave_overlay != null or dice.active or not bubble.visible:
		return
	if is_typing():
		typed += delta * CHARS_PER_SECOND * speed
		if typed < story_text.text.length():
			story_text.visible_characters = int(typed)
		else:
			reveal_text()
	elif auto_on:
		if waiting_for_check():
			set_auto(false)
			return
		auto_wait += delta
		if auto_wait >= (AUTO_DELAY + story_text.text.length() / 30.0) / speed:
			auto_wait = 0.0
			_on_continue_pressed()


func set_auto(on: bool) -> void:
	auto_on = on
	auto_wait = 0.0
	auto_button.set_meta("on", on)
	auto_button.queue_redraw()


func _on_auto_pressed() -> void:
	set_auto(not auto_on and not at_choice() and not waiting_for_check())


func _on_speed_pressed() -> void:
	speed = 2 if speed == 1 else 1
	speed_button.set_meta("on", speed == 2)
	speed_button.queue_redraw()


# Lompat sampai pilihan, skill check, atau combat.
func _on_skip_pressed() -> void:
	set_auto(false)
	instant = true # SKIP langsung sampai tujuan, tanpa animasi
	while not leaving and not at_choice() and not waiting_for_check():
		if line_index < lines.size() - 1:
			line_index = lines.size() - 1
			show_line()
			reveal_text()
		else:
			finish_scene()
	instant = false


# Tap di luar tombol.
func _on_tap(event: InputEvent) -> void:
	if not (event is InputEventMouseButton and event.pressed
			and event.button_index == MOUSE_BUTTON_LEFT):
		return
	if leaving or at_choice():
		return
	if is_typing():
		reveal_text()
	elif not waiting_for_check():
		_on_continue_pressed()


# ---------- PILIHAN DAN SKILL CHECK ----------

func at_choice() -> bool:
	return scene_data().get("type", "") == "choice" and not choice_made


func show_choices() -> void:
	set_auto(false)
	var choices: Array = scene_data()["choices"]
	for i in choices.size():
		var button := make_button(line_text(choices[i]["line"]), choose.bind(i), BUBBLE_W)
		button.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		choice_box.add_child(button)


# Pilihan tanpa "skill" langsung ke scene berikutnya.
func choose(index: int) -> void:
	if leaving or not at_choice():
		return
	var choice: Dictionary = scene_data()["choices"][index]
	choice_made = true
	if not choice.has("skill"):
		finish_scene()
		return
	var branch: Dictionary = roll(choice)
	for item in branch["items"]:
		GameManager.add_item(item["id"], item["qty"])
	keep_check(index)
	lines = branch["lines"]
	line_index = 0
	show_line()


# Melempar d20, menampilkan hasil, mengembalikan cabang success / failure.
func roll(data: Dictionary) -> Dictionary:
	check_result = GameManager.skill_check(data["skill"], data["dc"])
	show_result()
	dice.play_d20(check_result["chosen"])
	return data["success"] if check_result["success"] else data["failure"]


func show_result() -> void:
	info_label.text = "d20: %d  %+d  =  %d  vs DC %d    %s" % [check_result["chosen"],
		check_result["bonus"], check_result["total"], check_result["dc"],
		tr("SUCCESS") if check_result["success"] else tr("FAILURE")]
	info_label.add_theme_color_override("font_color",
		SUCCESS_COLOR if check_result["success"] else FAILURE_COLOR)


# Disimpan saat dadu dilempar, sebelum animasinya selesai: menutup game di
# tengah animasi pun tidak memberi lemparan baru.
func keep_check(choice_index: int) -> void:
	GameManager.scene_check = {"scene": scene_id, "choice": choice_index,
		"result": check_result.duplicate(true)}
	GameManager.save_game()


# Continue sesudah lemparan: langsung ke cabang hasilnya. Item dan player_first
# sudah ada di save, jadi tidak diberikan lagi.
func restore_check() -> void:
	var kept: Dictionary = GameManager.scene_check
	if kept.is_empty():
		return
	var source: Dictionary = scene_data()
	if source["type"] == "choice":
		source = source["choices"][kept["choice"]]
		choice_made = true
	check_result = kept["result"].duplicate(true)
	lines = source["success" if check_result["success"] else "failure"]["lines"]
	show_result()


func waiting_for_check() -> bool:
	return scene_data()["type"] == "skill_check" and check_result.is_empty() \
		and line_index == lines.size() - 1


func update_check_button() -> void:
	check_button.visible = waiting_for_check()
	if check_button.visible:
		var data := scene_data()
		check_button.text = "%s CHECK (DC %d)" % [tr(data["skill"]).to_upper(), data["dc"]]


func roll_check() -> void:
	var branch: Dictionary = roll(scene_data())
	GameManager.player_first = branch["player_first"]
	keep_check(-1)
	lines = branch["lines"]
	line_index = 0
	show_line()


func _on_continue_pressed() -> void:
	if leaving:
		return
	if at_choice():
		choose(scene_data()["choices"].size() - 1)
	elif waiting_for_check():
		roll_check()
	elif line_index < lines.size() - 1:
		line_index += 1
		show_line()
	else:
		finish_scene()


func finish_scene() -> void:
	var next: String = scene_data()["next"]
	if next == "":
		GameManager.delete_save() # tamat: tombol Continue hilang
		# Belum di-reset: layar penutup masih perlu data hero (T-135).
		leaving = true
		get_tree().change_scene_to_file.call_deferred(EPILOGUE_SCENE)
		return
	GameManager.adventure_scene_id = next
	open_scene(next)


func return_to_menu() -> void:
	leaving = true
	GameManager.reset_game()
	get_tree().change_scene_to_file.call_deferred(MENU_SCENE)


# ---------- BACK ----------

# Back = baris sebelumnya. Di awal adventure kembali ke buat karakter.
# Di tengah adventure minta konfirmasi; hasil dadu tidak bisa diulang.
func _on_back_pressed() -> void:
	if leaving:
		return
	if dice.active:
		dice.skip()
	elif leave_overlay != null:
		close_overlay()
	elif line_index > 0:
		line_index -= 1
		show_line()
	elif scene_id == AdventureData.START_SCENE[ADVENTURE]:
		get_tree().change_scene_to_file(CHARACTER_SCENE)
	else:
		open_overlay()


func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_GO_BACK_REQUEST:
		_on_back_pressed.call_deferred()


func open_overlay() -> void:
	leave_overlay = ColorRect.new()
	leave_overlay.color = Color(0, 0, 0, 0.85)
	leave_overlay.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(leave_overlay)
	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	leave_overlay.add_child(center)
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 24)
	center.add_child(box)
	box.add_child(make_label(tr("Return to main menu? Continue restarts this scene."), 26, GOLD))
	box.add_child(make_button(tr("STAY"), close_overlay))
	box.add_child(make_button(tr("LEAVE"), return_to_menu))


func close_overlay() -> void:
	leave_overlay.queue_free()
	leave_overlay = null


# ---------- TAMPILAN ----------

func build_interface() -> void:
	add_child(load("res://addons/mythweaver_ui/mythweaver_background.tscn").instantiate())

	illustration = TextureRect.new()
	illustration.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	illustration.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	illustration.mouse_filter = Control.MOUSE_FILTER_IGNORE
	illustration.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(illustration)

	art_fader = illustration.duplicate()
	art_fader.visible = false
	add_child(art_fader)

	var catcher := Control.new()
	catcher.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	catcher.gui_input.connect(_on_tap)
	add_child(catcher)

	var title := make_label(tr(AdventureData.ADVENTURES[0]["title"]), 28, GOLD)
	title.add_theme_font_override("font", TITLE_FONT)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	place(title, 0.0, 16.0, 56.0)

	info_label = make_label("", 24, GOLD)
	info_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	place(info_label, 1.0, -460.0, -424.0)

	check_button = make_button("", _on_continue_pressed, 480.0)
	place(check_button, 1.0, -412.0, -324.0, 480.0)

	bubble = PanelContainer.new()
	bubble.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var frame := make_box(Color(0.085, 0.07, 0.055, 0.93), GOLD)
	frame.set_border_width_all(3)
	frame.set_corner_radius_all(14)
	frame.shadow_color = Color(0, 0, 0, 0.6)
	frame.shadow_size = 10
	frame.content_margin_left = 24
	frame.content_margin_right = 24
	frame.content_margin_top = 28
	frame.content_margin_bottom = 36
	bubble.add_theme_stylebox_override("panel", frame)
	place(bubble, 1.0, BUBBLE_TOP, BUBBLE_BOTTOM)

	var row := HBoxContainer.new()
	row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	row.add_theme_constant_override("separation", 20)
	bubble.add_child(row)

	npc_token = make_token(GOLD.darkened(0.45))
	row.add_child(npc_token)

	var text_box := VBoxContainer.new()
	text_box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	text_box.alignment = BoxContainer.ALIGNMENT_CENTER
	text_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(text_box)

	story_text = make_label("", 28, PARCHMENT)
	story_text.add_theme_font_override("font", STORY_FONT)
	story_text.visible_characters_behavior = TextServer.VC_CHARS_AFTER_SHAPING
	text_box.add_child(story_text)

	player_token = make_token(GOLD)
	row.add_child(player_token)

	build_deco()

	choice_box = VBoxContainer.new()
	choice_box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	choice_box.alignment = BoxContainer.ALIGNMENT_END
	choice_box.add_theme_constant_override("separation", 12)
	place(choice_box, 1.0, -312.0, -112.0)


# Lapisan di atas bubble: garis dalam, permata sudut, papan nama, ikon.
func build_deco() -> void:
	deco = Control.new()
	deco.mouse_filter = Control.MOUSE_FILTER_IGNORE
	place(deco, 1.0, BUBBLE_TOP, BUBBLE_BOTTOM)
	deco.draw.connect(draw_deco)

	name_plate = PanelContainer.new()
	name_plate.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var plate := make_box(Color(0.24, 0.10, 0.08), GOLD)
	plate.set_corner_radius_all(8)
	plate.set_content_margin_all(4)
	plate.content_margin_left = 24
	plate.content_margin_right = 24
	name_plate.add_theme_stylebox_override("panel", plate)
	deco.add_child(name_plate)
	speaker_label = make_label("", 24, Color("f2cf7a"))
	speaker_label.add_theme_font_override("font", TITLE_FONT)
	speaker_label.autowrap_mode = TextServer.AUTOWRAP_OFF
	name_plate.add_child(speaker_label)

	var icons := HBoxContainer.new()
	icons.mouse_filter = Control.MOUSE_FILTER_IGNORE
	icons.add_theme_constant_override("separation", 10)
	deco.add_child(icons)
	auto_button = make_icon_button("auto", _on_auto_pressed)
	speed_button = make_icon_button("speed", _on_speed_pressed)
	skip_button = make_icon_button("skip", _on_skip_pressed)
	for button in [auto_button, speed_button, skip_button]:
		icons.add_child(button)
	# Menunggang tepi bawah, rata kanan.
	var width: float = ICON_SIZE * 3 + 20
	icons.anchor_left = 1.0
	icons.anchor_right = 1.0
	icons.anchor_top = 1.0
	icons.anchor_bottom = 1.0
	icons.offset_left = -width - 24
	icons.offset_right = -24
	icons.offset_top = -ICON_SIZE / 2.0
	icons.offset_bottom = ICON_SIZE / 2.0


# Papan nama menunggang tepi atas: kiri untuk NPC, kanan untuk pemain.
func place_name_plate(right: bool) -> void:
	var side: float = 1.0 if right else 0.0
	name_plate.anchor_left = side
	name_plate.anchor_right = side
	name_plate.offset_left = -32.0 if right else 32.0
	name_plate.offset_right = name_plate.offset_left
	name_plate.offset_top = -24.0
	name_plate.offset_bottom = 20.0
	name_plate.grow_horizontal = Control.GROW_DIRECTION_BEGIN if right \
		else Control.GROW_DIRECTION_END
	name_plate.reset_size.call_deferred()


func draw_deco() -> void:
	var size_now := deco.size
	deco.draw_rect(Rect2(Vector2(9, 9), size_now - Vector2(18, 18)),
		Color(GOLD, 0.35), false, 1.0)
	for corner in [Vector2.ZERO, Vector2(size_now.x, 0), Vector2(0, size_now.y), size_now]:
		var at: Vector2 = corner.clamp(Vector2(3, 3), size_now - Vector2(3, 3))
		deco.draw_colored_polygon(PackedVector2Array([at + Vector2(0, -11),
			at + Vector2(11, 0), at + Vector2(0, 11), at + Vector2(-11, 0)]), GOLD)


# Ikon digambar sendiri supaya tidak bergantung pada huruf simbol di HP.
func make_icon_button(kind: String, action: Callable) -> Button:
	var button := make_button("", action, ICON_SIZE)
	button.custom_minimum_size = Vector2(ICON_SIZE, ICON_SIZE)
	for state in ["normal", "hover", "pressed"]:
		var style := make_box(Color(0.16, 0.12, 0.08),
			GOLD.darkened(0.2) if state == "normal" else GOLD)
		style.set_corner_radius_all(int(ICON_SIZE / 2.0))
		button.add_theme_stylebox_override(state, style)
	button.set_meta("on", false)
	button.draw.connect(draw_icon.bind(button, kind))
	return button


func draw_icon(button: Button, kind: String) -> void:
	var on: bool = button.get_meta("on")
	var color: Color = Color("ffd873") if on else PARCHMENT
	var mid := button.size / 2.0
	var play := func(x: float) -> void:
		button.draw_colored_polygon(PackedVector2Array([mid + Vector2(x, -12),
			mid + Vector2(x + 16, 0), mid + Vector2(x, 12)]), color)
	if kind == "auto":
		if on: # sedang jalan: tampilkan pause
			button.draw_rect(Rect2(mid + Vector2(-10, -12), Vector2(7, 24)), color)
			button.draw_rect(Rect2(mid + Vector2(3, -12), Vector2(7, 24)), color)
		else:
			play.call(-6.0)
	elif kind == "speed":
		play.call(-15.0)
		play.call(1.0)
	else: # skip
		play.call(-12.0)
		button.draw_rect(Rect2(mid + Vector2(6, -12), Vector2(6, 24)), color)
	if on:
		button.draw_arc(mid, mid.x - 4.0, 0, TAU, 40, color, 2.0, true)


# Lebar tetap, di tengah; top/bottom diukur dari tepi atas (0) atau bawah (1).
func place(node: Control, anchor_y: float, top: float, bottom: float, width: float = BUBBLE_W) -> void:
	node.anchor_left = 0.5
	node.anchor_right = 0.5
	node.anchor_top = anchor_y
	node.anchor_bottom = anchor_y
	node.offset_left = -width / 2.0
	node.offset_right = width / 2.0
	node.offset_top = top
	node.offset_bottom = bottom
	add_child(node)


func make_box(color: Color, border: Color = Color.TRANSPARENT) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = color
	style.border_color = border
	style.set_border_width_all(2 if border.a > 0.0 else 0)
	style.set_corner_radius_all(16)
	style.set_content_margin_all(16)
	return style


func make_token(ring: Color) -> Control:
	var token := Control.new()
	token.custom_minimum_size = Vector2(TOKEN_SIZE, TOKEN_SIZE)
	token.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	token.mouse_filter = Control.MOUSE_FILTER_IGNORE
	token.set_meta("art", {})
	token.draw.connect(draw_token.bind(token, ring))
	return token


func set_token(token: Control, art: Dictionary) -> void:
	token.set_meta("art", art)
	# Tekstur harus tetap dipegang; tanpa ini token tergambar putih.
	if not art.is_empty():
		token.set_meta("texture", load(art["path"]))
	token.visible = not art.is_empty()
	token.queue_redraw()


func draw_token(token: Control, ring: Color) -> void:
	var art: Dictionary = token.get_meta("art")
	if art.is_empty():
		return
	var half: float = TOKEN_SIZE / 2.0
	var points := PackedVector2Array()
	var uvs := PackedVector2Array()
	for i in 48:
		var dir := Vector2.from_angle(TAU * i / 48.0)
		points.append(Vector2(half, half) + dir * half)
		uvs.append(art["center"] + dir * art["radius"])
	token.draw_colored_polygon(points, Color.WHITE, uvs, token.get_meta("texture"))
	token.draw_arc(Vector2(half, half), half - 2.0, 0, TAU, 48, ring, 4.0, true)


func make_label(text: String, font_size: int, color: Color) -> Label:
	var label := Label.new()
	label.text = text
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	label.add_theme_color_override("font_outline_color", Color.BLACK)
	label.add_theme_constant_override("outline_size", 6)
	return label


func make_button(text: String, action: Callable, width: float = 320.0) -> Button:
	var button := Button.new()
	button.text = text
	button.custom_minimum_size = Vector2(width, 88)
	button.focus_mode = Control.FOCUS_NONE
	button.add_theme_font_size_override("font_size", 24)
	button.add_theme_color_override("font_color", PARCHMENT)
	button.add_theme_stylebox_override("normal", make_box(PANEL, GOLD.darkened(0.3)))
	button.add_theme_stylebox_override("hover", make_box(PANEL.lightened(0.1), GOLD))
	button.add_theme_stylebox_override("pressed", make_box(PANEL.darkened(0.3), GOLD))
	button.pressed.connect(action, CONNECT_DEFERRED)
	button.button_down.connect(press_effect.bind(button, PRESS_SCALE))
	button.button_up.connect(press_effect.bind(button, 1.0))
	return button
