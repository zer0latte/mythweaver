extends Control

# ==================================================
# MYTHWEAVER - BUAT KARAKTER (T-033, spesifikasi T-032)
# Race -> Class -> Ability Score -> Identity -> Summary
# Angka dari StatBuilder; disimpan lewat GameManager.set_character().
# ==================================================

const StatBuilder = preload("res://scripts/systems/stat_builder.gd")
const ClassData = preload("res://scripts/data/class_database.gd")
const ItemData = preload("res://scripts/data/item_database.gd")
const BackgroundScene = preload("res://addons/mythweaver_ui/mythweaver_background.tscn")
const MainMenu = preload("res://scripts/main/main_menu.gd") # tema bersama
# Class yang peluang menangnya paling rendah (T-109 / T-127).
const CLASS_DIFFICULTY: Dictionary = {"Rogue": "Hard", "Monk": "Medium"}

const STEPS: Array[String] = ["Race", "Class", "Ability Score", "Identity", "Summary"]
const RACES: Array[String] = ["Dragonborn", "Dwarf", "Elf", "Gnome", "Half-Elf", "Half-Orc", "Halfling", "Human", "Tiefling"]
# Gender contoh potret di layar Race (tidak memilih gender pemain).
const SAMPLE_GENDER: Array[String] = ["Male", "Female", "Male", "Female", "Male", "Female", "Male", "Female", "Male"]
const SUBCLASS: Dictionary = {"Cleric": "Life Domain", "Sorcerer": "Draconic Bloodline", "Warlock": "The Fiend"}
const METHODS: Dictionary = {"standard": "Standard Array", "point_buy": "Point Buy", "random": "Random"}
# Potret dibaca otomatis dari nama file (T-100), tidak perlu daftar manual:
# portrait_<class>_<ras>_<gender>_NN.png, contoh portrait_cleric_half_orc_male_01.png
const PORTRAIT_DIR: String = "res://assets/art/characters/"
# Titik wajah (0-1 dari lebar, tinggi gambar) untuk crop token.
const FACE_DEFAULT := Vector2(0.54, 0.21)
# Pengecualian: hanya potret yang wajahnya jauh dari standar.
const FACE_EXCEPTIONS: Dictionary = {
	"barbarian_dragonborn_female_01": Vector2(0.55, 0.17),
	"barbarian_dwarf_female_01": Vector2(0.54, 0.29),
	"barbarian_dwarf_male_01": Vector2(0.56, 0.27),
	"barbarian_halfling_male_01": Vector2(0.48, 0.29),
	"bard_dragonborn_female_01": Vector2(0.50, 0.18),
	"bard_dwarf_male_01": Vector2(0.50, 0.25),
	"bard_human_female_01": Vector2(0.56, 0.24),
	"cleric_elf_female_01": Vector2(0.56, 0.26),
	"druid_dwarf_female_01": Vector2(0.56, 0.25),
	"fighter_gnome_male_01": Vector2(0.56, 0.27),
	"fighter_half_orc_male_01": Vector2(0.58, 0.19),
	"fighter_human_male_01": Vector2(0.53, 0.27),
	"monk_dwarf_male_01": Vector2(0.45, 0.24),
	"paladin_dragonborn_male_01": Vector2(0.50, 0.19),
	"paladin_halfling_male_01": Vector2(0.49, 0.19),
	"ranger_gnome_male_01": Vector2(0.55, 0.23),
	"ranger_human_female_01": Vector2(0.54, 0.27),
	"ranger_human_male_01": Vector2(0.54, 0.26),
	"ranger_tiefling_male_01": Vector2(0.54, 0.26),
	"rogue_elf_male_01": Vector2(0.60, 0.28),
	"sorcerer_dwarf_male_01": Vector2(0.49, 0.19),
	"warlock_tiefling_female_01": Vector2(0.58, 0.25),
	"wizard_dragonborn_female_01": Vector2(0.52, 0.18),
	"wizard_dragonborn_male_01": Vector2(0.57, 0.29),
	"wizard_dwarf_female_01": Vector2(0.50, 0.24),
	"wizard_dwarf_male_01": Vector2(0.57, 0.36),
	"wizard_elf_female_01": Vector2(0.47, 0.31),
	"wizard_elf_male_01": Vector2(0.54, 0.32),
	"wizard_gnome_female_01": Vector2(0.52, 0.35),
	"wizard_gnome_male_01": Vector2(0.56, 0.41),
	"wizard_half_elf_female_01": Vector2(0.51, 0.30),
	"wizard_half_elf_male_01": Vector2(0.52, 0.30),
	"wizard_half_orc_female_01": Vector2(0.52, 0.31),
	"wizard_half_orc_male_01": Vector2(0.55, 0.28),
	"wizard_halfling_female_01": Vector2(0.52, 0.41),
	"wizard_halfling_male_01": Vector2(0.52, 0.33),
	"wizard_human_female_01": Vector2(0.50, 0.31),
	"wizard_human_male_01": Vector2(0.55, 0.33),
	"wizard_tiefling_female_01": Vector2(0.52, 0.33),
	"wizard_tiefling_male_01": Vector2(0.55, 0.30)
}
# portrait_id lama yang sengaja dipertahankan (lihat ASET.md).
const OLD_IDS: Dictionary = {
	"fighter_human_male_01": "fighter_human_male_v02_uji",
	"wizard_human_male_01": "wizard_human_male_t059_v2.1",
	"ranger_human_female_01": "ranger_human_female_t059_v01",
	"bard_human_female_01": "bard_human_female_t059_v01",
	"wizard_elf_female_01": "wizard_elf_female_t059_v01",
	"cleric_elf_female_01": "cleric_elf_female_t059_v2.1",
	"rogue_elf_male_01": "rogue_elf_male_t059_v2.1",
}
static var PORTRAITS: Array[Dictionary] = scan_portraits()
const GOLD := Color(0.90, 0.78, 0.53)

# Pilihan bertahan saat kembali dari prologue.
static var draft: Dictionary = {}

var d: Dictionary = {}
var root: MarginContainer
var next_button: Button
var reason_label: Label
var overlay: Control
var detail_scroll: ScrollContainer
var score_labels: Array[Label] = []
var roll_time: float = 0.0
var press_x: float = -1.0
var swiped: bool = false


# ResourceLoader.list_directory tetap memberi nama asli di build Android/Windows.
static func scan_portraits() -> Array[Dictionary]:
	var list: Array[Dictionary] = []
	var files := Array(ResourceLoader.list_directory(PORTRAIT_DIR))
	files.sort()
	for file: String in files:
		var data := parse_portrait(file)
		if not data.is_empty():
			list.append(data)
	return list


# Nama file di luar pola menghasilkan {} (diabaikan).
static func parse_portrait(file: String) -> Dictionary:
	if not (file.begins_with("portrait_") and file.ends_with(".png")):
		return {}
	var key := file.trim_prefix("portrait_").trim_suffix(".png")
	var parts := key.split("_")
	if parts.size() < 4 or not parts[-1].is_valid_int():
		return {}
	var race_key := "_".join(parts.slice(1, -2))
	var race := ""
	for race_name in RACES:
		if race_name.to_lower().replace("-", "_") == race_key:
			race = race_name
	var gender := parts[-2].capitalize()
	if race == "" or gender not in ["Male", "Female"]:
		return {}
	return {"id": OLD_IDS.get(key, key), "path": PORTRAIT_DIR + file, "race": race,
		"class": parts[0].capitalize(), "gender": gender,
		"face_center": FACE_EXCEPTIONS.get(key, FACE_DEFAULT)}


func _ready() -> void:
	get_tree().quit_on_go_back = false
	theme = MainMenu.fantasy_theme()
	add_child(BackgroundScene.instantiate())
	add_backdrop()
	# GameManager.character kosong = permainan baru (reset_game).
	if not draft.is_empty() and not GameManager.character.is_empty():
		d = draft
	else:
		d = new_draft()
		draft = {}
	root = MarginContainer.new()
	root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(root)
	render()


# Latar ilustrasi, digelapkan supaya teks tetap terbaca.
func add_backdrop() -> void:
	var art := TextureRect.new()
	art.texture = load("res://assets/art/environments/backgrounds/background_charselect_01.png")
	art.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	art.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	art.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	art.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(art)
	var shade := ColorRect.new()
	shade.color = Color(0.01, 0.03, 0.02, 0.72)
	shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	shade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(shade)


func new_draft() -> Dictionary:
	return {"step": 0, "race": "Human", "class": "Fighter", "abilities": [], "race_skills": [],
		"ancestry": "", "class_skills": [], "expertise": [], "tab": "info", "method": "standard",
		"scores": {"standard": StatBuilder.standard_scores("Fighter"),
			"point_buy": StatBuilder.point_buy_start(), "random": {}},
		"builder": StatBuilder.new(), "swap": "", "gender": "", "portrait_id": "", "name": "",
		"supply": "potion_of_healing"}


# ---------- DATA BANTU ----------

func race_data() -> Dictionary:
	return GameManager.RACE_METADATA[d.race]


func class_data() -> Dictionary:
	return GameManager.CLASS_METADATA[d["class"]]


func scores() -> Dictionary:
	return d.scores[d.method]


func stats() -> Dictionary:
	# Random sebelum ROLL: belum ada skor.
	if scores().is_empty():
		return {}
	return StatBuilder.build(d["class"], d.race, 1, scores(), d.abilities)


func all_skills() -> Array:
	var chosen: Array = race_data().get("skill_proficiencies", []).duplicate()
	chosen.append_array(d.race_skills)
	chosen.append_array(d.class_skills)
	return chosen


func heavy_warning() -> String:
	if race_data()["size"] == "Small" and class_data()["starting_equipment"]["weapon_id"] in GameManager.HEAVY_WEAPONS:
		return tr("Warning: Small race with a heavy weapon attacks with disadvantage.")
	return ""


# Dengan class: potret class itu saja. Kalau belum ada, pakai potret
# ras + gender yang sama dari class lain (fallback).
func portraits_for(race: String, gender: String, class_id: String = "") -> Array:
	var list := PORTRAITS.filter(func(p): return p.race == race and p.gender == gender and ResourceLoader.exists(p.path))
	var own := list.filter(func(p): return p["class"] == class_id)
	return list if own.is_empty() else own


# Sesudah class diganti, potret terpilih harus ikut daftar class yang baru.
func sync_portrait() -> void:
	if d.gender == "":
		return
	var list := portraits_for(d.race, d.gender, d["class"])
	if list.any(func(p): return p.id == d.portrait_id):
		return
	d.portrait_id = "" if list.is_empty() else list[0].id


func current_portrait() -> Dictionary:
	for p in PORTRAITS:
		if p.id == d.portrait_id and ResourceLoader.exists(p.path):
			return p
	return {}


func blocker() -> String:
	match int(d.step):
		0:
			if d.abilities.size() != int(race_data().get("ability_choice", {}).get("count", 0)):
				return tr("Choose 2 abilities")
			if d.race_skills.size() != int(race_data().get("skill_choices", 0)):
				return tr("Choose 2 race skills")
			if d.race == "Dragonborn" and d.ancestry == "":
				return tr("Choose a dragon ancestry")
		1:
			var count: int = int(class_data()["skill_choices"]["count"])
			if d.class_skills.size() != count:
				return tr("Choose %d skills") % count
			if d.expertise.size() != GameManager.EXPERTISE_COUNT.get(d["class"], 0):
				return tr("Choose 2 expertise")
		2:
			if roll_time > 0.0:
				return tr("Rolling...")
			return tr(d.builder.check_scores(d.method, scores())) if not scores().is_empty() else tr("Roll the dice first")
		3:
			if d.gender == "":
				return tr("Choose a gender")
			return tr(GameManager.check_name(d.name))
	return ""


# ---------- KOMPONEN ----------

func label(parent: Node, text: String, font_size: int = 22, color: Color = Color(0.88, 0.88, 0.88)) -> Label:
	var l := Label.new()
	l.text = text
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	l.add_theme_font_size_override("font_size", font_size)
	l.add_theme_color_override("font_color", color)
	if font_size >= 28 and color == GOLD:
		l.add_theme_font_override("font", MainMenu.TITLE_FONT)
	parent.add_child(l)
	return l


func button(parent: Node, text: String, action: Callable, selected: bool = false, min_size := Vector2(88, 88)) -> Button:
	var b := Button.new()
	b.text = text
	b.custom_minimum_size = min_size
	b.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	b.add_theme_font_size_override("font_size", 22)
	b.mouse_filter = Control.MOUSE_FILTER_PASS
	if selected:
		var style: StyleBoxFlat = MainMenu.frame_box(Color(0.24, 0.17, 0.08, 0.96), Color("f2cf7a"), 4)
		style.shadow_color = Color(1.0, 0.78, 0.35, 0.45)
		style.shadow_size = 7
		MainMenu.add_gems(b)
		for state in ["normal", "hover", "pressed"]:
			b.add_theme_stylebox_override(state, style)
	b.pressed.connect(action)
	parent.add_child(b)
	return b


func box(parent: Node, vertical: bool, width: float = 0.0, gap: int = 8) -> BoxContainer:
	var c := BoxContainer.new()
	c.vertical = vertical
	c.add_theme_constant_override("separation", gap)
	c.custom_minimum_size.x = width
	parent.add_child(c)
	return c


func scroller(parent: Node, width: float) -> BoxContainer:
	var s := ScrollContainer.new()
	s.custom_minimum_size.x = width
	s.size_flags_vertical = Control.SIZE_EXPAND_FILL
	s.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	s.scroll_deadzone = 16
	var panel: StyleBoxFlat = MainMenu.frame_box(Color(MainMenu.FILL, 0.88), Color(GOLD, 0.55), 2, 12)
	panel.set_content_margin_all(10)
	s.add_theme_stylebox_override("panel", panel)
	parent.add_child(s)
	var v := box(s, true)
	v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	detail_scroll = s
	return v


# Potret; bila belum ada, siluet berupa nama race/class.
func picture(parent: Node, data: Dictionary, area: Vector2, caption: String) -> void:
	if data.is_empty():
		var panel := PanelContainer.new()
		panel.custom_minimum_size = area
		panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
		parent.add_child(panel)
		label(panel, caption, 22, GOLD).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		return
	var t := TextureRect.new()
	t.texture = load(data.path)
	t.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	t.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	t.custom_minimum_size = area
	t.clip_contents = true
	t.mouse_filter = Control.MOUSE_FILTER_IGNORE
	parent.add_child(t)
	art_border(t)


# Satu gaya bingkai untuk semua gambar: ras, class, dan karakter.
func art_border(art: Control) -> void:
	var frame := Control.new()
	frame.name = "ArtBorder"
	frame.mouse_filter = Control.MOUSE_FILTER_IGNORE
	art.add_child(frame)
	frame.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	frame.draw.connect(func():
		var full := frame.size
		var gold := Color("c9a867")
		frame.draw_rect(Rect2(Vector2(1.5, 1.5), full - Vector2(3, 3)), gold, false, 3.0)
		frame.draw_rect(Rect2(Vector2(7, 7), full - Vector2(14, 14)),
			Color(gold, 0.45), false, 1.0)
		for at in [Vector2(6, 6), Vector2(full.x - 6, 6), Vector2(6, full.y - 6), full - Vector2(6, 6)]:
			frame.draw_colored_polygon(PackedVector2Array([at + Vector2(0, -6),
				at + Vector2(6, 0), at + Vector2(0, 6), at + Vector2(-6, 0)]), gold))


# Ilustrasi generik ras (pria dan wanita); kosong bila berkasnya tidak ada.
func race_art(race: String) -> Dictionary:
	var path: String = "res://assets/art/characters/races/race_%s.webp" \
		% race.to_lower().replace("-", "_")
	return {"path": path} if ResourceLoader.exists(path) else {}


# Potret contoh sebuah race; kalau gender contoh belum ada, pakai gender lain.
func sample_for(race: String) -> Dictionary:
	var preferred: String = SAMPLE_GENDER[RACES.find(race)]
	for gender in [preferred, "Female" if preferred == "Male" else "Male"]:
		var list := portraits_for(race, gender)
		if not list.is_empty():
			return list[0]
	return {}


func sample_portrait() -> Dictionary:
	return sample_for(d.race)


# Token bulat dipotong dari potret, berpusat di wajah.
func token(parent: Node, data: Dictionary) -> void:
	if data.is_empty():
		return
	var c := Control.new()
	c.custom_minimum_size = Vector2(110, 110)
	var texture: Texture2D = load(data.path)
	c.draw.connect(func():
		var points := PackedVector2Array()
		var uvs := PackedVector2Array()
		var pixels: Vector2 = texture.get_size()
		for i in 48:
			var dir := Vector2.from_angle(TAU * i / 48.0)
			points.append(Vector2(55, 55) + dir * 55.0)
			uvs.append(data.face_center + dir * pixels.x * 0.28 / pixels)
		c.draw_colored_polygon(points, Color.WHITE, uvs, texture)
		c.draw_arc(Vector2(55, 55), 54, 0, TAU, 48, GOLD, 3))
	parent.add_child(c)


# ---------- KERANGKA ----------

func render() -> void:
	var keep: int = detail_scroll.scroll_vertical if is_instance_valid(detail_scroll) else 0
	detail_scroll = null
	overlay = null
	score_labels = []
	for child in root.get_children():
		root.remove_child(child)
		child.queue_free()
	# Ruang tambahan untuk notch.
	var safe := Rect2(DisplayServer.get_display_safe_area())
	var screen := Vector2(DisplayServer.screen_get_size())
	var extra: float = 0.0
	if OS.has_feature("mobile") and screen.x > 0:
		extra = maxf(safe.position.x, screen.x - safe.end.x) * size.x / screen.x
	root.add_theme_constant_override("margin_left", 32 + int(extra))
	root.add_theme_constant_override("margin_right", 32 + int(extra))
	root.add_theme_constant_override("margin_bottom", 12) # tombol bawah tidak menempel tepi

	var frame := box(root, true, 0, 0)
	var header := box(frame, false)
	header.custom_minimum_size.y = 64
	label(header, tr(STEPS[d.step]), 32, GOLD)
	for i in STEPS.size():
		var dot := label(header, "◆" if i == d.step else "◇", 28, GOLD)
		dot.add_theme_font_override("font", ThemeDB.fallback_font) # glyph wajik
		dot.size_flags_horizontal = 0
		dot.autowrap_mode = TextServer.AUTOWRAP_OFF

	divider(frame)
	var content := box(frame, false, 0, 16)
	content.size_flags_vertical = Control.SIZE_EXPAND_FILL
	content.alignment = BoxContainer.ALIGNMENT_CENTER
	[build_race, build_class, build_ability, build_identity, build_summary][d.step].call(content)

	divider(frame)
	var footer := box(frame, false, 0, 16)
	footer.custom_minimum_size.y = 94
	button(footer, tr("BACK"), go_back, false, Vector2(200, 88))
	reason_label = label(footer, "")
	reason_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	reason_label.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	next_button = button(footer, tr("BEGIN ADVENTURE") if d.step == 4 else tr("NEXT"), go_next, false, Vector2(260, 88))
	refresh_next()
	if detail_scroll:
		detail_scroll.set_deferred("scroll_vertical", keep)


# Garis emas tipis dengan permata di tengah.
func divider(parent: Node) -> void:
	var line := Control.new()
	line.custom_minimum_size.y = 10
	line.draw.connect(func():
		var middle := Vector2(line.size.x / 2.0, 5)
		line.draw_line(Vector2(0, 5), Vector2(line.size.x, 5), Color(GOLD, 0.45), 2.0)
		line.draw_colored_polygon(PackedVector2Array([middle + Vector2(0, -6),
			middle + Vector2(8, 0), middle + Vector2(0, 6), middle + Vector2(-8, 0)]), GOLD))
	parent.add_child(line)


func refresh_next() -> void:
	reason_label.text = blocker()
	next_button.disabled = reason_label.text != ""


func go_next() -> void:
	if blocker() != "":
		return
	if d.step < 4:
		d.step += 1
		d.swap = ""
		detail_scroll = null
		render()
		return
	var error: String = GameManager.set_character({"class": d["class"], "race": d.race, "name": d.name,
		"gender": d.gender, "portrait_id": d.portrait_id, "method": d.method, "base_scores": scores(),
		"class_skills": d.class_skills, "expertise": d.expertise, "supply": d.supply,
		"race_choices": {"abilities": d.abilities, "skills": d.race_skills, "dragon_ancestry": d.ancestry}},
		d.builder)
	if error != "":
		reason_label.text = tr(error)
		return
	draft = d
	GameManager.start_new_adventure()
	get_tree().change_scene_to_file("res://scenes/ui/prologue.tscn")


func go_back() -> void:
	if is_instance_valid(overlay):
		overlay.queue_free()
		overlay = null
		return
	if d.step > 0:
		roll_time = 0.0
		d.step -= 1
		d.swap = ""
		detail_scroll = null
		render()
		return
	overlay = PanelContainer.new()
	root.add_child(overlay)
	var v := box(overlay, true, 0, 24)
	v.alignment = BoxContainer.ALIGNMENT_CENTER
	label(v, tr("Return to the main menu? Your choices will be lost."), 32, GOLD).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	var row := box(v, false, 0, 24)
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	button(row, tr("CANCEL"), go_back, false, Vector2(240, 88))
	button(row, tr("MAIN MENU"), func():
		draft = {}
		GameManager.reset_game()
		get_tree().change_scene_to_file("res://scenes/ui/main_menu.tscn"), false, Vector2(240, 88))


func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_GO_BACK_REQUEST:
		go_back.call_deferred()


# Geser carousel (sentuhan diteruskan Godot sebagai mouse), dan lewati animasi dadu.
func _input(event: InputEvent) -> void:
	if not event is InputEventMouseButton or event.button_index != MOUSE_BUTTON_LEFT:
		return
	if roll_time > 0.0 and event.pressed:
		finish_roll()
		get_viewport().set_input_as_handled()
	elif d.step <= 1 and not is_instance_valid(overlay):
		var pos: Vector2 = event.position
		if event.pressed:
			swiped = false
			press_x = pos.x if pos.x < root.get_theme_constant("margin_left") + 820 and pos.y > 80 and pos.y < size.y - 100 else -1.0
		elif press_x >= 0.0 and absf(pos.x - press_x) > 60.0:
			swiped = true
			shift.call_deferred(1 if pos.x < press_x else -1)


# ---------- CAROUSEL RACE / CLASS ----------

func items() -> Array:
	if d.step == 0:
		return RACES
	var ids: Array = GameManager.CLASS_METADATA.keys()
	ids.sort()
	return ids


func shift(direction: int) -> void:
	var list := items()
	choose(list[posmod(list.find(d.race if d.step == 0 else d["class"]) + direction, list.size())])


func choose(id: String) -> void:
	if d.step == 0 and id != d.race:
		d.race = id
		d.abilities = []
		d.race_skills = []
		d.ancestry = ""
		d.portrait_id = ""
		# Skill dari race tidak boleh dobel dengan skill class.
		for skill in race_data().get("skill_proficiencies", []):
			d.class_skills.erase(skill)
		# Expertise dari skill yang tidak lagi dimiliki (skill race lama) dibuang.
		var owned: Array = all_skills()
		d.expertise = d.expertise.filter(func(s): return s in owned)
	elif d.step == 1 and id != d["class"]:
		d["class"] = id
		d.class_skills = []
		d.expertise = []
		d.scores.standard = StatBuilder.standard_scores(id)
	sync_portrait()
	detail_scroll = null
	render()


func carousel(parent: Node) -> void:
	var list := items()
	var index: int = list.find(d.race if d.step == 0 else d["class"])
	var column := box(parent, true, 820)
	column.alignment = BoxContainer.ALIGNMENT_CENTER
	var row := box(column, false, 820, 6)
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	button(row, "<", shift.bind(-1)).size_flags_vertical = Control.SIZE_SHRINK_CENTER
	for offset in [-1, 0, 1]:
		var i: int = posmod(index + offset, list.size())
		var id: String = list[i]
		var card_size := Vector2(260, 390) if offset == 0 else Vector2(180, 270)
		var card := button(row, "", func():
			if not swiped: choose(id), offset == 0, card_size)
		card.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		card.modulate = Color.WHITE if offset == 0 else Color(0.55, 0.55, 0.55)
		var inner := VBoxContainer.new()
		inner.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT, Control.PRESET_MODE_MINSIZE, 8)
		inner.mouse_filter = Control.MOUSE_FILTER_IGNORE
		inner.alignment = BoxContainer.ALIGNMENT_CENTER
		card.add_child(inner)
		var art := Vector2(card_size.x - 16, card_size.y - 90)
		var lines: String = tr(id)
		if d.step == 0:
			var shown: Dictionary = race_art(id)
			picture(inner, shown if not shown.is_empty() else sample_for(id), art, "?")
		else:
			var emblem: String = "res://assets/art/ui/emblems/emblem_%s.png" % id.to_lower()
			if ResourceLoader.exists(emblem):
				picture(inner, {"path": emblem}, Vector2(art.x, art.x), id)
			else:
				label(inner, id.left(1), 96, GOLD).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			lines += "\n" + " / ".join(GameManager.CLASS_METADATA[id]["primary_abilities"]).to_upper()
		label(inner, lines, 22, GOLD).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		if d.step == 1 and id in CLASS_DIFFICULTY:
			hard_badge(card, CLASS_DIFFICULTY[id])
	button(row, ">", shift.bind(1)).size_flags_vertical = Control.SIZE_SHRINK_CENTER
	label(column, "%d/%d" % [index + 1, list.size()], 22, GOLD).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER


# Label tingkat kesulitan menempel di atas kartu class.
func hard_badge(card: Control, level: String) -> void:
	var badge := PanelContainer.new()
	badge.name = "HardBadge"
	badge.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var style: StyleBoxFlat = MainMenu.frame_box(Color(0.55, 0.12, 0.09), Color("f2cf7a"), 2, 8)
	style.content_margin_left = 14
	style.content_margin_right = 14
	style.set_content_margin(SIDE_TOP, 2)
	style.set_content_margin(SIDE_BOTTOM, 2)
	badge.add_theme_stylebox_override("panel", style)
	card.add_child(badge)
	var text := Label.new()
	text.text = tr(level)
	text.add_theme_font_override("font", MainMenu.TITLE_FONT)
	text.add_theme_font_size_override("font_size", 20)
	badge.add_child(text)
	badge.set_anchors_and_offsets_preset(Control.PRESET_CENTER_TOP, Control.PRESET_MODE_MINSIZE)
	badge.grow_horizontal = Control.GROW_DIRECTION_BOTH
	badge.position.y = -14


# Tombol pilih banyak dengan batas; yang terkunci tidak bisa diketuk.
func picker(parent: Node, options: Array, chosen: Array, limit: int, locked: Array = []) -> void:
	var grid := GridContainer.new()
	grid.columns = 2
	parent.add_child(grid)
	for option in options:
		var is_locked: bool = option in locked
		var b := button(grid, tr(str(option).to_upper() if str(option).length() == 3 else str(option)), func():
			if option in chosen:
				chosen.erase(option)
			elif chosen.size() < limit:
				chosen.append(option)
			# Skill yang dilepas tidak boleh tetap jadi expertise.
			for skill in d.expertise.duplicate():
				if not skill in all_skills():
					d.expertise.erase(skill)
			render(), is_locked or option in chosen, Vector2(176, 88))
		b.disabled = is_locked


# ---------- 1. RACE ----------

func build_race(content: Node) -> void:
	carousel(content)
	var v := scroller(content, 380)
	var race := race_data()
	var bonuses: Array = []
	for ability in race["ability_bonuses"]:
		bonuses.append("+%d %s" % [race["ability_bonuses"][ability], ability.to_upper()])
	label(v, tr(d.race), 32, GOLD)
	label(v, "%s\n%s: %s\n%s: %d ft\n%s: %s\n%s: %s" % [tr(race["summary"]), tr("Bonus"), ", ".join(bonuses),
		tr("Speed"), race["speed_ft"], tr("Size"), tr(race["size"]), tr("Traits"), ", ".join(race["traits"])])
	label(v, tr("Most racial traits are not active yet."))
	if race.has("ability_choice"):
		label(v, tr("+1 to two abilities") + " (%d/2)" % d.abilities.size(), 22, GOLD)
		picker(v, ["str", "dex", "con", "int", "wis"], d.abilities, 2)
	if race.has("skill_choices"):
		label(v, tr("Skills") + " %d/2" % d.race_skills.size(), 22, GOLD)
		# Semua skill = daftar pilihan Bard.
		picker(v, GameManager.CLASS_METADATA["Bard"]["skill_choices"]["options"], d.race_skills, 2,
			race.get("skill_proficiencies", []))
		for skill in d.race_skills:
			d.class_skills.erase(skill)
	if d.race == "Dragonborn":
		label(v, tr("Dragon ancestry"), 22, GOLD)
		var ancestries := GameManager.get_dragon_ancestries()
		for kind in ancestries:
			button(v, "%s (%s)" % [tr(kind), tr(ancestries[kind]["damage_type"])], func():
				d.ancestry = kind
				render(), d.ancestry == kind)


# ---------- 2. CLASS ----------

func build_class(content: Node) -> void:
	carousel(content)
	var side := box(content, true, 380)
	var record := class_data()
	var rule: Dictionary = record["skill_choices"]
	var tabs := box(side, false)
	for tab in ["info", "skills"]:
		var text: String = tr("Info") if tab == "info" else tr("Skills") + " %d/%d" % [d.class_skills.size(), rule["count"]]
		button(tabs, text, func():
			d.tab = tab
			detail_scroll = null
			render(), d.tab == tab, Vector2(186, 88))
	if heavy_warning() != "":
		label(side, heavy_warning(), 22, Color(1.0, 0.55, 0.4))
	var v := scroller(side, 380)
	if d.tab == "info":
		if d["class"] in CLASS_DIFFICULTY:
			label(v, tr(CLASS_DIFFICULTY[d["class"]]), 28, Color(1.0, 0.55, 0.4))
		var saves: Array = record["saving_throws"].map(func(a): return a.to_upper())
		label(v, "%s: d%d\n%s: %s\n%s: %s\n%s: %s\n%s: %s" % [tr("Hit die"), record["hit_die"],
			tr("Saving throws"), ", ".join(saves), tr("Armor"), ", ".join(record["armor"]),
			tr("Starting gear"), gear_text(), tr("Level 1 features"), ", ".join(record["level_1_features"])])
		if SUBCLASS.has(d["class"]):
			label(v, tr("Subclass") + ": " + tr(SUBCLASS[d["class"]]))
		label(v, tr("Some class features are not active yet."))
		return
	var locked: Array = race_data().get("skill_proficiencies", []) + d.race_skills
	var options: Array = rule["options"].duplicate()
	for skill in locked:
		if not skill in options:
			options.append(skill)
	picker(v, options, d.class_skills, int(rule["count"]), locked)
	if GameManager.EXPERTISE_COUNT.has(d["class"]):
		label(v, tr("Expertise") + " %d/2" % d.expertise.size(), 22, GOLD)
		picker(v, all_skills(), d.expertise, 2)


func gear_text() -> String:
	var names: Array = []
	for item in class_data()["starting_equipment"].values():
		if item != "":
			names.append(tr(ClassData.ITEM_DATABASE[item]["name"]))
	return ", ".join(names)


# ---------- 3. ABILITY SCORE ----------

func build_ability(content: Node) -> void:
	var v := box(content, true, 916)
	var tabs := box(v, false)
	for method in METHODS:
		button(tabs, tr(METHODS[method]), func():
			d.method = method
			d.swap = ""
			render(), d.method == method, Vector2(300, 88))
	var base := scores()
	var total: Dictionary = StatBuilder.apply_race(base, d.race, d.abilities) if not base.is_empty() else {}
	var cards := box(v, false, 0, 10)
	for ability in StatBuilder.ABILITIES:
		var card := box(cards, true, 144, 4)
		var value: String = str(base.get(ability, "-"))
		var info: String = "-" if total.is_empty() else "+%d = %d (%+d)" % [total[ability] - base[ability],
			total[ability], StatBuilder.modifier(total[ability])]
		label(card, tr(ability.to_upper()), 22, GOLD).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		if d.method == "point_buy":
			var cost: Dictionary = StatBuilder.POINT_BUY_COST
			var score: int = base[ability]
			var plus := button(card, "+", step_score.bind(ability, 1))
			plus.disabled = not cost.has(score + 1) or cost[score + 1] - cost[score] > StatBuilder.point_buy_remaining(base)
			score_labels.append(label(card, value, 32))
			button(card, "-", step_score.bind(ability, -1)).disabled = score <= 8
		else:
			var b := button(card, value, swap.bind(ability), d.swap == ability, Vector2(144, 120))
			b.disabled = base.is_empty()
			b.add_theme_font_size_override("font_size", 40)
		if d.method == "point_buy":
			score_labels[-1].horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		label(card, info).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	if d.method == "point_buy":
		label(v, tr("Points") + ": %d/27" % StatBuilder.point_buy_remaining(base), 22, GOLD)
	else:
		label(v, tr("Tap two abilities to swap their scores."))
	if d.method == "random":
		var left: int = d.builder.rerolls_left
		var first: bool = d.builder.random_scores.is_empty()
		var roll_button := button(v, tr("ROLL") if first else tr("REROLL (%d left)") % left, roll)
		roll_button.disabled = not first and left <= 0
	var s := stats()
	if not s.is_empty():
		label(v, "HP %d   AC %d   %s %+d   %s %s%+d" % [s.max_hp, s.ac, tr("Attack"), s.attack_bonus,
			tr("Damage"), s.damage_dice, s.damage_bonus], 28, GOLD)
	picture(content, sample_portrait(), Vector2(284, 426), tr(d.race))


func step_score(ability: String, change: int) -> void:
	d.scores.point_buy[ability] += change
	render()


func swap(ability: String) -> void:
	if d.swap == "":
		d.swap = ability
	else:
		var other: int = scores()[d.swap]
		scores()[d.swap] = scores()[ability]
		scores()[ability] = other
		d.swap = ""
	render()


func roll() -> void:
	var values: Array[int] = d.builder.roll_scores()
	for i in values.size():
		d.scores.random[StatBuilder.ABILITIES[i]] = values[i]
	d.swap = ""
	render()
	roll_time = 1.2
	refresh_next()


func finish_roll() -> void:
	roll_time = 0.0
	render()


func _process(delta: float) -> void:
	if roll_time <= 0.0:
		return
	roll_time -= delta
	if roll_time <= 0.0:
		finish_roll()
		return
	# Angka acak hanya tampilan; tidak memakai RNG StatBuilder.
	var cards := root.find_children("*", "Button", true, false)
	for b in cards:
		if b.custom_minimum_size == Vector2(144, 120):
			b.text = str(randi_range(3, 18))


# ---------- 4. IDENTITY ----------

func build_identity(content: Node) -> void:
	var v := box(content, true, 1200)
	var field := LineEdit.new()
	field.custom_minimum_size.y = 88
	field.placeholder_text = tr("Character name")
	field.text = d.name
	field.alignment = HORIZONTAL_ALIGNMENT_CENTER
	field.add_theme_font_size_override("font_size", 32)
	field.text_changed.connect(func(text):
		d.name = text
		refresh_next())
	field.text_submitted.connect(func(_text): field.release_focus())
	v.add_child(field)
	var halves := box(v, false, 0, 0)
	if not d.has("preview"):
		d["preview"] = {} # gender -> potret yang sedang ditampilkan
	for gender in GameManager.GENDERS:
		var list := portraits_for(d.race, gender, d["class"])
		var shown: String = d.portrait_id if d.gender == gender else d.preview.get(gender, "")
		var index: int = 0
		for i in list.size():
			if list[i].id == shown:
				index = i
		var data: Dictionary = list[index] if not list.is_empty() else {}
		var choose_gender := func():
			d.gender = gender
			d.portrait_id = data.get("id", "")
			render()
		var half := button(halves, "", choose_gender, d.gender == gender, Vector2(600, 420))
		half.modulate = Color.WHITE if d.gender == gender else Color(0.5, 0.5, 0.5)
		var center := CenterContainer.new()
		center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		center.mouse_filter = Control.MOUSE_FILTER_IGNORE
		half.add_child(center)
		picture(center, data, Vector2(290, 412), "%s\n%s" % [tr(d.race), tr(gender)])
		gender_badge(half, gender, choose_gender)
		if list.size() > 1:
			for side in [-1, 1]:
				# Panah hanya mengganti potret; gender dipilih lewat simbol / potret.
				var arrow := button(half, "<" if side < 0 else ">", func():
					var next_id: String = list[posmod(index + side, list.size())].id
					d.preview[gender] = next_id
					if d.gender == gender:
						d.portrait_id = next_id
					render())
				arrow.position = Vector2(60 if side < 0 else 452, 324)
				arrow.mouse_filter = Control.MOUSE_FILTER_STOP


# Simbol Mars / Venus berbingkai di pojok potret. Digambar, bukan teks, supaya
# tidak tergantung glyph font di HP.
func gender_badge(half: Button, gender: String, action: Callable) -> void:
	var badge := button(half, "", action, d.gender == gender, Vector2(68, 68))
	badge.name = gender + "Badge"
	badge.tooltip_text = tr(gender)
	badge.position = Vector2(163, 12) # pojok kiri atas potret (lebar 290 di tengah 600)
	badge.size = Vector2(68, 68)
	badge.mouse_filter = Control.MOUSE_FILTER_STOP
	badge.draw.connect(func():
		var color := Color("6fb7f0") if gender == "Male" else Color("f28cb8")
		if gender == "Male":
			badge.draw_arc(Vector2(29, 39), 13, 0, TAU, 32, color, 4.0, true)
			badge.draw_line(Vector2(38, 30), Vector2(51, 17), color, 4.0, true)
			badge.draw_polyline(PackedVector2Array([Vector2(39, 17), Vector2(51, 17),
				Vector2(51, 29)]), color, 4.0, true)
		else:
			badge.draw_arc(Vector2(34, 27), 13, 0, TAU, 32, color, 4.0, true)
			badge.draw_line(Vector2(34, 40), Vector2(34, 57), color, 4.0, true)
			badge.draw_line(Vector2(25, 49), Vector2(43, 49), color, 4.0, true))


# ---------- 5. SUMMARY ----------

func group(parent: Node, step: int, text: String) -> void:
	var b := button(parent, text, func():
		d.step = step
		detail_scroll = null
		render())
	b.alignment = HORIZONTAL_ALIGNMENT_LEFT


# Bekal awal (T-141): pilih satu. Bawaan Potion of Healing.
func build_supply_choice(parent: Node) -> void:
	label(parent, tr("Choose your supply (bonus action in combat)"), 22, GOLD)
	var potion: Dictionary = ItemData.ITEM_DATABASE["potion_of_healing"]
	var berries: Dictionary = ItemData.ITEM_DATABASE["healing_berries"]
	var options: Array = [
		["potion_of_healing", "%s x%d\n%s" % [potion["name"], ItemData.STARTING_SUPPLIES["potion_of_healing"],
			tr("Heals %dd%d+%d HP") % [potion["heal_dice_count"], potion["heal_die"], potion["heal_bonus"]]]],
		["healing_berries", "%s x%d\n%s" % [berries["name"], ItemData.STARTING_SUPPLIES["healing_berries"],
			tr("Each heals %d HP") % berries["heal_flat"]]]]
	for option in options:
		button(parent, option[1], func():
			d["supply"] = option[0]
			render(), d.supply == option[0])


func build_summary(content: Node) -> void:
	var s := stats()
	var left := scroller(content, 520)
	var middle := scroller(content, 380)
	group(left, 3, "%s (%s)\n%s %s, %s 1" % [d.name.strip_edges(), tr(d.gender), tr(d.race), tr(d["class"]), tr("level")])
	if d.ancestry != "":
		group(left, 0, tr("Dragon ancestry") + ": " + tr(d.ancestry))
	var lines: Array = []
	for ability in StatBuilder.ABILITIES:
		lines.append("%s %d (%+d)" % [ability.to_upper(), s.abilities[ability], s.modifiers[ability]])
	group(left, 2, "   ".join(lines.slice(0, 3)) + "\n" + "   ".join(lines.slice(3)))
	group(left, 2, "HP %d   AC %d   %s %+d   %s +%d\n%s %+d   %s %s%+d\n%s %d ft (%d %s)" % [s.max_hp, s.ac,
		tr("Initiative"), s.modifiers.dex, tr("Proficiency"), s.proficiency_bonus, tr("Attack"), s.attack_bonus,
		tr("Damage"), s.damage_dice, s.damage_bonus, tr("Speed"), s.movement * 5, s.movement, tr("tiles")])
	build_supply_choice(middle)
	var expert: String = "" if d.expertise.is_empty() else "\n" + tr("Expertise") + ": " + ", ".join(d.expertise)
	group(middle, 1, tr("Skills") + ": " + ", ".join(all_skills()) + expert)
	var saves: Array = class_data()["saving_throws"].map(func(a): return a.to_upper())
	group(middle, 1, tr("Saving throws") + ": " + ", ".join(saves))
	group(middle, 1, tr("Gear") + ": " + gear_text())
	if heavy_warning() != "":
		label(middle, heavy_warning(), 22, Color(1.0, 0.55, 0.4))
	var right := box(content, true, 284)
	picture(right, current_portrait(), Vector2(284, 390 if not current_portrait().is_empty() else 426), "%s\n%s" % [tr(d.race), tr(d["class"])])
	token(right, current_portrait())
