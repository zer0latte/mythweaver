extends Node2D

# ==================================================
# MYTHWEAVER - ADEGAN PERTARUNGAN (main.gd)
# MOBILE FIRST / GODOT 4.8
#
# ISI FILE (urut dari atas ke bawah):
#   1. KONSTANTA
#   2. STATE (VARIABEL)
#   3. INISIALISASI
#   4. ALUR GILIRAN (PEMAIN -> MUSUH -> PEMAIN)
#   5. GILIRAN MUSUH
#   6. AKHIR PERTARUNGAN (MENANG / KALAH)
#   7. SERANGAN PEMAIN
#   8. UTILITAS GRID & PENCARIAN JALUR
#   9. STATE PERINTAH & SELEKSI
#  10. GERAKAN PEMAIN
#  11. INPUT
#  12. GAMBAR (_draw)
#  13. HUD (JEMBATAN KE combat_hud.gd)
# ==================================================


# ==================================================
# 1. KONSTANTA
# ==================================================

# FASE GILIRAN (PAKAI KONSTANTA INI, JANGAN KETIK ULANG STRING-NYA)

const PHASE_PLAYER: String = "PLAYER"
const PHASE_ENEMY: String = "ENEMY"
const PHASE_VICTORY: String = "VICTORY"
const PHASE_DEFEAT: String = "DEFEAT"

# PENGATURAN GILIRAN

const AUTO_SELECT_ON_TURN_START: bool = true # false = pemain tap token sendiri
const END_TURN_NEEDS_CONFIRM: bool = true # true = END TURN harus ditekan 2x
const ENEMY_TURN_DELAY: float = 1.0
const ENEMY_STEP_DELAY: float = 0.2
const MOVE_DURATION: float = 0.15
const FLOAT_TEXT_DURATION: float = 1.6 # lama angka damage melayang
const HIT_EFFECT_DURATION: float = 0.45 # lama kilatan saat kena

# GRID

const TILE_SIZE = 64
const GRID_WIDTH = 18
const GRID_HEIGHT = 12
const MAP_NAME: String = "Hollow Stone Pass"
const DRAG_THRESHOLD: float = 14.0 # geser lebih dari ini = pan, bukan tap
const ZOOM_MIN: float = 0.7
const ZOOM_MAX: float = 1.6
const ZOOM_WHEEL_STEP: float = 1.1
const GRID_ORIGIN = Vector2.ZERO # posisi layar diatur lewat "position" (pan)
const COLOR_BACKGROUND: Color = Color(0.07, 0.08, 0.11)

# RINTANGAN DEFAULT (COMBAT TANPA ADVENTURE, DAN ENCOUNTER YANG BELUM PUNYA MAP)

var BLOCKED_TILES: Array = [
	Vector2i(5, 2),
	Vector2i(5, 3),
	Vector2i(5, 4),
	Vector2i(8, 5),
	Vector2i(8, 6),
	Vector2i(12, 1),
	Vector2i(13, 1),
	Vector2i(13, 2),
	Vector2i(3, 9),
	Vector2i(4, 9),
	Vector2i(15, 7),
	Vector2i(15, 8)]

# AIR: TIDAK BISA DILEWATI
var WATER_TILES: Array = [
	Vector2i(8, 9),
	Vector2i(9, 9),
	Vector2i(10, 9),
	Vector2i(9, 10),
	Vector2i(10, 10),
	Vector2i(11, 10)]

# MAP BERGAMBAR PER ENCOUNTER (T-107). "rows": 12 BARIS x 18 KOLOM, "#" = RINTANGAN, "." = BEBAS
# BARIS PERTAMA = y 0, HURUF PERTAMA = x 0. UBAH HURUFNYA UNTUK MENGGESER RINTANGAN
const MAPS: Dictionary = {
	"E1": {
		"name": "Ashford Road",
		"texture": preload("res://assets/art/maps/map_ashford_road_01.png"),
		"rows": [
			"##################",
			"##################",
			"##################",
			"######......######",
			"###..##...########",
			"###..###....######",
			"####..#....#######",
			"#####......#######",
			"#######.....######",
			"#######.....######",
			"#######....#######",
			"########...#######"]},
	"E2": {
		"name": "Fortress Ruins",
		"texture": preload("res://assets/art/maps/map_fortress_ruins_01.png"),
		"rows": [
			"##################",
			"##################",
			"########..########",
			"######.........###",
			"######......#...##",
			"######..##..#...##",
			"###.....##....####",
			"###.#.#....#######",
			"###..#........####",
			"###.##.....#######",
			"########..########",
			"########..########"]},
	"E3": {
		"name": "Ashford Tower",
		"texture": preload("res://assets/art/maps/map_ashford_tower_01.png"),
		"rows": [
			"##################",
			"#######....#######",
			"#######....#######",
			"####...#..#...####",
			"####...........###",
			"###..........#####",
			"###..........#####",
			"###............###",
			"####...........###",
			"#####........#####",
			"#####..#..##.#####",
			"########..########"]}
}
const MAP_GRID_COLOR: Color = Color(1.0, 1.0, 1.0, 0.16)

# HUD (TOMBOL & PANEL ADA DI combat_hud.gd)

const CombatHud = preload("res://scripts/main/combat_hud.gd")
const Sfx = preload("res://scripts/main/sfx.gd")
const EnemyDatabase = preload("res://scripts/data/enemy_database.gd")
const Dice = preload("res://scripts/systems/dice.gd")
const StatBuilder = preload("res://scripts/systems/stat_builder.gd")
const AdventureData = preload("res://scripts/data/adventure_database.gd")
const SpellData = preload("res://scripts/data/spell_database.gd")
const ItemDatabase = preload("res://scripts/data/item_database.gd")
const AllyDatabase = preload("res://scripts/data/ally_database.gd")

# TOKEN NPC PEMBANTU (T-092). "radius" Vector2 KARENA POTRET MAREN TIDAK PERSEGI
const ALLY_TOKENS: Dictionary = {
	"warden_maren": {
		"texture": preload("res://assets/art/characters/npcs/portrait_npc_warden_maren_01.png"),
		"center": Vector2(0.46, 0.21),
		"radius": Vector2(0.25, 0.167)},
	"keep_soldier": {
		"texture": preload("res://assets/art/characters/npcs/token_human_keep_soldier_01.png"),
		"center": Vector2(0.5, 0.35),
		"radius": Vector2(0.31, 0.31)}}
const ALLY_RING_COLOR: Color = Color(0.3, 0.85, 0.4)

# TOKEN PEMAIN DARI POTRET TERPILIH (T-096). DAFTAR POTRET MILIK character_select (HANYA DIBACA)
const CharacterSelect = preload("res://scripts/main/character_select.gd")
const PLAYER_CROP: float = 0.28 # setengah lebar potongan (kepala + bahu), sama dengan layar pilih
const PLAYER_RING_COLOR: Color = Color(0.35, 0.6, 1.0)
var player_art: Dictionary = {} # kosong = token gambar lama

# SAVING THROW MUSUH (SRD). DEX MEMAKAI dex_mod DARI enemy_database
const ENEMY_SAVES: Dictionary = {
	"goblin_scout": {"str": -1, "wis": -1, "con": 0},
	"goblin_archer": {"str": -1, "wis": -1, "con": 0},
	"goblin_boss": {"str": 0, "wis": -1, "con": 0},
	"skeleton_archer": {"str": 0, "wis": -1, "con": 2},
	"skeleton_warrior": {"str": 0, "wis": -1, "con": 2}
}
const BLESS_ROUNDS: int = 10
const MENU_ACTIONS: int = 5
const MENU_SLOTS: int = 4 # TOMBOL SUBMENU YANG MUAT DI LAYAR 720

# TOKEN MUSUH. "center" DAN "radius" = AREA KEPALA PADA GAMBAR (UV 0..1) YANG DIPOTONG BULAT
const ENEMY_TOKENS: Dictionary = {
	"goblin": {
		"texture": preload("res://assets/art/enemies/token_goblin_scout_01.png"),
		"center": Vector2(0.53, 0.42),
		"radius": 0.39},
	"skeleton": {
		"texture": preload("res://assets/art/enemies/token_skeleton_warrior_01.png"),
		"center": Vector2(0.53, 0.38),
		"radius": 0.36},
	"goblin_boss": {
		"texture": preload("res://assets/art/enemies/token_goblin_boss_01.png"),
		"center": Vector2(0.5, 0.39),
		"radius": 0.36},
	"goblin_archer": {
		"texture": preload("res://assets/art/enemies/token_goblin_archer_01.png"),
		"center": Vector2(0.5, 0.4),
		"radius": 0.36},
	"skeleton_archer": {
		"texture": preload("res://assets/art/enemies/token_skeleton_archer_01.png"),
		"center": Vector2(0.5, 0.4),
		"radius": 0.36}}
const ENEMY_TOKEN_RADIUS: float = 25.0

# MUSUH YANG BISA DISENGAGE SEBAGAI BONUS ACTION (NIMBLE ESCAPE, SRD GOBLIN)
const NIMBLE_ESCAPE_IDS: Array[String] = ["goblin_scout", "goblin_boss"]

# MULTIATTACK: GOBLIN BOSS SRD 5.2.1 = 2 SERANGAN
const ATTACKS_PER_TURN: Dictionary = {"goblin_boss": 2}

# ALUR ADVENTURE (T-072). DAFTAR MUSUH DARI AdventureData, POSISI DIATUR DI SINI
const ADVENTURE_ID: String = "ashford_lantern"
const ENCOUNTER_SETUP: Dictionary = {
	"E1": {"player": Vector2i(8, 11), "enemies": [Vector2i(9, 4)]},
	"E2": {"player": Vector2i(3, 6), "enemies": [Vector2i(11, 4), Vector2i(15, 4), Vector2i(12, 8)],
		"allies": [Vector2i(3, 7)]},
	"E3": {"player": Vector2i(3, 6), "enemies": [Vector2i(11, 5), Vector2i(13, 3)],
		"allies": [Vector2i(3, 7)]}
}
# KHUSUS UJI COBA: ISI "E1" / "E2" / "E3" LALU JALANKAN main.tscn (F6). KOSONGKAN SEBELUM COMMIT
const DEBUG_SCENE_ID: String = ""

const GOBLIN_START: Vector2i = Vector2i(11, 4)
const ARCHER_START: Vector2i = Vector2i(15, 4)


# ==================================================
# 2. STATE (VARIABEL)
# ==================================================

# POSISI KARAKTER

# GAMBAR MAP ENCOUNTER SAAT INI; null = LANTAI KOTAK-KOTAK LAMA
var map_texture: Texture2D = null
var map_name: String = MAP_NAME

var player_grid_position: Vector2i = Vector2i(3, 5)
var player_pixel_position: Vector2 = Vector2.ZERO

# PAN PETA (GESER DENGAN JARI / MOUSE)

var press_active: bool = false
var press_position: Vector2 = Vector2.ZERO
var is_dragging: bool = false

# ZOOM DUA JARI

var touches: Dictionary = {} # index jari -> posisi layar
var pinch_used: bool = false # true = sentuhan ini bukan tap / pan satu jari

# DAFTAR MUSUH (ANGKA DARI enemy_database.gd, POSISI AWAL DARI SINI)

var enemies: Array[Dictionary] = [
	create_enemy("goblin_scout", GOBLIN_START),
	create_enemy("skeleton_archer", ARCHER_START)]

# NPC PEMBANTU (T-092): BERGERAK DAN MENYERANG SENDIRI. HP 0 = KELUAR DARI COMBAT

var allies: Array[Dictionary] = []
var acting_ally: Dictionary = {} # NPC yang sedang bergiliran; kosong = bukan giliran NPC

# ALUR GILIRAN

var current_turn_phase: String = PHASE_PLAYER
var current_turn_number: int = 1
var movement_remaining: int = 0
# TOTAL GERAK GILIRAN INI (NAIK SAAT DASH), UNTUK TULISAN "Moves left"
var movement_budget: int = 0
# OPPORTUNITY ATTACK: 1 REACTION, KEMBALI DI AWAL GILIRAN SENDIRI
var player_reaction_used: bool = false
var player_disengaged: bool = false
var player_attack_used: bool = false

# SECOND WIND: 1x PER COMBAT (BELUM ADA SISTEM REST; RESTART MEMUAT ULANG SCENE)

var second_wind_used: bool = false

var dice: Dice = Dice.new()

# INITIATIVE PEMAIN (MUSUH MENYIMPAN MILIKNYA DI enemy["initiative"])

var player_initiative: int = 0
var player_initiative_die: int = 0 # angka d20 tanpa bonus, untuk dadu
var player_dex_mod: int = 0

# DADU d20 (T-116): HANYA UNTUK LEMPARAN PEMAIN. true SELAMA DADU TAMPIL
var dice_rolling: bool = false
# KHUSUS UJI: TES HEADLESS MELEWATI DADU; true = TETAP TAMPILKAN
static var dice_in_headless: bool = false

# KHUSUS TES: PEMAIN SELALU DULUAN

static var test_player_first: bool = false
var has_second_wind: bool = false
# DATA SCENE COMBAT YANG SEDANG DIMAINKAN; KOSONG = TANPA ADVENTURE (COMBAT LAMA)
var encounter: Dictionary = {}
var player_goes_first: bool = false
# true = NASKAH SEBELUM COMBAT MASIH TAMPIL
var story_active: bool = false
# ID ENCOUNTER YANG DIMASUKI DENGAN SECOND WIND SUDAH TERPAKAI (BELUM ADA REST)
static var wind_spent_entering: String = ""
# KONDISI PEMAIN SAAT MASUK COMBAT ADVENTURE, DIPULIHKAN OLEH RETRY (T-112)
static var entry_player_data: Dictionary = {}
static var entry_inventory: Array = []

# SPELL (T-075)
var spell_page: bool = false # true = menu ACTION menampilkan daftar spell
var spell_page_index: int = 0
var pending_spell: String = "" # spell yang menunggu CAST
var concentration: String = "" # "" | "bless" | "hunters_mark"
var bless_rounds: int = 0
var marked_enemy: Dictionary = {}
var support_target: Dictionary = {} # sasaran heal yang menunggu CAST; {} = diri sendiri
var blessed_allies: Array[Dictionary] = []
var shield_auto: bool = true
var rebuke_auto: bool = true
var shield_active: bool = false
var cast_bonus_spell: bool = false
var cast_leveled_action: bool = false
var bonus_action_used: bool = false

# FITUR CLASS (T-124, T-131, SRD 5.1 LEVEL 1-2). ANGKA DARI ability_database.gd
# Angka di bawah ini TIDAK ADA di database:
const TURN_UNDEAD_RANGE: int = 6 # 30 ft
const TURN_UNDEAD_ROUNDS: int = 10 # 1 menit
const PRESERVE_LIFE_RANGE: int = 6 # 30 ft
const PRESERVE_LIFE_PER_LEVEL: int = 5
const ARCHERY_BONUS: int = 2 # Fighting Style Ranger
const DEFENSE_AC_BONUS: int = 1 # Fighting Style Paladin
const REPELLING_BLAST_TILES: int = 2 # 10 ft
const SLOT_COST_SORCERY_POINTS: int = 2 # membuat slot level 1
# BENTUK WILD SHAPE, ANGKA SRD 5.1. Wolf, Boar, Panther = CR 1/4; Black Bear = CR 1/2, SRD baru mengizinkannya di level 4, dipasang
# di level 2 atas permintaan director. "face"/"crop" = posisi wajah di gambar token
const BEASTS: Dictionary = {
	"wolf": {"name": "Wolf", "hp": 11, "ac": 13, "movement": 8,
		"attacks": [{"name": "Bite", "bonus": 4, "damage": "2d4+2", "kind": "pierce", "prone_dc": 11}],
		"saves": {"str": 1, "dex": 2, "con": 1}, "pack_tactics": true,
		"ring": Color(0.75, 0.5, 0.25), "face": Vector2(0.56, 0.38), "crop": 0.34},
	"boar": {"name": "Boar", "hp": 11, "ac": 11, "movement": 8,
		"attacks": [{"name": "Tusk", "bonus": 3, "damage": "1d6+1", "kind": "slash"}],
		"saves": {"str": 1, "dex": 0, "con": 1},
		"charge": {"dc": 11, "extra": "1d6"}, "relentless": 7,
		"ring": Color(0.72, 0.35, 0.2), "face": Vector2(0.64, 0.55), "crop": 0.34},
	"panther": {"name": "Panther", "hp": 13, "ac": 12, "movement": 10,
		"attacks": [{"name": "Bite", "bonus": 4, "damage": "1d6+2", "kind": "pierce"}],
		"pounce": {"name": "Claw", "bonus": 4, "damage": "1d4+2", "kind": "slash", "prone_dc": 12},
		"saves": {"str": 2, "dex": 2, "con": 0},
		"ring": Color(0.55, 0.45, 0.85), "face": Vector2(0.64, 0.45), "crop": 0.31},
	"black_bear": {"name": "Bear", "hp": 19, "ac": 11, "movement": 8,
		"attacks": [
			{"name": "Bite", "bonus": 3, "damage": "1d6+2", "kind": "pierce"},
			{"name": "Claw", "bonus": 3, "damage": "2d4+2", "kind": "slash"}],
		"saves": {"str": 2, "dex": 0, "con": 2},
		"ring": Color(0.5, 0.35, 0.22), "face": Vector2(0.66, 0.41), "crop": 0.31}}
const CHARGE_TILES: int = 4 # 20 ft garis lurus (Charge / Pounce)
const BEAST_TOKEN_PATH: String = "res://assets/art/characters/forms/token_%s_druid_01.png"

# TK-006: TAMENG AC DI KIRI BAWAH TOKEN + BAR HP BENTUK BEAST
const AC_BADGE_OFFSET: Vector2 = Vector2(-21, 10)
const COLOR_BADGE_FILL: Color = Color("1f2725") # Panel Slate
const COLOR_BADGE_LINE: Color = Color("c9a867") # Antique Gold
const COLOR_BADGE_RAISED: Color = Color("5fbf7f") # Emerald, dicerahkan supaya terbaca
const COLOR_BADGE_TEXT: Color = Color("e8e0cc") # Parchment
const COLOR_BEAST_BAR: Color = Color(0.86, 0.55, 0.1) # amber
const TOKEN_FONT: Font = preload("res://assets/fonts/Alegreya-Bold.ttf")

# TK-006: TOKEN PEMAIN TEMBUS PANDANG SELAMA HIDDEN
const HIDDEN_ALPHA: float = 0.4
const HIDE_FADE_TIME: float = 0.35

# NPC PEMBANTU: SRD 30 ft = 6 tile (ally_database.gd masih menulis 3)
const ALLY_MOVEMENT: int = 6
var class_features: Dictionary = {} # id -> record ability_database
var reckless: bool = false
var action_surge_used: bool = false
var channel_used: bool = false
var wild_shape_used: int = 0
var beast_hp: int = 0 # > 0 = sedang berbentuk beast
var beast_id: String = "" # bentuk terakhir; tetap terisi sesudah kembali (untuk animasi)
var beast_hp_pending: int = 0 # bar beast belum turun sampai serangan sampai
var beast_absorbed_last: int = 0 # damage yang ditahan beast pada serangan terakhir
var beast_art: Dictionary = {} # id -> token; kosong = file tidak ada
var beast_page: bool = false # true = menu ACTION menampilkan pilihan bentuk
var active_attack: Dictionary = {} # serangan beast yang sedang dilempar
var move_origin: Vector2i = Vector2i.ZERO # awal gerak terakhir (Charge / Pounce)
var relentless_used: bool = false
var berry_prompt: int = 0 # > 0 = popup jumlah berry terbuka
var player_token_alpha: float = 1.0
var ki_spent: int = 0
var dodging: bool = false
var is_hiding: bool = false
var sorcery_spent: int = 0
var smite_auto: bool = true
var action_page_index: int = 0
var bonus_page_index: int = 0
var raging: bool = false
var rage_rounds: int = 0
var rage_uses_spent: int = 0
var attacked_since_last_turn: bool = false
var damaged_since_last_turn: bool = false
var weapon_attack_action_used: bool = false # syarat Martial Arts
# RAGE TERPAKAI YANG DIBAWA KE COMBAT BERIKUTNYA (BELUM MASUK FILE SAVE)
static var rage_spent_entering: int = 0
static var rage_entering_id: String = ""

# ANIMASI (T-129): HANYA TAMPILAN. TIDAK PERNAH DI-await, JADI ATURAN, GILIRAN,
# DAN TES TIDAK MENUNGGUNYA. "delay" = waktu tempuh sebelum efek kena muncul
const LUNGE_DISTANCE: float = 24.0
const LUNGE_OUT_TIME: float = 0.09
const LUNGE_BACK_TIME: float = 0.13
const PROJECTILE_SPEED: float = 1400.0 # piksel per detik
const SHAKE_STRENGTH: float = 9.0
const SHAKE_TIME: float = 0.28
const DEATH_FADE_TIME: float = 0.6
const COLOR_ARROW: Color = Color(0.93, 0.86, 0.66)
const SPELL_COLORS: Dictionary = {
	"fire_bolt": Color(1.0, 0.5, 0.15), "produce_flame": Color(1.0, 0.5, 0.15),
	"burning_hands": Color(1.0, 0.5, 0.15), "hellish_rebuke": Color(1.0, 0.3, 0.15),
	"ray_of_frost": Color(0.55, 0.85, 1.0), "thunderwave": Color(0.6, 0.7, 1.0),
	"sacred_flame": Color(1.0, 0.92, 0.55), "guiding_bolt": Color(1.0, 0.92, 0.55),
	"vicious_mockery": Color(0.9, 0.45, 0.9)}
const COLOR_SPELL: Color = Color(0.65, 0.55, 1.0)

# EFEK KENA PER SENJATA (T-134): "slash", "pierce", "blunt", "arrow", "magic"
const WEAPON_HIT_KIND: Dictionary = {
	"greataxe": "slash", "greatsword": "slash", "battleaxe": "slash",
	"longsword": "slash", "scimitar": "slash",
	"rapier": "pierce", "shortsword": "pierce",
	"greatclub": "blunt", "quarterstaff": "blunt", "warhammer": "blunt", "mace": "blunt",
	"longbow": "arrow", "shortbow": "arrow", "light_crossbow": "arrow"}
const UNIT_HIT_KIND: Dictionary = {
	"goblin_scout": "slash", "goblin_boss": "slash", "goblin_archer": "arrow",
	"skeleton_warrior": "pierce", "skeleton_archer": "arrow",
	"warden_maren": "slash", "keep_soldier": "pierce"}
const IMPACT_TIME: float = 0.4
const ARROW_STUCK_TIME: float = 1.1
var player_hp_pending: int = 0 # HP bar belum turun sampai serangan sampai
var player_anim_offset: Vector2 = Vector2.ZERO
var player_token_hidden: bool = false # true = sedang / sudah memudar karena tumbang

# JEJAK KAKI (T-131): HANYA TAMPILAN, DIHAPUS SAAT FASE BERGANTI
const FOOTPRINT_PLAYER: Color = Color(0.45, 0.72, 1.0)
const FOOTPRINT_ALLY: Color = Color(0.4, 0.95, 0.55)
const FOOTPRINT_ENEMY: Color = Color(1.0, 0.45, 0.38)
var footprints: Array[Dictionary] = []
var destination_ghost: Node2D = null # bayangan token di petak tujuan

# STATE PERINTAH PEMAIN (SATU-SATUNYA SUMBER KEBENARAN UNTUK "SEDANG APA PEMAIN")
# Hanya bermakna saat current_turn_phase == PHASE_PLAYER; di fase lain = IDLE.
#
#   IDLE ............ tidak ada yang terpilih
#   MOVE_SELECT ..... pemain terpilih; tap tile = pilih tujuan, tap musuh = serang
#   ACTION_MENU ..... submenu ACTION terbuka
#   BONUS_MENU ...... submenu BONUS ACTION terbuka
#   CONFIRM_ATTACK .. popup konfirmasi serang
#   CONFIRM_END_TURN  popup konfirmasi akhiri giliran
#   MOVING .......... token sedang berjalan (semua input dikunci)

enum CmdState {
	IDLE,
	MOVE_SELECT,
	ACTION_MENU,
	BONUS_MENU,
	CONFIRM_ATTACK,
	CONFIRM_END_TURN,
	MOVING }

var cmd_state: CmdState = CmdState.IDLE

# PANEL STATUS MUSUH (HANYA INFO TAMPILAN, BUKAN BAGIAN DARI STATE PERINTAH)

var enemy_status_visible: bool = false

# MUSUH YANG SEDANG DIPILIH (KARTU INFO DAN TARGET SERANGAN)

var selected_enemy_index: int = 0

# MUSUH YANG SEDANG BERGILIRAN (DIPAKAI TOMBOL CENTER)

var acting_enemy_index: int = 0

# PREVIEW GERAKAN

var selected_destination: Vector2i = Vector2i(-1, -1)
var proposed_path: Array[Vector2i] = []
var movement_distance: int = 0

# PESAN & LAYAR HASIL

var combat_message: String = "Combat Ready"
var result_layer: CanvasLayer = null

# HUD

var hud: CombatHud = null
var sfx: Sfx = null

# ==================================================
# 3. INISIALISASI
# ==================================================

func _ready() -> void:

	load_encounter()

	player_pixel_position = grid_to_pixel(
		player_grid_position)

	# NODE HUD LAMA (CombatUI) SUDAH TIDAK DIPAKAI - SEMBUNYIKAN
	# (BOLEH DIHAPUS DARI SCENE; KODE INI AMAN JIKA NODE-NYA TIDAK ADA)

	var old_ui: CanvasLayer = get_node_or_null("CombatUI")

	if old_ui != null:
		old_ui.visible = false

	# HUD BARU (NODE CONTROL, DIBANGUN LEWAT KODE)

	sfx = Sfx.new()
	add_child(sfx)

	hud = CombatHud.new()
	add_child(hud)
	hud.command_pressed.connect(_on_hud_command)

	print("================================")
	print("MYTHWEAVER - COMBAT SCENE")
	print("================================")

	get_viewport().size_changed.connect(focus_on_player)

	# ANDROID BACK SAAT COMBAT TIDAK MENUTUP GAME (LIHAT _notification)

	get_tree().quit_on_go_back = false

	# GAMBAR TOKEN 512 px DIKECILKAN: MIPMAP MENCEGAH BINTIK-BINTIK

	texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS

	load_player_art()

	# DARI ability_database (HANYA FIGHTER / WARRIOR YANG PUNYA)

	for record in GameManager.get_ability_metadata(GameManager.selected_class):
		class_features[record.get("id", "")] = record
		if record.get("id", "") == "second_wind":
			has_second_wind = true

	roll_initiative()

	if not encounter.is_empty() and not encounter.get("lines", []).is_empty():
		show_story(encounter["lines"])
	else:
		start_combat()



# PENANDA AWAL ENCOUNTER (T-148). HANYA TAMPILAN: TIDAK PERNAH DI-AWAIT
# DAN TIDAK MENAHAN SENTUHAN.
func show_combat_banner() -> void:

	var layer := CanvasLayer.new()
	layer.name = "CombatBanner"
	layer.layer = 20
	add_child(layer)

	var band := ColorRect.new()
	band.color = Color(0.20, 0.05, 0.04, 0.92)
	band.mouse_filter = Control.MOUSE_FILTER_IGNORE
	layer.add_child(band)
	band.set_anchors_and_offsets_preset(Control.PRESET_HCENTER_WIDE)
	band.anchor_left = 0.0
	band.anchor_right = 1.0
	band.offset_left = 0.0
	band.offset_right = 0.0
	band.offset_top = -80.0
	band.offset_bottom = 80.0

	var text := Label.new()
	text.text = "%s\n%s" % [tr("COMBAT!"), tr(map_name)]
	text.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	text.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	text.mouse_filter = Control.MOUSE_FILTER_IGNORE
	text.add_theme_font_override("font", preload("res://assets/fonts/Cinzel-Bold.ttf"))
	text.add_theme_font_size_override("font_size", 44)
	text.add_theme_color_override("font_color", Color("f2cf7a"))
	band.add_child(text)
	text.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	band.modulate.a = 0.0
	var tween := layer.create_tween()
	tween.tween_property(band, "modulate:a", 1.0, 0.2)
	tween.tween_interval(1.1)
	tween.tween_property(band, "modulate:a", 0.0, 0.3)
	tween.tween_callback(layer.queue_free)



# MUSUH, POSISI AWAL, DAN HASIL SKILL CHECK UNTUK SCENE COMBAT SAAT INI
func load_encounter() -> void:

	if DEBUG_SCENE_ID != "":
		GameManager.adventure_scene_id = DEBUG_SCENE_ID

	var id: String = GameManager.adventure_scene_id
	var data: Dictionary = AdventureData.SCENES[ADVENTURE_ID].get(id, {})

	if data.get("type", "") != "combat":
		return

	encounter = data
	player_goes_first = GameManager.player_first
	second_wind_used = wind_spent_entering == id
	rage_uses_spent = rage_spent_entering if rage_entering_id == id else 0
	entry_player_data = GameManager.player_data.duplicate(true)
	entry_inventory = GameManager.inventory.duplicate(true)

	load_map(id)

	var setup: Dictionary = ENCOUNTER_SETUP[id]
	player_grid_position = setup["player"]
	enemies.clear()

	# PERCEPTION BERHASIL BISA MEMAKAI DAFTAR MUSUH YANG LEBIH SEDIKIT (E2)
	var enemy_ids: Array = data["enemies"]
	if player_goes_first:
		enemy_ids = data.get("enemies_player_first", enemy_ids)

	for i in range(enemy_ids.size()):
		enemies.append(create_enemy(enemy_ids[i], setup["enemies"][i]))

	allies.clear()
	var ally_ids: Array = data.get("allies", [])

	for i in range(ally_ids.size()):
		allies.append(create_ally(ally_ids[i], setup["allies"][i]))


# GAMBAR DAN RINTANGAN DARI MAPS; ENCOUNTER TANPA MAP MEMAKAI DEFAULT
func load_map(id: String) -> void:

	if not MAPS.has(id):
		return

	var map: Dictionary = MAPS[id]
	map_texture = map["texture"]
	map_name = map["name"]
	BLOCKED_TILES = []
	WATER_TILES = []

	for y in range(GRID_HEIGHT):
		for x in range(GRID_WIDTH):
			if map["rows"][y][x] == "#":
				BLOCKED_TILES.append(Vector2i(x, y))


# NASKAH SEBELUM COMBAT (E3: BOSS_00, BOSS_01). COMBAT MULAI SETELAH CONTINUE
func show_story(line_ids: Array) -> void:

	story_active = true

	var layer: CanvasLayer = CanvasLayer.new()
	layer.layer = 100
	add_child(layer)

	var box: VBoxContainer = make_overlay(layer)

	for line_id in line_ids:
		var line: Dictionary = AdventureData.LINES[line_id]
		var text: String = tr(line["text"])
		if str(line["speaker"]) != "":
			text = "%s: %s" % [line["speaker"], text]
		box.add_child(make_overlay_text(text))

	var button: Button = add_overlay_button(box, tr("CONTINUE"), func() -> void:
		layer.queue_free()
		story_active = false
		start_combat())
	button.grab_focus()


# LATAR GELAP + KOLOM DI TENGAH (DIPAKAI NASKAH DAN LAYAR HASIL)
func make_overlay(layer: CanvasLayer) -> VBoxContainer:

	var dim: ColorRect = ColorRect.new()
	dim.color = Color(0, 0, 0, 0.75)
	dim.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	dim.mouse_filter = Control.MOUSE_FILTER_STOP
	layer.add_child(dim)

	var center: CenterContainer = CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	layer.add_child(center)

	var box: VBoxContainer = VBoxContainer.new()
	box.add_theme_constant_override("separation", 16)
	center.add_child(box)

	return box


func make_overlay_text(text: String) -> Label:

	var label: Label = Label.new()
	label.text = text
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.custom_minimum_size = Vector2(900, 0)
	label.add_theme_font_size_override("font_size", 22)
	return label


func add_overlay_button(box: VBoxContainer, text: String, action: Callable) -> Button:

	var button: Button = Button.new()
	button.text = text
	button.custom_minimum_size = Vector2(280, 56)
	button.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	button.add_theme_font_size_override("font_size", 22)
	button.pressed.connect(action)
	box.add_child(button)
	return button


func _exit_tree() -> void:

	# getaran bisa terpotong pindah scene; viewport dipakai bersama
	get_viewport().canvas_transform = Transform2D.IDENTITY

	# KELUAR DARI COMBAT: LAYAR LAIN KEMBALI KE PERILAKU BACK BAWAAN

	get_tree().quit_on_go_back = true


func _notification(what: int) -> void:

	if what != NOTIFICATION_WM_GO_BACK_REQUEST:
		return

	# TOMBOL / GESTUR BACK = MUNDUR SATU LEVEL, HANYA SAAT GILIRAN PEMAIN
	# (go_back() SUDAH MENGABAIKAN STATE IDLE DAN MOVING)

	if current_turn_phase == PHASE_PLAYER and not story_active and not dice_rolling:
		go_back()


func _process(delta: float) -> void:

	if hud != null:
		hud.update_state(build_hud_state())

	sync_destination_ghost()
	update_hidden_fade(delta)


# TK-006: MEMUDAR SAAT HIDDEN, KEMBALI PENUH BEGITU TIDAK HIDDEN (APA PUN SEBABNYA)
func update_hidden_fade(delta: float) -> void:

	var target: float = HIDDEN_ALPHA if is_hiding else 1.0

	if player_token_alpha == target:
		return

	player_token_alpha = move_toward(
		player_token_alpha, target, delta * (1.0 - HIDDEN_ALPHA) / HIDE_FADE_TIME)
	queue_redraw()


# ==================================================
# 4. ALUR GILIRAN (PEMAIN -> MUSUH -> PEMAIN)
# ==================================================

# KAMERA SEDERHANA: PETA (Node2D) YANG DIGESER

# BATAS GESER: PETAK MANA PUN (TERMASUK DI TEPI PETA) BISA SAMPAI TENGAH LAYAR (T-134)
func clamp_pan(target: Vector2) -> Vector2:

	var center: Vector2 = get_viewport_rect().size * 0.5
	var map_size: Vector2 = Vector2(GRID_WIDTH, GRID_HEIGHT) * TILE_SIZE * scale.x
	var half_tile: float = TILE_SIZE * scale.x * 0.5
	var result: Vector2 = target

	for axis in range(2):
		result[axis] = clampf(
			target[axis],
			center[axis] - map_size[axis] + half_tile,
			center[axis] - half_tile)

	return result.floor()


func focus_on(world_position: Vector2) -> void:

	position = clamp_pan(get_viewport_rect().size * 0.5 - world_position * scale.x)
	queue_redraw()


func focus_on_player() -> void:

	focus_on(player_pixel_position)


# ZOOM: TITIK PETA DI BAWAH KURSOR / TENGAH JARI TETAP DI TEMPATNYA

func zoom_at(screen_point: Vector2, new_zoom: float) -> void:

	var zoom: float = clampf(new_zoom, ZOOM_MIN, ZOOM_MAX)
	var map_point: Vector2 = (screen_point - position) / scale.x

	scale = Vector2(zoom, zoom)
	position = clamp_pan(screen_point - map_point * zoom)
	queue_redraw()


func handle_pinch(event: InputEventScreenDrag) -> void:

	if not touches.has(event.index):
		return

	if touches.size() != 2:
		touches[event.index] = event.position
		return

	var keys: Array = touches.keys()
	var old_a: Vector2 = touches[keys[0]]
	var old_b: Vector2 = touches[keys[1]]

	touches[event.index] = event.position

	var new_a: Vector2 = touches[keys[0]]
	var new_b: Vector2 = touches[keys[1]]
	var old_distance: float = old_a.distance_to(old_b)

	if old_distance < 1.0:
		return

	var old_middle: Vector2 = (old_a + old_b) * 0.5
	var new_middle: Vector2 = (new_a + new_b) * 0.5

	zoom_at(old_middle, scale.x * new_a.distance_to(new_b) / old_distance)
	position = clamp_pan(position + new_middle - old_middle)
	queue_redraw()


func get_player_movement_max() -> int:
	if beast_hp > 0:
		return int(BEASTS[beast_id]["movement"])

	var movement: int = GameManager.get_player_stat("movement")

	# level_up_to() belum menambah gerak, jadi Unarmored Movement ditambah di sini
	if has_feature("unarmored_movement"):
		movement += int(feature_value("unarmored_movement", "speed_bonus_tiles", 0))

	return maxi(movement, 1)


func get_player_movement_limit() -> int:
	return movement_remaining


func end_player_turn() -> void:

	if current_turn_phase != PHASE_PLAYER:
		return

	if cmd_state == CmdState.MOVING:
		return

	# BERSIHKAN SEMUA SELEKSI (TOKEN, PANEL STATUS, PREVIEW) SAAT GILIRAN BERAKHIR

	clear_all_selection()
	clear_footprints()

	# MUSUH SETELAH PEMAIN, LALU RONDE BARU: MUSUH SEBELUM PEMAIN

	var summaries: Array[String] = []

	if update_rage_at_turn_end():
		summaries.append(tr("Your rage ends"))
		combat_message = tr("Your rage ends")

	if not await run_unit_turns(get_units_in_order(false), summaries):
		return

	current_turn_number += 1

	if not await run_unit_turns(get_units_in_order(true), summaries):
		return

	var turn_message: String = "Your turn begins!"

	if not summaries.is_empty():
		turn_message = " | ".join(summaries)

	begin_player_turn(turn_message)


# AWAL COMBAT: MUSUH BERINITIATIVE LEBIH TINGGI BERGILIRAN DULU

func start_combat() -> void:

	show_combat_banner()

	await show_initiative_dice()

	var message: String = describe_initiative()
	print(message)

	var first: Array[Dictionary] = get_units_in_order(true)

	if first.is_empty():
		begin_player_turn(message)
		return

	combat_message = message
	var summaries: Array[String] = []

	if not await run_unit_turns(first, summaries):
		return

	begin_player_turn(" | ".join(summaries) if not summaries.is_empty() else message)


# DADU INITIATIVE PEMAIN LALU NPC (T-116). MUSUH TANPA DADU.
# PANEL PESAN MENYEBUT SIAPA YANG SEDANG MELEMPAR
func show_initiative_dice() -> void:

	combat_message = "Initiative: YOU %d" % player_initiative
	await show_player_die(player_initiative_die)

	for ally in allies:
		combat_message = "Initiative: %s %d" % [ally["name"], ally["initiative"]]
		await show_player_die(ally["initiative_die"])


# GILIRAN MUSUH DAN NPC SESUAI INITIATIVE. false = COMBAT SELESAI

func run_unit_turns(list: Array[Dictionary], summaries: Array[String]) -> bool:

	if list.is_empty():
		return true

	current_turn_phase = PHASE_ENEMY

	# UNIT AKTIF SELAMA JEDA = UNIT HIDUP PERTAMA YANG AKAN BERGILIRAN

	for unit in list:
		if int(unit["hp"]) > 0:
			set_acting_unit(unit)
			break

	print("================================")
	print("ENEMY / ALLY TURN")
	print("ROUND: ", current_turn_number)
	print("================================")

	queue_redraw()

	await get_tree().create_timer(ENEMY_TURN_DELAY).timeout

	for unit in list:

		if int(unit["hp"]) <= 0:
			continue

		set_acting_unit(unit)
		var result: String = ""

		if is_ally(unit):
			result = await ally_take_turn(unit)
		else:
			result = await enemy_take_turn(unit)

		if result != "":
			summaries.append(result)

		# MUSUH TERAKHIR MATI (OPPORTUNITY ATTACK ATAU SERANGAN NPC)
		if get_living_enemy_count() == 0:
			combat_message = result
			acting_ally = {}
			end_combat(PHASE_VICTORY)
			return false

		if GameManager.get_player_stat("hp") <= 0:
			combat_message = "YOU HAVE FALLEN..."
			print("PLAYER DEFEATED")
			acting_ally = {}
			end_combat(PHASE_DEFEAT)
			return false

	acting_ally = {}
	return true


func set_acting_unit(unit: Dictionary) -> void:

	if is_ally(unit):
		acting_ally = unit
	else:
		acting_ally = {}
		acting_enemy_index = find_enemy_index(unit)


func begin_player_turn(message: String) -> void:

	current_turn_phase = PHASE_PLAYER
	player_attack_used = false
	weapon_attack_action_used = false
	reckless = false
	dodging = false
	clear_footprints()
	player_reaction_used = false
	player_disengaged = false
	start_turn_spell_effects()

	movement_remaining = get_player_movement_max()
	movement_budget = movement_remaining
	move_origin = player_grid_position

	# BERSIHKAN SISA SELEKSI / MENU / PREVIEW DARI GILIRAN SEBELUMNYA

	clear_all_selection()

	# PEMAIN OTOMATIS TERPILIH DI AWAL GILIRANNYA

	if AUTO_SELECT_ON_TURN_START:
		change_state(CmdState.MOVE_SELECT)

	combat_message = message
	focus_on_player()

	print("================================")
	print("PLAYER TURN")
	print("TURN: ", current_turn_number)
	print("================================")

	queue_redraw()


# ==================================================
# 5. GILIRAN MUSUH
# ==================================================

# INITIATIVE (T-027 BAGIAN 5): d20 + MOD DEX, SEKALI DI AWAL COMBAT.
# MUSUH SEJENIS BERBAGI SATU LEMPARAN

func roll_initiative() -> void:

	# DARI GameManager BILA SUDAH DISEDIAKAN; SEKARANG DIHITUNG DARI CLASS + RACE

	var player_data: Dictionary = GameManager.get_player_data()

	if player_data.has("dex_mod"):
		player_dex_mod = int(player_data["dex_mod"])
	else:
		player_dex_mod = int(StatBuilder.build(
			GameManager.selected_class,
			GameManager.selected_race)["modifiers"]["dex"])

	var player_roll: Dictionary = dice.roll(1, 20, player_dex_mod)
	player_initiative = player_roll["total"]

	# JACK OF ALL TRADES (BARD 2): +1/2 PROFICIENCY KE CEK TANPA PROFICIENCY
	if has_feature("jack_of_all_trades"):
		player_initiative += int(StatBuilder.proficiency_bonus(feature_level()) / 2.0)
	player_initiative_die = player_roll["rolls"][0]

	var shared: Dictionary = {}

	for enemy in enemies:

		if not shared.has(enemy["id"]):
			shared[enemy["id"]] = dice.roll(1, 20, int(enemy["dex_mod"]))["total"]

		enemy["initiative"] = shared[enemy["id"]]

	for ally in allies:
		var ally_roll: Dictionary = dice.roll(1, 20, int(ally["dex_mod"]))
		ally["initiative"] = ally_roll["total"]
		ally["initiative_die"] = ally_roll["rolls"][0]


# SERI: MOD DEX LEBIH TINGGI DULU; MASIH SERI, PEMAIN DULU

func goes_before_player(enemy: Dictionary) -> bool:

	if test_player_first or player_goes_first:
		return false

	var initiative: int = int(enemy.get("initiative", 0))

	if initiative != player_initiative:
		return initiative > player_initiative

	return int(enemy.get("dex_mod", 0)) > player_dex_mod


# SEMUA MUSUH DAN NPC DARI INITIATIVE TERTINGGI; SERI = URUTAN DAFTAR (MUSUH DULU)

func get_sorted_units() -> Array[Dictionary]:

	var sorted: Array[Dictionary] = []

	for enemy in enemies + allies:

		var at: int = sorted.size()

		while at > 0:
			var other: Dictionary = sorted[at - 1]
			var mine: Array = [int(enemy.get("initiative", 0)), int(enemy.get("dex_mod", 0))]
			var theirs: Array = [int(other.get("initiative", 0)), int(other.get("dex_mod", 0))]

			if not (mine[0] > theirs[0] or (mine[0] == theirs[0] and mine[1] > theirs[1])):
				break

			at -= 1

		sorted.insert(at, enemy)

	return sorted


func get_units_in_order(before_player: bool) -> Array[Dictionary]:

	var result: Array[Dictionary] = []

	for enemy in get_sorted_units():
		if goes_before_player(enemy) == before_player:
			result.append(enemy)

	return result


# INDEKS DI enemies BERDASARKAN OBJEKNYA (DUA GOBLIN BISA BERISI SAMA)

func find_enemy_index(enemy: Dictionary) -> int:

	for i in range(enemies.size()):
		if is_same(enemies[i], enemy):
			return i

	return -1


func describe_initiative() -> String:

	var parts: Array[String] = []

	for unit in get_turn_order():
		parts.append("%s %d" % [unit["name"], unit["initiative"]])

	return "Initiative: " + ", ".join(parts)


# DATA UNTUK HUD (CHIP MENYUSUL): HANYA UNIT HIDUP, SESUAI URUTAN

func get_turn_order() -> Array[Dictionary]:

	var player_entry: Dictionary = {
		"id": "player",
		"name": GameManager.selected_class,
		"side": "player",
		"initiative": player_initiative,
		"active": current_turn_phase == PHASE_PLAYER}

	var order: Array[Dictionary] = []
	var player_added: bool = false

	for unit in get_sorted_units():

		if not player_added and not goes_before_player(unit):
			order.append(player_entry)
			player_added = true

		if int(unit["hp"]) <= 0:
			continue

		var ally: bool = is_ally(unit)
		var index: int = find_ally_index(unit) if ally else find_enemy_index(unit)
		var active: bool = (
			is_same(acting_ally, unit) if ally
			else acting_ally.is_empty() and index == acting_enemy_index)

		order.append({
			"id": "%s#%d" % ["ally" if ally else str(unit.get("id", "enemy")), index],
			"name": str(unit["name"]),
			"side": "ally" if ally else "enemy",
			"initiative": int(unit.get("initiative", 0)),
			"active": current_turn_phase == PHASE_ENEMY and active})

	if not player_added:
		order.append(player_entry)

	return order


# PEMBANTU DAFTAR MUSUH

# SALINAN, KARENA ISI CONST DATABASE TIDAK BISA DIUBAH

func create_enemy(id: String, tile: Vector2i) -> Dictionary:

	var enemy: Dictionary = EnemyDatabase.ENEMY_DATABASE[id].duplicate(true)
	enemy["id"] = id
	enemy["grid_position"] = tile
	# "goblin_scout" -> "goblin"; id yang punya gambar sendiri tetap utuh
	enemy["token"] = id if ENEMY_TOKENS.has(id) else id.get_slice("_", 0)
	return enemy


func create_ally(id: String, tile: Vector2i) -> Dictionary:

	var ally: Dictionary = AllyDatabase.ALLY_DATABASE[id].duplicate(true)
	ally["id"] = id
	ally["grid_position"] = tile
	ally["movement"] = ALLY_MOVEMENT
	return ally


func find_ally_index(ally: Dictionary) -> int:

	for i in range(allies.size()):
		if is_same(allies[i], ally):
			return i

	return -1


func is_ally(unit: Dictionary) -> bool:

	return find_ally_index(unit) != -1


# NPC HIDUP DI TILE INI, -1 JIKA TIDAK ADA (NPC TUMBANG HILANG DARI PETA)
func find_ally_at(tile: Vector2i) -> int:

	for i in range(allies.size()):
		if allies[i]["grid_position"] == tile and int(allies[i]["hp"]) > 0:
			return i

	return -1


# target KOSONG = PEMAIN
func target_tile(target: Dictionary) -> Vector2i:

	return player_grid_position if target.is_empty() else target["grid_position"]


static func tile_distance(a: Vector2i, b: Vector2i) -> int:

	return maxi(absi(a.x - b.x), absi(a.y - b.y))


func get_selected_enemy() -> Dictionary:

	return enemies[selected_enemy_index]


func get_living_enemy_count() -> int:

	var total: int = 0

	for enemy in enemies:
		if int(enemy["hp"]) > 0:
			total += 1

	return total


# MUSUH MATI HILANG DARI PETA. PENGECUALIAN: SAAT SEMUA SUDAH MATI,
# TETAP DIGAMBAR DI BAWAH LAYAR HASIL (SAMA SEPERTI PERILAKU LAMA)

func is_enemy_on_map(enemy: Dictionary) -> bool:

	return int(enemy["hp"]) > 0 or get_living_enemy_count() == 0


# INDEKS MUSUH DI TILE INI, -1 JIKA TIDAK ADA

func find_enemy_at(tile: Vector2i) -> int:

	for i in range(enemies.size()):
		if enemies[i]["grid_position"] == tile and is_enemy_on_map(enemies[i]):
			return i

	return -1


func get_distance_to_player(enemy: Dictionary) -> int:

	var tile: Vector2i = enemy["grid_position"]

	return maxi(
		absi(player_grid_position.x - tile.x),
		absi(player_grid_position.y - tile.y))


# LINE OF SIGHT: GARIS DARI TENGAH TILE KE TENGAH TILE.
# - MENEMBUS BAGIAN DALAM TILE BATU = TERHALANG
# - HANYA MENYENTUH SATU SUDUT BATU = TEMBUS
# - LEWAT CELAH DIAGONAL DI ANTARA DUA BATU = TERHALANG
# - AIR DAN UNIT TIDAK MENGHALANGI
# KOORDINAT DIKALI 2 AGAR SEMUA HITUNGAN BILANGAN BULAT (TANPA PEMBULATAN)

func has_line_of_sight(from: Vector2i, to: Vector2i) -> bool:

	var a: Vector2i = from * 2 + Vector2i.ONE
	var d: Vector2i = to * 2 + Vector2i.ONE - a

	for rock in BLOCKED_TILES:

		if line_crosses_tile(a, d, rock):
			return false

	if d.x == 0 or d.y == 0:
		return true

	# CELAH DIAGONAL: PERIKSA SETIAP TITIK SUDUT YANG TEPAT DILEWATI GARIS

	for x in range(mini(from.x, to.x) + 1, maxi(from.x, to.x) + 1):
		for y in range(mini(from.y, to.y) + 1, maxi(from.y, to.y) + 1):

			if (x * 2 - a.x) * d.y != (y * 2 - a.y) * d.x:
				continue

			var side_a: Vector2i = Vector2i(x, y - 1)
			var side_b: Vector2i = Vector2i(x - 1, y)

			if (d.x > 0) != (d.y > 0):
				side_a = Vector2i(x - 1, y - 1)
				side_b = Vector2i(x, y)

			if BLOCKED_TILES.has(side_a) and BLOCKED_TILES.has(side_b):
				return false

	return true


func line_crosses_tile(a: Vector2i, d: Vector2i, tile: Vector2i) -> bool:

	var low: Vector2i = tile * 2
	var high: Vector2i = low + Vector2i(2, 2)
	var b: Vector2i = a + d

	if maxi(a.x, b.x) <= low.x or mini(a.x, b.x) >= high.x:
		return false

	if maxi(a.y, b.y) <= low.y or mini(a.y, b.y) >= high.y:
		return false

	# KE-4 SUDUT HARUS ADA DI DUA SISI GARIS

	var has_left: bool = false
	var has_right: bool = false

	for corner in [low, high, Vector2i(low.x, high.y), Vector2i(high.x, low.y)]:

		var side: int = d.x * (corner.y - a.y) - d.y * (corner.x - a.x)

		if side > 0:
			has_left = true
		elif side < 0:
			has_right = true

	return has_left and has_right


# SERANGAN SENJATA (T-104). WIZARD / SORCERER / WARLOCK: player_data BERISI ANGKA CANTRIP,
# JADI SENJATANYA DIAMBIL DARI player_data["weapon"]; CANTRIP DIPAKAI LEWAT SPELLS
func feature_level() -> int:

	return GameManager.get_player_stat("level")


func has_feature(id: String) -> bool:

	return class_features.has(id) and feature_level() >= int(class_features[id]["level"])


# Angka dari ability_database; larik: indeks = level - 1
func feature_value(id: String, key: String, fallback: Variant) -> Variant:

	var value: Variant = class_features.get(id, {}).get(key, fallback)

	if value is Array:
		return value[clampi(feature_level() - 1, 0, value.size() - 1)]

	return value


func player_ac() -> int:

	if beast_hp > 0:
		return int(BEASTS[beast_id]["ac"])

	return player_base_ac()


# AC BENTUK ASLI TANPA EFEK SEMENTARA
func player_base_ac() -> int:

	var bonus: int = 0

	if GameManager.selected_class == "Paladin" and has_feature("fighting_style"):
		bonus = DEFENSE_AC_BONUS

	return GameManager.get_player_stat("ac") + bonus


# AC YANG BERLAKU SAAT INI (BENTUK BEAST + SHIELD), SESUAI BENTUK YANG SEDANG TERLIHAT
func player_shown_ac() -> int:

	var ac: int = int(BEASTS[beast_id]["ac"]) if shown_beast_hp() > 0 else player_base_ac()
	return ac + (5 if shield_active else 0)


func uses_cantrip() -> bool:

	var record: Dictionary = StatBuilder.class_record(GameManager.selected_class)
	return SpellData.SPELL_DATABASE.has(record.get("starting_equipment", {}).get("weapon_id", ""))


func weapon_attack_bonus() -> int:

	if beast_hp > 0:
		return int(current_attack()["bonus"])

	if (GameManager.selected_class == "Ranger" and has_feature("fighting_style")
			and is_player_ranged()):
		return GameManager.get_player_stat("attack_bonus") + ARCHERY_BONUS

	if uses_cantrip():
		return int(GameManager.player_data["weapon"]["attack_bonus"])
	return GameManager.get_player_stat("attack_bonus")


func weapon_damage_dice() -> String:

	if beast_hp > 0:
		return str(current_attack()["damage"])

	if uses_cantrip():
		return str(GameManager.player_data["weapon"]["damage"])
	return str(GameManager.player_data["damage"])


# JARAK SRD: TILE = FEET / 5
static func feet_to_tiles(feet: int) -> int:

	return int(feet / 5.0)


func weapon_range() -> int:

	if beast_hp > 0:
		return 1

	return feet_to_tiles(int(GameManager.player_data["weapon"]["range_ft"]))


# SENJATA JARAK JAUH BOLEH SAMPAI long_range_ft, DENGAN DISADVANTAGE (SRD)
func weapon_max_range() -> int:

	if beast_hp > 0:
		return 1

	return maxi(weapon_range(), feet_to_tiles(int(GameManager.player_data["weapon"]["long_range_ft"])))


func spell_range(id: String) -> int:

	return feet_to_tiles(int(SpellData.SPELL_DATABASE[id]["range_ft"]))


# SRD: SERANGAN JARAK JAUH DENGAN LAWAN DALAM 5 ft (1 TILE) = DISADVANTAGE

func is_player_ranged() -> bool:

	return beast_hp == 0 and GameManager.player_data["weapon"]["ranged"]


func is_enemy_adjacent_to_player() -> bool:

	for enemy in enemies:
		if int(enemy["hp"]) > 0 and get_distance_to_player(enemy) <= 1:
			return true

	return false


# SENJATA HEAVY UNTUK SMALL, SENJATA JARAK JAUH SAAT MUSUH MENEMPEL, ATAU TARGET
# DI LUAR JARAK NORMAL (TIDAK MENUMPUK)

func has_player_disadvantage(enemy: Dictionary = {}) -> bool:

	return (
		(beast_hp == 0 and GameManager.player_data["attack_disadvantage"])
		or (is_player_ranged() and is_enemy_adjacent_to_player())
		or (not enemy.is_empty() and get_distance_to_player(enemy) > weapon_range())
		or is_prone_far(enemy, player_grid_position))


func unit_can_hit(unit: Dictionary, tile: Vector2i) -> bool:

	return (
		tile_distance(unit["grid_position"], tile) <= int(unit.get("attack_range", 1))
		and has_line_of_sight(unit["grid_position"], tile))


func can_enemy_hit(enemy: Dictionary, target: Dictionary = {}) -> bool:

	return unit_can_hit(enemy, target_tile(target))


# JALUR KE TILE TEMBAK TERDEKAT. JIKA SAMA DEKAT, PILIH YANG LEBIH JAUH DARI TARGET

func find_firing_path(enemy: Dictionary, target: Dictionary = {}) -> Array[Vector2i]:

	var best_path: Array[Vector2i] = []
	var best_distance: int = 0
	var attack_range: int = int(enemy.get("attack_range", 1))
	var goal: Vector2i = target_tile(target)

	# SATU KALI BFS DARI MUSUH UNTUK SEMUA TILE KANDIDAT

	var came_from: Dictionary = build_came_from(enemy["grid_position"])

	for x in range(goal.x - attack_range, goal.x + attack_range + 1):
		for y in range(goal.y - attack_range, goal.y + attack_range + 1):

			var tile: Vector2i = Vector2i(x, y)

			# came_from HANYA BERISI TILE YANG BISA DILEWATI DAN TERJANGKAU
			# (PLUS TILE AWAL MUSUH SENDIRI, YANG JALURNYA KOSONG)

			if tile == goal or not came_from.has(tile):
				continue

			if not has_line_of_sight(tile, goal):
				continue

			var path: Array[Vector2i] = trace_path(came_from, enemy["grid_position"], tile)

			if path.is_empty():
				continue

			var distance: int = tile_distance(goal, tile)

			if (best_path.is_empty()
				or path.size() < best_path.size()
				or (path.size() == best_path.size() and distance > best_distance)):
				best_path = path
				best_distance = distance

	return best_path


# JALUR SAMPAI SEBELAH goal (TILE goal SENDIRI BOLEH TERISI UNIT)
func find_approach_path(start: Vector2i, goal: Vector2i) -> Array[Vector2i]:

	var path: Array[Vector2i] = trace_path(build_came_from(start, goal), start, goal)

	if not path.is_empty():
		path.pop_back()

	return path


# LAWAN MUSUH: PEMAIN ({}) DAN NPC HIDUP, DARI YANG TERDEKAT.
# SAMA DEKAT: YANG SUDAH BISA DISERANG DULU, LALU PEMAIN
func get_enemy_targets(enemy: Dictionary) -> Array[Dictionary]:

	var targets: Array[Dictionary] = [{}]

	for ally in allies:

		if int(ally["hp"]) <= 0:
			continue

		var at: int = 0

		while at < targets.size():
			var mine: int = tile_distance(enemy["grid_position"], ally["grid_position"])
			var theirs: int = tile_distance(enemy["grid_position"], target_tile(targets[at]))

			if mine < theirs or (mine == theirs
					and can_enemy_hit(enemy, ally) and not can_enemy_hit(enemy, targets[at])):
				break

			at += 1

		targets.insert(at, ally)

	return targets


# TARGET TERDEKAT YANG BISA DISERANG ATAU DIDATANGI
func choose_enemy_target(enemy: Dictionary) -> Dictionary:

	for target in get_enemy_targets(enemy):
		if (can_enemy_hit(enemy, target)
				or not find_approach_path(enemy["grid_position"], target_tile(target)).is_empty()):
			return target

	return {}


func is_opponent_adjacent(enemy: Dictionary) -> bool:

	if get_distance_to_player(enemy) <= 1:
		return true

	for ally in allies:
		if int(ally["hp"]) > 0 and tile_distance(enemy["grid_position"], ally["grid_position"]) <= 1:
			return true

	return false


# PILIHAN YANG SUDAH MATI DIPINDAH KE MUSUH HIDUP (UTAMAKAN YANG TERJANGKAU)

func select_living_enemy() -> void:

	if int(get_selected_enemy()["hp"]) > 0:
		return

	var player_range: int = weapon_max_range()

	for i in range(enemies.size()):

		if int(enemies[i]["hp"]) <= 0:
			continue

		if int(get_selected_enemy()["hp"]) <= 0:
			selected_enemy_index = i

		if get_distance_to_player(enemies[i]) <= player_range:
			selected_enemy_index = i
			return

func enemy_take_turn(enemy: Dictionary) -> String:

	var enemy_name: String = str(enemy["name"]).to_upper()
	var enemy_range: int = int(enemy.get("attack_range", 1))
	var enemy_speed: int = int(enemy.get("movement", 3))
	var summary: String = ""

	# MUSUH DENGAN JANGKAUAN > 1 = PEMANAH

	var is_ranged: bool = enemy_range > 1

	# AWAL GILIRAN MUSUH: REACTION KEMBALI, DISENGAGE HABIS
	enemy["reaction_used"] = false
	enemy["disengaged"] = false

	if enemy.get("slowed", false):
		enemy_speed = maxi(0, enemy_speed - 2)

	# TK-006: BANGUN DARI PRONE MEMAKAI SETENGAH GERAK (SRD)
	if enemy.get("prone", false):
		enemy["prone"] = false
		enemy_speed -= int(enemy_speed / 2.0)
		queue_redraw()

	enemy["turn_speed"] = enemy_speed

	var reaction_log: Array[String] = []

	# TURN UNDEAD: LARI, TANPA SERANGAN DAN TANPA REACTION, SAMPAI KENA DAMAGE
	if is_turned(enemy):
		enemy["turned_rounds"] = int(enemy["turned_rounds"]) - 1
		enemy["reaction_used"] = true
		reaction_log = await move_enemy(enemy, find_flee_path(enemy, enemy_speed), false)
		reaction_log.append("%s FLEES" % enemy_name)
		return " | ".join(reaction_log)

	var target: Dictionary = choose_enemy_target(enemy)
	var target_name: String = "YOU" if target.is_empty() else str(target["name"]).to_upper()

	# 1. MOVE UNTIL THE TARGET IS IN RANGE AND VISIBLE

	if not can_enemy_hit(enemy, target):

		var path: Array[Vector2i] = []

		if is_ranged:
			path = find_firing_path(enemy, target)

		# MUSUH JARAK DEKAT, ATAU PEMANAH TANPA TILE TEMBAK: DEKATI TARGET

		if path.is_empty():
			path = find_approach_path(enemy["grid_position"], target_tile(target))

		if path.is_empty():
			summary = "%s CANNOT REACH %s" % [enemy_name, target_name]

		else:

			reaction_log = await move_enemy(
				enemy, path.slice(0, mini(path.size(), enemy_speed)), true, target)

			summary = "%s APPROACHES" % enemy_name

	if not reaction_log.is_empty():
		summary = " | ".join(reaction_log) + " | " + summary

	if int(enemy["hp"]) <= 0:
		return " | ".join(reaction_log)

	# 2. ATTACK IF IN RANGE AND VISIBLE
	var attacks: Array[String] = []

	for i in range(int(ATTACKS_PER_TURN.get(enemy.get("id", ""), 1))):
		if GameManager.get_player_stat("hp") <= 0 or int(enemy["hp"]) <= 0:
			break

		# TARGET TUMBANG ATAU TIDAK TERJANGKAU: PINDAH KE LAWAN LAIN YANG TERJANGKAU
		if (not target.is_empty() and int(target["hp"]) <= 0) or not can_enemy_hit(enemy, target):
			var reachable: Array[Dictionary] = get_enemy_targets(enemy).filter(
				func(other: Dictionary) -> bool: return can_enemy_hit(enemy, other))
			if reachable.is_empty():
				break
			target = reachable[0]

		await get_tree().create_timer(0.4).timeout
		attacks.append(await enemy_attack(enemy, is_ranged, target))

	if not attacks.is_empty():
		summary = " | ".join(reaction_log + attacks)

	# DISADVANTAGE VICIOUS MOCKERY HABIS DI AKHIR GILIRAN MUSUH
	enemy["mocked"] = false

	return summary


func enemy_attack(enemy: Dictionary, is_ranged: bool, target: Dictionary = {}) -> String:

	var ranged_adjacent: bool = is_ranged and is_opponent_adjacent(enemy)

	if not target.is_empty():
		return enemy_attack_ally(enemy, target, ranged_adjacent, "")

	var result: Dictionary = enemy_attack_roll(enemy, ranged_adjacent)

	print("================================")
	print("ENEMY ATTACK: ", Dice.describe(result))

	# PEMANAH MEMAKAI SUARA PANAH (SAMA DENGAN RANGER)
	sfx.play_attack("Ranger" if is_ranged else "", result["success"])
	var delay: float = animate_attack(
		enemy, grid_to_pixel(enemy["grid_position"]), player_pixel_position, is_ranged)

	var summary: String = "%s %s" % [str(enemy["name"]).to_upper(), Dice.describe(result)]

	if result["success"]:

		var hp_before: int = GameManager.get_player_stat("hp")
		var damage: int = damage_player(dice.damage(enemy["damage"], result["critical"])["total"])

		show_player_hit(damage, result["critical"], delay)
		show_attack_on_player(enemy, hp_before, delay)

		var after: String = await on_player_damaged(damage, enemy)

		summary += ", -%d HP" % damage

		summary += after

		print("ENEMY HIT! DAMAGE: ", damage)

	else:

		show_floating_text(
			player_pixel_position,
			tr("MISS"),
			Color(0.85, 0.85, 0.9),
			delay)

		print("ENEMY MISSED!")

	print("================================")

	return summary


# MUSUH MENYERANG NPC. SHIELD / REBUKE / CONCENTRATION HANYA MILIK PEMAIN
func enemy_attack_ally(
		enemy: Dictionary,
		ally: Dictionary,
		ranged_adjacent: bool,
		label: String) -> String:

	var mode: String = attack_mode(false,
		ranged_adjacent or enemy.get("mocked", false) or enemy.get("prone", false))
	enemy["mocked"] = false
	var result: Dictionary = dice.attack_test(int(enemy["attack_bonus"]), int(ally["ac"]), mode)

	sfx.play_attack("Ranger" if int(enemy["attack_range"]) > 1 else "", result["success"])
	var delay: float = animate_attack(
		enemy, grid_to_pixel(enemy["grid_position"]), grid_to_pixel(ally["grid_position"]),
		int(enemy["attack_range"]) > 1)

	var summary: String = "%s %s> %s %s" % [
		str(enemy["name"]).to_upper(), label, ally["name"], Dice.describe(result)]
	var damage: int = 0

	if result["success"]:
		damage = dice.damage(enemy["damage"], result["critical"])["total"]
		if result["critical"]:
			shake_screen(delay)

	summary += apply_unit_damage(ally, damage, Color(1.0, 0.35, 0.3), delay,
		unit_hit_kind(enemy), grid_to_pixel(enemy["grid_position"]))

	print(summary)

	return summary


# DAMAGE KE MUSUH ATAU NPC + EFEK. 0 = MELESET. MENGEMBALIKAN TAMBAHAN TEKS
func apply_unit_damage(
		unit: Dictionary,
		damage: int,
		color: Color,
		delay: float = 0.0,
		kind: String = "",
		from: Vector2 = Vector2.ZERO) -> String:

	var where: Vector2 = grid_to_pixel(unit["grid_position"])

	if damage <= 0:
		show_floating_text(where, tr("MISS"), Color(0.85, 0.85, 0.9), delay)
		return ""

	var was_alive: bool = int(unit["hp"]) > 0
	var hp_before: int = int(unit["hp"])
	unit["hp"] = maxi(0, int(unit["hp"]) - damage)
	hold_hp(unit, hp_before - int(unit["hp"]), delay)
	show_hit_effect(where, delay)
	if kind != "":
		show_impact(where, kind, from, delay)
	show_floating_text(where, "-%d" % damage, color, delay)
	if was_alive and int(unit["hp"]) <= 0:
		fade_unit(unit, delay)
	queue_redraw()

	var text: String = ", -%d HP" % damage

	if int(unit["hp"]) <= 0:
		text += ", %s DOWN!" % str(unit["name"]).to_upper()

	return text


# ==================================================
# 5B. GILIRAN NPC PEMBANTU (T-092)
# ==================================================

# DEKATI MUSUH TERDEKAT YANG BISA DIJANGKAU, LALU SERANG
func ally_take_turn(ally: Dictionary) -> String:

	ally["reaction_used"] = false

	var turn_log: Array[String] = []
	var target: Dictionary = choose_ally_target(ally)

	if target.is_empty():
		return ""

	if not unit_can_hit(ally, target["grid_position"]):
		var path: Array[Vector2i] = find_ally_path(ally, target)
		path = path.slice(0, mini(path.size(), int(ally["movement"])))
		# BOLEH MELEWATI KAWAN, TIDAK BOLEH BERHENTI DI ATASNYA
		while not path.is_empty() and not is_free_to_stop(path.back()):
			path.pop_back()
		turn_log = await move_ally(ally, path, target)

		if int(ally["hp"]) <= 0:
			return " | ".join(turn_log)

		# SESUDAH BERGERAK MUNGKIN ADA MUSUH LAIN YANG TERJANGKAU
		if not unit_can_hit(ally, target["grid_position"]):
			target = choose_ally_target(ally)

	if not target.is_empty() and unit_can_hit(ally, target["grid_position"]):
		await get_tree().create_timer(0.4).timeout
		turn_log.append(ally_attack(ally, target, ""))
	elif turn_log.is_empty():
		turn_log.append("%s APPROACHES" % str(ally["name"]).to_upper())

	return " | ".join(turn_log)


# MUSUH TERDEKAT YANG BISA DISERANG ATAU DIDATANGI. {} = TIDAK ADA
func choose_ally_target(ally: Dictionary) -> Dictionary:

	var best: Dictionary = {}
	var best_score: int = 0

	for enemy in enemies:

		if int(enemy["hp"]) <= 0:
			continue

		var hit: bool = unit_can_hit(ally, enemy["grid_position"])

		if not hit and find_approach_path(ally["grid_position"], enemy["grid_position"]).is_empty():
			continue

		# JARAK DULU; SAMA DEKAT, YANG SUDAH TERJANGKAU
		var score: int = tile_distance(ally["grid_position"], enemy["grid_position"]) * 2 - int(hit)

		if best.is_empty() or score < best_score:
			best = enemy
			best_score = score

	return best


func move_ally(ally: Dictionary, path: Array[Vector2i], target: Dictionary) -> Array[String]:

	var turn_log: Array[String] = []

	for next_tile in path:

		# KELUAR DARI JANGKAUAN MUSUH: SERANGAN SEBELUM MELANGKAH
		for enemy in enemies:
			if not can_opportunity_attack(enemy, ally, next_tile):
				continue
			enemy["reaction_used"] = true
			turn_log.append(enemy_attack_ally(enemy, ally, false, "OPPORTUNITY "))
			await get_tree().create_timer(0.4).timeout
			if int(ally["hp"]) <= 0:
				return turn_log

		add_footprints(ally["grid_position"], next_tile, FOOTPRINT_ALLY)
		ally["grid_position"] = next_tile
		sfx.play("step_light")
		focus_on(grid_to_pixel(next_tile))
		queue_redraw()

		await get_tree().create_timer(ENEMY_STEP_DELAY).timeout

		var shared: bool = next_tile == player_grid_position or allies.any(
			func(other: Dictionary) -> bool:
				return (not is_same(other, ally) and int(other["hp"]) > 0
					and other["grid_position"] == next_tile))

		if not shared and unit_can_hit(ally, target["grid_position"]):
			break

	return turn_log


# REACTION MELEE ANTAR MUSUH DAN NPC
func can_opportunity_attack(watcher: Dictionary, mover: Dictionary, next_tile: Vector2i) -> bool:

	return (
		int(watcher["hp"]) > 0
		and int(watcher.get("attack_range", 1)) == 1
		and not watcher.get("reaction_used", false)
		and not mover.get("disengaged", false)
		and leaves_reach(watcher["grid_position"], mover["grid_position"], next_tile)
		and has_line_of_sight(watcher["grid_position"], mover["grid_position"]))


func ally_attack(ally: Dictionary, enemy: Dictionary, label: String) -> String:

	var mode: String = attack_mode(
		is_guided(enemy) or is_prone_near(enemy, ally["grid_position"]),
		is_prone_far(enemy, ally["grid_position"]))
	enemy["guided_until"] = 0
	var result: Dictionary = dice.attack_test(int(ally["attack_bonus"]) + ally_bless_die(ally), int(enemy["ac"]), mode)

	sfx.play_attack("", result["success"])
	var delay: float = animate_attack(
		ally, grid_to_pixel(ally["grid_position"]), grid_to_pixel(enemy["grid_position"]),
		int(ally.get("attack_range", 1)) > 1)

	var summary: String = "%s %s> %s %s" % [
		str(ally["name"]).to_upper(), label, enemy["name"], Dice.describe(result)]
	var damage: int = 0

	if result["success"]:
		damage = dice.damage(ally["damage"], result["critical"])["total"]
		if result["critical"]:
			shake_screen(delay)

	summary += apply_unit_damage(enemy, damage, Color(1.0, 0.9, 0.2), delay,
		unit_hit_kind(ally), grid_to_pixel(ally["grid_position"]))

	# TUTUP KARTU & RING MUSUH YANG BARU MATI
	if (int(enemy["hp"]) <= 0 and is_same(get_selected_enemy(), enemy)
			and get_living_enemy_count() > 0):
		enemy_status_visible = false
		select_living_enemy()

	print(summary)

	return summary


# ==================================================
# 6. AKHIR PERTARUNGAN (MENANG / KALAH)
# ==================================================

func end_combat(result: String) -> void:

	# JANGAN DIPANGGIL DUA KALI

	if current_turn_phase == PHASE_VICTORY or current_turn_phase == PHASE_DEFEAT:
		return

	current_turn_phase = result
	clear_all_selection()
	queue_redraw()

	print("COMBAT ENDED: ", result)

	# JEDA SEBENTAR AGAR PESAN TERAKHIR TERBACA

	await get_tree().create_timer(FLOAT_TEXT_DURATION).timeout

	show_result_screen(result)


func show_result_screen(result: String) -> void:

	if result_layer != null:
		return

	# LAPISAN BARU DI ATAS SEMUA UI LAIN

	result_layer = CanvasLayer.new()
	result_layer.layer = 100
	add_child(result_layer)

	var box: VBoxContainer = make_overlay(result_layer)

	# JUDUL

	var title: Label = Label.new()
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 56)
	box.add_child(title)

	# KETERANGAN

	var subtitle: Label = Label.new()
	subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	subtitle.add_theme_font_size_override("font_size", 20)
	box.add_child(subtitle)

	if result == PHASE_VICTORY:
		sfx.play("victory")
		title.text = "VICTORY!"
		title.add_theme_color_override("font_color", Color(0.4, 0.9, 0.4))
		if enemies.size() == 1:
			subtitle.text = "The %s has been defeated." % str(enemies[0]["name"])
		else:
			subtitle.text = "All enemies have been defeated."
	else:
		sfx.play("defeat")
		title.text = "DEFEAT"
		title.add_theme_color_override("font_color", Color(0.9, 0.3, 0.3))
		subtitle.text = "Your legend ends here... for now."

	# ADVENTURE: CONTINUE SAAT MENANG, DEFEAT_LINE + RETRY SAAT KALAH
	var won: bool = result == PHASE_VICTORY

	if not encounter.is_empty() and not won:
		var line_id: String = AdventureData.DEFEAT_LINE[ADVENTURE_ID]
		subtitle.text = tr(AdventureData.LINES[line_id]["text"])

	if not encounter.is_empty() and won:
		add_overlay_button(box, tr("CONTINUE"), _on_continue_pressed)
	else:
		add_overlay_button(box, "RESTART" if encounter.is_empty() else tr("RETRY"), _on_restart_pressed)

	add_overlay_button(box, "MAIN MENU", _on_result_menu_pressed)


# MENANG: id = next, LANJUT KE LAYAR NARASI. next "" = KEMBALI KE MAIN MENU
func _on_continue_pressed() -> void:

	var next_id: String = encounter["next"]

	wind_spent_entering = next_combat_without_rest(next_id) if second_wind_used else ""
	rage_entering_id = next_combat_without_rest(next_id)
	rage_spent_entering = rage_uses_spent if rage_entering_id != "" else 0
	GameManager.player_first = false

	if next_id == "":
		_on_result_menu_pressed()
		return

	GameManager.adventure_scene_id = next_id
	get_tree().change_scene_to_file("res://scenes/ui/prologue.tscn")


# SECOND WIND PULIH SAAT REST (SRD). "" = ADA REST SEBELUM COMBAT BERIKUTNYA
static func next_combat_without_rest(from_id: String) -> String:

	var scenes: Dictionary = AdventureData.SCENES[ADVENTURE_ID]
	var id: String = from_id

	while scenes.has(id):
		var data: Dictionary = scenes[id]
		if data.get("long_rest", false):
			return ""
		if data["type"] == "combat":
			return id
		id = data["next"]

	return ""


func _on_restart_pressed() -> void:

	# ADVENTURE: HP, SLOT, DAN INVENTORY SEPERTI SAAT MASUK COMBAT
	# TANPA ADVENTURE: HP PENUH (KELAS & RAS TETAP)

	if encounter.is_empty():
		GameManager.update_character_data()
	else:
		GameManager.player_data = entry_player_data.duplicate(true)
		GameManager.inventory = entry_inventory.duplicate(true)
	get_tree().reload_current_scene()


func _on_result_menu_pressed() -> void:

	GameManager.reset_game()

	var result = get_tree().change_scene_to_file(
		"res://scenes/ui/main_menu.tscn")

	if result != OK:
		push_error("FAILED TO LOAD MAIN MENU")



# ==================================================
# 7. SERANGAN PEMAIN
# ==================================================

func request_attack() -> void:

	# DIPANGGIL SAAT PEMAIN MEMILIH SERANGAN (TAP MUSUH / TOMBOL ATTACK)

	if current_turn_phase != PHASE_PLAYER:
		return

	if cmd_state == CmdState.MOVING:
		return

	if player_attack_used:
		combat_message = "Attack action already used!"
		queue_redraw()
		return

	select_living_enemy()
	var enemy: Dictionary = get_selected_enemy()

	if int(enemy["hp"]) <= 0:
		return

	if get_distance_to_player(enemy) > weapon_max_range():
		combat_message = "Target is out of range!"
		queue_redraw()
		return

	if not has_line_of_sight(player_grid_position, enemy["grid_position"]):
		combat_message = tr("No line of sight!")
		queue_redraw()
		return

	# MENUNGGU KONFIRMASI (change_state OTOMATIS MEMBERSIHKAN PREVIEW GERAK)

	combat_message = "Attack %s? Confirm or Cancel." % str(enemy["name"])
	change_state(CmdState.CONFIRM_ATTACK)
	focus_target()


func confirm_attack() -> void:

	if cmd_state != CmdState.CONFIRM_ATTACK:
		return

	# KEMBALI KE MOVE_SELECT DULU; JIKA MUSUH MATI, end_combat() AKAN MENGUBAHNYA KE IDLE

	var spell_id: String = pending_spell
	change_state(CmdState.MOVE_SELECT)

	if spell_id != "":
		cast_spell(spell_id)
	else:
		attack_enemy()

	queue_redraw()


func cancel_attack() -> void:

	if cmd_state != CmdState.CONFIRM_ATTACK:
		return

	combat_message = "Spell cancelled." if pending_spell != "" else "Attack cancelled."
	change_state(CmdState.MOVE_SELECT)


func attack_enemy() -> void:

	if current_turn_phase != PHASE_PLAYER:
		return

	if cmd_state == CmdState.MOVING:
		return

	if player_attack_used:
		combat_message = "Attack action already used!"
		queue_redraw()
		return

	var enemy: Dictionary = get_selected_enemy()

	if int(enemy["hp"]) <= 0:
		combat_message = "%s is defeated!" % str(enemy["name"])
		queue_redraw()
		return

	var player_range: int = weapon_max_range()

	if get_distance_to_player(enemy) > player_range:
		combat_message = "Target is out of range!"
		print("ATTACK FAILED: OUT OF RANGE")
		queue_redraw()
		return

	if not has_line_of_sight(player_grid_position, enemy["grid_position"]):
		combat_message = tr("No line of sight!")
		print("ATTACK FAILED: NO LINE OF SIGHT")
		queue_redraw()
		return

	player_attack_used = true
	weapon_attack_action_used = true
	attacked_since_last_turn = true

	if beast_hp > 0:
		await beast_attack(enemy)
		return

	var result: Dictionary = weapon_attack_roll(enemy)
	await show_player_die(result["chosen"])

	print("================================")
	print("PLAYER ATTACK: ", Dice.describe(result))

	# SERANGAN JARAK 1 SELALU BERSUARA MELEE (BARD/CLERIC/DRUID KINI MELEE)
	sfx.play_attack(
		"Ranger" if player_range > 1 else "",
		result["success"])
	var delay: float = animate_attack(
		{}, player_pixel_position, grid_to_pixel(enemy["grid_position"]), is_player_ranged())

	if result["success"]:
		var sneak: int = sneak_attack_damage(enemy, result)
		var smite: int = divine_smite_damage(enemy, result["critical"])
		var damage: int = weapon_damage(enemy, result["critical"]) + sneak + smite

		var hp_before: int = int(enemy["hp"])
		enemy["hp"] = maxi(
			0,
			int(enemy["hp"]) - damage)
		hold_hp(enemy, hp_before - int(enemy["hp"]), delay)

		show_hit_effect(grid_to_pixel(enemy["grid_position"]), delay)
		show_impact(grid_to_pixel(enemy["grid_position"]), player_hit_kind(),
			player_pixel_position, delay, player_magic_color())

		show_floating_text(
			grid_to_pixel(enemy["grid_position"]),
			"-%d" % damage,
			Color(1.0, 0.9, 0.2),
			delay)

		if result["critical"]:
			shake_screen(delay)

		if int(enemy["hp"]) <= 0:
			fade_unit(enemy, delay)

		combat_message = "%s | %s = %d damage" % [
			Dice.describe(result),
			weapon_damage_dice(),
			damage]

		combat_message += bonus_damage_text(sneak, smite)

		print("ATTACK HIT!")
		print("DAMAGE: ", damage)
		print("ENEMY HP: ", enemy["hp"])

		if int(enemy["hp"]) <= 0:
			combat_message = "%s | %d damage | %s DEFEATED!" % [
				Dice.describe(result),
				damage,
				str(enemy["name"]).to_upper()]
			combat_message += bonus_damage_text(sneak, smite)
			print(str(enemy["name"]).to_upper(), " DEFEATED!")

			# MENANG HANYA JIKA SEMUA MUSUH SUDAH MATI

			if get_living_enemy_count() == 0:
				end_combat(PHASE_VICTORY)
			else:
				# TUTUP KARTU & RING MUSUH YANG BARU MATI
				enemy_status_visible = false
				select_living_enemy()

	else:
		show_floating_text(
			grid_to_pixel(enemy["grid_position"]),
			tr("MISS"),
			Color(0.85, 0.85, 0.9),
			delay)

		combat_message = Dice.describe(result)

		print("ATTACK MISSED!")

	print("================================")
	queue_redraw()



# ==================================================
# ACTION: DASH DAN DISENGAGE (SRD 5.1)
# ==================================================

# KONTRAK HUD (T-025c): SAMA BENTUKNYA DENGAN bonus_actions, PERINTAH "ability:<id>"
func get_actions() -> Array[Dictionary]:

	var used: String = "Action used" if player_attack_used else ""

	var attack_reason: String = used
	if attack_reason == "" and not can_attack_any_enemy():
		attack_reason = "No target in range"

	var disengage_reason: String = used
	if disengage_reason == "" and is_movement_used():
		disengage_reason = "No movement left"

	var actions: Array[Dictionary] = []

	for entry in [
			["attack", "ATTACK (weapon)", attack_reason],
			["dash", "DASH", used],
			["disengage", "DISENGAGE", disengage_reason]]:
		actions.append({
			"id": entry[0],
			"name": entry[1],
			"enabled": entry[2] == "",
			"reason": entry[2]})

	if has_spells():
		actions.append(feature_entry(
			"spells", "SPELLS" + slot_suffix(), "" if has_usable_spell() else "Nothing to cast now"))

	if has_feature("channel_divinity"):
		actions.append(feature_entry("turn_undead", tr("TURN UNDEAD"), get_turn_undead_block_reason()))

	if has_feature("preserve_life"):
		actions.append(feature_entry("preserve_life", tr("PRESERVE LIFE"), get_preserve_life_block_reason()))

	if has_feature("wild_shape"):
		var uses: int = int(feature_value("wild_shape", "uses_per_short_rest", 0))
		actions.append(feature_entry(
			"wild_shape", "%s (%d/%d)" % [tr("WILD SHAPE"), uses - wild_shape_used, uses],
			get_wild_shape_block_reason()))

	return actions


# LEBIH DARI BATAS TOMBOL: DIBAGI (BATAS - 1) + "MORE"
func get_action_page() -> Array[Dictionary]:

	return menu_page(get_actions(), action_page_index, "actions_more", MENU_ACTIONS)


func get_bonus_page() -> Array[Dictionary]:

	# TOMBOL BONUS BISA 3 BARIS (NAMA PANJANG + ALASAN): CUKUP 4 PER HALAMAN
	return menu_page(get_bonus_actions(), bonus_page_index, "bonus_more", MENU_ACTIONS - 1)


func menu_page(all: Array[Dictionary], page: int, more_id: String, limit: int) -> Array[Dictionary]:

	if all.size() <= limit:
		return all

	var per_page: int = limit - 1
	var pages: int = ceili(all.size() / float(per_page))
	var index: int = page % pages
	var shown: Array[Dictionary] = all.slice(index * per_page, (index + 1) * per_page)
	shown.append(feature_entry(more_id, "MORE (%d/%d)" % [index + 1, pages], ""))

	return shown


func feature_entry(id: String, label: String, reason: String) -> Dictionary:

	return {"id": id, "name": label, "enabled": reason == "", "reason": reason}


func can_use_action() -> bool:

	if current_turn_phase != PHASE_PLAYER or cmd_state == CmdState.MOVING:
		return false

	if player_attack_used:
		combat_message = "Action already used!"
		queue_redraw()
		return false

	return true


# DASH: TAMBAH GERAK SEBESAR movement UNTUK GILIRAN INI
func use_dash() -> void:

	if not can_use_action():
		return

	player_attack_used = true
	movement_remaining += get_player_movement_max()
	movement_budget += get_player_movement_max()

	sfx.play("step_light")
	combat_message = tr("Dash! Moves left: %d") % movement_remaining
	print("DASH | MOVES LEFT: ", movement_remaining)

	change_state(CmdState.MOVE_SELECT)


# DISENGAGE: GERAK GILIRAN INI TIDAK MEMICU OPPORTUNITY ATTACK
func use_disengage() -> void:

	if not can_use_action():
		return

	if is_movement_used():
		combat_message = "No movement left."
		queue_redraw()
		return

	player_attack_used = true
	player_disengaged = true

	combat_message = tr("Disengage! No opportunity attacks this turn.")
	print("DISENGAGE")

	change_state(CmdState.MOVE_SELECT)


# ==================================================
# REACTION: OPPORTUNITY ATTACK (SRD 5.1)
# ==================================================

# KELUAR DARI JANGKAUAN MELEE = DARI MENEMPEL (JARAK 1) KE TIDAK MENEMPEL
func leaves_reach(watcher: Vector2i, from: Vector2i, to: Vector2i) -> bool:

	var before: Vector2i = from - watcher
	var after: Vector2i = to - watcher

	return (
		maxi(absi(before.x), absi(before.y)) <= 1
		and maxi(absi(after.x), absi(after.y)) > 1)


# HANYA PETARUNG MELEE (attack_range 1) YANG PUNYA SERANGAN MELEE
func enemy_can_opportunity_attack(enemy: Dictionary, player_next: Vector2i) -> bool:

	return (
		not player_disengaged
		and int(enemy["hp"]) > 0
		and int(enemy.get("attack_range", 1)) == 1
		and not enemy.get("reaction_used", false)
		and leaves_reach(enemy["grid_position"], player_grid_position, player_next)
		and has_line_of_sight(enemy["grid_position"], player_grid_position))


func player_can_opportunity_attack(enemy: Dictionary, enemy_next: Vector2i) -> bool:

	return (
		not player_reaction_used
		and not enemy.get("disengaged", false)
		and GameManager.get_player_stat("hp") > 0
		and not is_player_ranged()
		and leaves_reach(player_grid_position, enemy["grid_position"], enemy_next)
		and has_line_of_sight(player_grid_position, enemy["grid_position"]))


# PERINGATAN DI PREVIEW: APAKAH JALUR INI KELUAR DARI JANGKAUAN MUSUH
func path_provokes(path: Array[Vector2i]) -> bool:

	if player_disengaged:
		return false

	for enemy in enemies:

		if (int(enemy["hp"]) <= 0
				or int(enemy.get("attack_range", 1)) != 1
				or enemy.get("reaction_used", false)):
			continue

		var from: Vector2i = player_grid_position

		for tile in path:
			if leaves_reach(enemy["grid_position"], from, tile):
				return true
			from = tile

	return false


# JALANKAN MUSUH MENYUSURI path (SUDAH DIPOTONG SESUAI GERAK). MENGEMBALIKAN LOG REACTION.
# stop_in_range = true: berhenti begitu bisa menyerang (false untuk mundur, T-025d)
func move_enemy(
		enemy: Dictionary,
		path: Array[Vector2i],
		stop_in_range: bool,
		target: Dictionary = {}) -> Array[String]:

	var turn_log: Array[String] = []

	use_nimble_escape(enemy, path)

	var steps: int = 0

	for next_tile in path:

		# KELUAR DARI JANGKAUAN PEMAIN: SERANGAN SEBELUM MELANGKAH
		if player_can_opportunity_attack(enemy, next_tile):
			turn_log.append(await player_opportunity_attack(enemy))
			await get_tree().create_timer(0.4).timeout
			if int(enemy["hp"]) <= 0:
				break

		for ally in allies:
			if int(enemy["hp"]) <= 0 or not can_opportunity_attack(ally, enemy, next_tile):
				continue
			ally["reaction_used"] = true
			turn_log.append(ally_attack(ally, enemy, "OPPORTUNITY "))
			await get_tree().create_timer(0.4).timeout

		if int(enemy["hp"]) <= 0:
			break

		# TK-006: DIJATUHKAN BITE DI TENGAH JALAN = BANGUN BILA SISA GERAK CUKUP
		if enemy.get("prone", false):
			var speed: int = int(enemy.get("turn_speed", enemy.get("movement", 3)))
			if steps + int(speed / 2.0) >= speed:
				break
			enemy["prone"] = false
			enemy["turn_speed"] = speed - int(speed / 2.0)

		if steps >= int(enemy.get("turn_speed", path.size())):
			break
		steps += 1

		add_footprints(enemy["grid_position"], next_tile, FOOTPRINT_ENEMY)
		enemy["grid_position"] = next_tile
		sfx.play("step_heavy")
		focus_on(grid_to_pixel(next_tile))

		print("ENEMY MOVES TO: ", next_tile)

		queue_redraw()

		await get_tree().create_timer(ENEMY_STEP_DELAY).timeout

		if stop_in_range and can_enemy_hit(enemy, target):
			break

	return turn_log


# GOBLIN: DISENGAGE DULU (BONUS ACTION) KALAU JALURNYA AKAN KENA SERANGAN
func use_nimble_escape(enemy: Dictionary, path: Array[Vector2i]) -> void:

	if not NIMBLE_ESCAPE_IDS.has(enemy.get("id", "")):
		return

	var from: Vector2i = enemy["grid_position"]

	for tile in path:
		var leaves_ally: bool = allies.any(func(ally: Dictionary) -> bool:
			return int(ally["hp"]) > 0 and leaves_reach(ally["grid_position"], from, tile))
		if leaves_reach(player_grid_position, from, tile) or leaves_ally:
			enemy["disengaged"] = true
			print(str(enemy["name"]).to_upper(), " DISENGAGES (NIMBLE ESCAPE)")
			return
		from = tile


func enemy_opportunity_attack(enemy: Dictionary) -> String:

	enemy["reaction_used"] = true

	var result: Dictionary = enemy_attack_roll(enemy, false)

	sfx.play_attack("", result["success"])
	var delay: float = animate_attack(
		enemy, grid_to_pixel(enemy["grid_position"]), player_pixel_position, false)

	var summary: String = "%s OPPORTUNITY %s" % [
		str(enemy["name"]).to_upper(),
		Dice.describe(result)]

	if result["success"]:
		var hp_before: int = GameManager.get_player_stat("hp")
		var damage: int = damage_player(dice.damage(enemy["damage"], result["critical"])["total"])
		show_player_hit(damage, result["critical"], delay)
		show_attack_on_player(enemy, hp_before, delay)
		var after: String = await on_player_damaged(damage, enemy)
		summary += ", -%d HP%s" % [damage, after]
	else:
		show_floating_text(player_pixel_position, tr("MISS"), Color(0.85, 0.85, 0.9), delay)

	print(summary)

	return summary


func player_opportunity_attack(enemy: Dictionary) -> String:

	player_reaction_used = true
	attacked_since_last_turn = true

	if beast_hp > 0:
		# 1 SERANGAN SAJA; BERUANG MEMAKAI CAKAR
		var attacks: Array = BEASTS[beast_id]["attacks"]
		var swipe: String = "YOUR OPPORTUNITY %s" % await beast_strike(enemy, attacks.back())
		if int(enemy["hp"]) <= 0 and is_same(get_selected_enemy(), enemy) and get_living_enemy_count() > 0:
			enemy_status_visible = false
			select_living_enemy()
		print(swipe)
		queue_redraw()
		return swipe

	var result: Dictionary = weapon_attack_roll(enemy)
	await show_player_die(result["chosen"])

	sfx.play_attack("", result["success"])

	var summary: String = "YOUR OPPORTUNITY %s" % Dice.describe(result)
	var position_on_screen: Vector2 = grid_to_pixel(enemy["grid_position"])
	var delay: float = animate_attack({}, player_pixel_position, position_on_screen, false)

	if result["success"]:
		var sneak: int = sneak_attack_damage(enemy, result)
		var smite: int = divine_smite_damage(enemy, result["critical"])
		var damage: int = weapon_damage(enemy, result["critical"]) + sneak + smite
		var hp_before: int = int(enemy["hp"])
		enemy["hp"] = maxi(0, int(enemy["hp"]) - damage)
		hold_hp(enemy, hp_before - int(enemy["hp"]), delay)
		show_hit_effect(position_on_screen, delay)
		show_impact(position_on_screen, player_hit_kind(),
			player_pixel_position, delay, player_magic_color())
		show_floating_text(position_on_screen, "-%d" % damage, Color(1.0, 0.9, 0.2), delay)
		if result["critical"]:
			shake_screen(delay)
		if int(enemy["hp"]) <= 0:
			fade_unit(enemy, delay)
		summary += ", %d damage" % damage + bonus_damage_text(sneak, smite)

		if int(enemy["hp"]) <= 0:
			summary += ", %s DEFEATED!" % str(enemy["name"]).to_upper()
			# TUTUP KARTU & RING MUSUH YANG BARU MATI
			if is_same(get_selected_enemy(), enemy) and get_living_enemy_count() > 0:
				enemy_status_visible = false
				select_living_enemy()
	else:
		show_floating_text(position_on_screen, tr("MISS"), Color(0.85, 0.85, 0.9), delay)

	print(summary)
	queue_redraw()

	return summary


# ==================================================
# SPELL (T-075). ANGKA DARI spell_database.gd (SRD 5.1)
# ==================================================

# SEMUA SPELL DISETUJUI UNTUK CLASS INI (BELUM ADA PILIHAN known / prepared).
func known_spells(casting_time: String) -> Array[String]:

	var result: Array[String] = []

	if beast_hp > 0:
		return result

	var has_slots: bool = GameManager.get_player_stat("spell_slots_max") > 0

	for id in SpellData.SPELL_DATABASE:
		var spell: Dictionary = SpellData.SPELL_DATABASE[id]

		if (not GameManager.selected_class in spell["classes"]
				or spell["casting_time"] != casting_time):
			continue

		# PALADIN / RANGER LEVEL 1 BELUM PUNYA SPELLCASTING
		if int(spell["level"]) > 0 and not has_slots:
			continue

		result.append(id)

	return result


func knows_reaction(id: String) -> bool:

	return known_spells("reaction").has(id)


func slots_left() -> int:

	return GameManager.get_player_stat("spell_slots")


func spend_slot() -> void:

	GameManager.player_data["spell_slots"] = maxi(0, slots_left() - 1)


func slot_suffix() -> String:

	var total: int = GameManager.get_player_stat("spell_slots_max")
	return " (%d/%d)" % [slots_left(), total] if total > 0 else ""


func slot_text() -> String:

	var total: int = GameManager.get_player_stat("spell_slots_max")
	return "SLOT %d/%d  " % [slots_left(), total] if total > 0 else ""


# HALAMAN SPELL DI MENU ACTION (BENTUK SAMA DENGAN actions, HUD TIDAK PERLU DIUBAH)
func get_spell_entries() -> Array[Dictionary]:

	var list: Array[Dictionary] = []

	for id in known_spells("action"):
		var spell: Dictionary = SpellData.SPELL_DATABASE[id]
		var label: String = str(spell["name"])
		if int(spell["level"]) == 0:
			label += " (cantrip)"
		list.append(feature_entry("spell:" + id, label, spell_block_reason(id)))

	# REACTION DIPAKAI OTOMATIS; TOMBOL INI HANYA MENYALAKAN / MEMATIKAN
	for id in known_spells("reaction"):
		var on: bool = shield_auto if id == "shield" else rebuke_auto
		list.append(feature_entry(
			"toggle:" + id,
			"%s: AUTO %s" % [SpellData.SPELL_DATABASE[id]["name"], "ON" if on else "OFF"],
			""))

	return list


# HUD HANYA MUAT 4 TOMBOL: LEBIH DARI ITU DIBAGI 3 SPELL + "MORE"
func get_spell_page() -> Array[Dictionary]:

	var all: Array[Dictionary] = get_spell_entries()

	if all.size() <= MENU_SLOTS:
		return all

	var per_page: int = MENU_SLOTS - 1
	var pages: int = ceili(all.size() / float(per_page))
	var index: int = spell_page_index % pages
	var shown: Array[Dictionary] = all.slice(index * per_page, (index + 1) * per_page)
	shown.append(feature_entry("spells_more", "MORE (%d/%d)" % [index + 1, pages], ""))

	return shown


func has_spells() -> bool:

	# SPELL BONUS ACTION ADA DI MENU BONUS ACTION (T-104)
	return not (
		known_spells("action").is_empty()
		and known_spells("reaction").is_empty())


# ADA YANG BISA DIPAKAI ATAU DIATUR DI HALAMAN SPELL
func has_usable_spell() -> bool:

	return has_spells() and get_spell_entries().any(
		func(entry: Dictionary) -> bool: return entry["enabled"])


func is_self_spell(id: String) -> bool:

	if id == "":
		return false

	var spell: Dictionary = SpellData.SPELL_DATABASE[id]
	return spell.has("heal_dice") or spell.has("roll_bonus_dice")


# MARK PINDAH GRATIS BILA TARGET LAMA SUDAH MATI (SRD)
func is_free_recast(id: String) -> bool:

	return (
		id == "hunters_mark"
		and concentration == "hunters_mark"
		and not marked_enemy.is_empty()
		and int(marked_enemy["hp"]) <= 0)


# "" = BOLEH DIPAKAI
func spell_block_reason(id: String) -> String:

	var spell: Dictionary = SpellData.SPELL_DATABASE[id]
	var level: int = int(spell["level"])
	var is_bonus: bool = spell["casting_time"] == "bonus_action"

	if is_bonus and bonus_action_used:
		return "Bonus Action used"
	if not is_bonus and player_attack_used:
		return "Action used"
	if level > 0 and not is_free_recast(id) and slots_left() <= 0:
		return "No spell slots"
	# SRD: SPELL BONUS ACTION -> SPELL LAIN DI GILIRAN ITU HANYA CANTRIP
	if is_bonus and cast_leveled_action:
		return "Cannot with a leveled spell"
	if not is_bonus and level > 0 and cast_bonus_spell:
		return "Only a cantrip this turn"
	if spell.has("heal_dice") and heal_candidates(id).is_empty():
		return "HP is full"
	if id == "bless" and concentration == "bless":
		return "Already active"
	if (id == "hunters_mark" and concentration == "hunters_mark"
			and int(marked_enemy.get("hp", 0)) > 0):
		return "Already active"
	if not is_self_spell(id) and find_spell_target(id) == -1:
		return "No target in range"

	return ""


# PETAK AREA DARI PEMAIN KE ARAH aim (8 ARAH)
func area_tiles(shape: String, aim: Vector2i) -> Array[Vector2i]:

	var tiles: Array[Vector2i] = []
	var offset: Vector2 = Vector2(aim - player_grid_position)
	var dir: Vector2i = Vector2i(Vector2.from_angle(snappedf(offset.angle(), PI / 4.0)).round())
	var cone: bool = shape == "cone"

	if dir.x == 0 or dir.y == 0:
		var side: Vector2i = Vector2i(dir.y, dir.x)
		for forward in range(1, 4):
			for lateral in range(-1, 2):
				if cone and absi(lateral) > int(forward / 2.0):
					continue
				tiles.append(player_grid_position + dir * forward + side * lateral)
	else:
		for a in range(1, 4):
			for b in range(1, 4):
				if cone and a + b > 4:
					continue
				tiles.append(player_grid_position + Vector2i(a * dir.x, b * dir.y))

	return tiles


# SUPPORT KE NPC (T-104). NPC TUMBANG TIDAK BISA DIPILIH
func ally_in_spell_range(ally: Dictionary, id: String) -> bool:

	return (
		int(ally["hp"]) > 0
		and tile_distance(player_grid_position, ally["grid_position"]) <= spell_range(id)
		and has_line_of_sight(player_grid_position, ally["grid_position"]))


# SASARAN HEAL YANG TERLUKA; {} = PEMAIN
func heal_candidates(id: String) -> Array[Dictionary]:

	var result: Array[Dictionary] = []

	if GameManager.get_player_stat("hp") < GameManager.get_player_stat("max_hp"):
		result.append({})

	for ally in allies:
		if ally_in_spell_range(ally, id) and int(ally["hp"]) < int(ally["max_hp"]):
			result.append(ally)

	return result


# DEFAULT: SASARAN DENGAN SISA HP PALING KECIL (PERSENTASE)
func default_heal_target(id: String) -> Dictionary:

	var best: Dictionary = {}
	var lowest: float = 2.0

	for target in heal_candidates(id):
		var ratio: float = (
			float(GameManager.get_player_stat("hp")) / GameManager.get_player_stat("max_hp")
			if target.is_empty() else float(target["hp"]) / int(target["max_hp"]))
		if ratio < lowest:
			best = target
			lowest = ratio

	return best


# BLESS: PEMAIN + NPC DALAM JANGKAUAN, TOTAL MAKSIMAL max_targets (3)
func bless_candidates() -> Array[Dictionary]:

	var result: Array[Dictionary] = []
	var limit: int = int(SpellData.SPELL_DATABASE["bless"]["max_targets"]) - 1

	for ally in allies:
		if result.size() < limit and ally_in_spell_range(ally, "bless"):
			result.append(ally)

	return result


func ally_bless_die(ally: Dictionary) -> int:

	if concentration == "bless" and blessed_allies.any(
			func(other: Dictionary) -> bool: return is_same(other, ally)):
		return int(dice.roll(1, 4)["total"])
	return 0


func heal_ally(ally: Dictionary, amount: int) -> int:

	var before: int = int(ally["hp"])
	ally["hp"] = mini(int(ally["max_hp"]), before + amount)
	return int(ally["hp"]) - before


# MUSUH YANG TERKENA BILA SPELL DIARAHKAN KE enemy. KOSONG = TARGET TIDAK SAH
func spell_targets(id: String, enemy: Dictionary) -> Array[Dictionary]:

	var spell: Dictionary = SpellData.SPELL_DATABASE[id]
	var result: Array[Dictionary] = []

	if int(enemy["hp"]) <= 0:
		return result

	if spell.has("area"):
		var tiles: Array[Vector2i] = area_tiles(spell["area"]["shape"], enemy["grid_position"])

		if not tiles.has(enemy["grid_position"]):
			return result

		for other in enemies:
			if (int(other["hp"]) > 0 and tiles.has(other["grid_position"])
					and has_line_of_sight(player_grid_position, other["grid_position"])):
				result.append(other)

		if not result.any(func(other: Dictionary) -> bool: return is_same(other, enemy)):
			result.clear()

	elif (get_distance_to_player(enemy) <= spell_range(id)
			and has_line_of_sight(player_grid_position, enemy["grid_position"])):
		result.append(enemy)

	return result


# MUSUH TERPILIH BILA BISA; KALAU TIDAK, MUSUH PERTAMA YANG BISA. -1 = TIDAK ADA
func find_spell_target(id: String) -> int:

	if not spell_targets(id, get_selected_enemy()).is_empty():
		return selected_enemy_index

	for i in range(enemies.size()):
		if not spell_targets(id, enemies[i]).is_empty():
			return i

	return -1


func request_spell(id: String) -> void:

	if current_turn_phase != PHASE_PLAYER or cmd_state == CmdState.MOVING:
		return
	if not (known_spells("action").has(id) or known_spells("bonus_action").has(id)):
		return

	var reason: String = spell_block_reason(id)

	if reason != "":
		combat_message = reason
		return

	if not is_self_spell(id):
		selected_enemy_index = find_spell_target(id)
		enemy_status_visible = true

	support_target = default_heal_target(id) if SpellData.SPELL_DATABASE[id].has("heal_dice") else {}

	combat_message = "Cast %s? Confirm or Cancel." % SpellData.SPELL_DATABASE[id]["name"]
	change_state(CmdState.CONFIRM_ATTACK)
	pending_spell = id
	focus_target()


func retarget_spell(tile: Vector2i) -> void:

	# HEAL: TAP NPC ATAU TOKEN SENDIRI UNTUK GANTI SASARAN
	if SpellData.SPELL_DATABASE[pending_spell].has("heal_dice"):
		var wanted: int = find_ally_at(tile)
		for target in heal_candidates(pending_spell):
			if ((target.is_empty() and tile == player_grid_position)
					or (wanted != -1 and is_same(target, allies[wanted]))):
				support_target = target
				focus_target()
				return
		return

	var index: int = find_enemy_at(tile)

	if index == -1 or is_self_spell(pending_spell):
		return

	if spell_targets(pending_spell, enemies[index]).is_empty():
		combat_message = "Target is out of range!"
		return

	selected_enemy_index = index
	focus_target()


# KAMERA KE SASARAN YANG SEDANG DIPILIH
func focus_target() -> void:

	if pending_spell != "" and SpellData.SPELL_DATABASE[pending_spell].has("heal_dice"):
		focus_on(player_pixel_position if support_target.is_empty()
			else grid_to_pixel(support_target["grid_position"]))
	elif pending_spell != "" and is_self_spell(pending_spell):
		focus_on_player()
	else:
		focus_on(grid_to_pixel(get_selected_enemy()["grid_position"]))


# SEMUA SASARAN YANG SAH: {"index": musuh} ATAU {"unit": kawan}, URUT KIRI KE KANAN
func target_choices() -> Array[Dictionary]:

	var choices: Array[Dictionary] = []

	if cmd_state != CmdState.CONFIRM_ATTACK:
		return choices

	if pending_spell != "" and SpellData.SPELL_DATABASE[pending_spell].has("heal_dice"):
		for unit in heal_candidates(pending_spell):
			choices.append({"unit": unit,
				"tile": player_grid_position if unit.is_empty() else unit["grid_position"]})
	elif pending_spell == "" or not is_self_spell(pending_spell):
		for i in range(enemies.size()):
			var valid: bool = (can_attack_enemy(enemies[i]) if pending_spell == ""
				else not spell_targets(pending_spell, enemies[i]).is_empty())
			if valid:
				choices.append({"index": i, "tile": enemies[i]["grid_position"]})

	choices.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		return a["tile"].x < b["tile"].x or (a["tile"].x == b["tile"].x and a["tile"].y < b["tile"].y))

	return choices


# POSISI SASARAN SEKARANG DI DAFTAR; -1 = TIDAK ADA
func target_position_in(choices: Array[Dictionary]) -> int:

	for i in range(choices.size()):
		if choices[i].has("index"):
			if choices[i]["index"] == selected_enemy_index:
				return i
		elif is_same(choices[i]["unit"], support_target) or (
				choices[i]["unit"].is_empty() and support_target.is_empty()):
			return i

	return -1


func cycle_target(step: int) -> void:

	var choices: Array[Dictionary] = target_choices()

	if choices.size() < 2:
		return

	var next: Dictionary = choices[wrapi(target_position_in(choices) + step, 0, choices.size())]

	if next.has("index"):
		selected_enemy_index = next["index"]
		enemy_status_visible = true
		if pending_spell == "":
			combat_message = "Attack %s? Confirm or Cancel." % str(get_selected_enemy()["name"])
	else:
		support_target = next["unit"]

	focus_target()
	queue_redraw()


# KETERANGAN DI PANEL KONTEKS UNTUK SERANGAN SENJATA / BEAST
func attack_info(enemy: Dictionary) -> String:

	var bonus: int = weapon_attack_bonus()
	var damage: String = weapon_damage_dice()
	var tags: Array[String] = []

	if beast_hp > 0:
		var plan: Array = attack_plan(enemy)
		bonus = int(plan[0]["bonus"])
		var parts: Array[String] = []
		for attack in plan:
			parts.append("%s %s" % [attack["name"], attack["damage"]])
		damage = " + ".join(parts)
		if charge_ready(enemy):
			tags.append("POUNCE" if BEASTS[beast_id].has("pounce") else "CHARGE")

	if enemy.get("prone", false):
		tags.append("PRONE")
	if is_hiding:
		tags.append("HIDDEN")

	var distance: int = get_distance_to_player(enemy)
	var text: String = "%s  HP %d/%d\nd20 +%d vs AC %d\n%s\n%d %s%s" % [
		enemy["name"], shown_hp(enemy), int(enemy["max_hp"]), bonus, int(enemy["ac"]), damage,
		distance, "tile" if distance == 1 else "tiles",
		"" if tags.is_empty() else "  " + " ".join(tags)]

	var mode: String = attack_mode(player_has_advantage(enemy), has_player_disadvantage(enemy))
	if mode != "normal":
		text += " (%s)" % mode

	return text


# BARIS KEDUA UNTUK SPELL: ANGKA LEMPARAN DAN KONDISI SASARAN
func spell_info() -> String:

	var spell: Dictionary = SpellData.SPELL_DATABASE[pending_spell]
	var numbers: Dictionary = spell_numbers()

	if spell.has("heal_dice"):
		var hp: String = ("%d/%d" % [shown_hp({}), GameManager.get_player_stat("max_hp")]
			if support_target.is_empty()
			else "%d/%d" % [shown_hp(support_target), int(support_target["max_hp"])])
		return "\nHeal %s%+d  |  HP %s" % [spell["heal_dice"], int(numbers["mod"]), hp]

	if is_self_spell(pending_spell):
		return ""

	var enemy: Dictionary = get_selected_enemy()
	var text: String = "\nHP %d/%d" % [shown_hp(enemy), int(enemy["max_hp"])]

	if spell.has("attack"):
		text += "  |  d20 +%d vs AC %d" % [int(numbers["spell_attack_bonus"]), int(enemy["ac"])]
	elif spell.has("save_ability"):
		text += "  |  %s save DC %d" % [
			str(spell["save_ability"]).to_upper(), int(numbers["spell_save_dc"])]

	if spell.has("damage_dice"):
		text += "\n%s" % spell["damage_dice"]

	return text


func spell_confirm_text() -> String:

	var spell: Dictionary = SpellData.SPELL_DATABASE[pending_spell]

	if spell.has("roll_bonus_dice"):
		var names: Array[String] = ["YOU"]
		for ally in bless_candidates():
			names.append(str(ally["name"]))
		return "%s: %s?" % [spell["name"], ", ".join(names)]

	if is_self_spell(pending_spell):
		if support_target.is_empty():
			return "%s (yourself)?" % spell["name"]
		return "%s -> %s?" % [spell["name"], support_target["name"]]

	if spell.has("area"):
		return "%s: hits %d" % [
			spell["name"], spell_targets(pending_spell, get_selected_enemy()).size()]

	return "%s -> %s?" % [spell["name"], get_selected_enemy()["name"]]


func draw_spell_area() -> void:

	if pending_spell == "" or not SpellData.SPELL_DATABASE[pending_spell].has("area"):
		return

	var shape: String = SpellData.SPELL_DATABASE[pending_spell]["area"]["shape"]

	for tile in area_tiles(shape, get_selected_enemy()["grid_position"]):
		if is_inside_grid(tile):
			draw_rect(tile_to_rect(tile).grow(-4.0), Color(1.0, 0.45, 0.1, 0.35))


# {"spell_attack_bonus", "spell_save_dc", "mod"}
func spell_numbers() -> Dictionary:

	# DIHITUNG LANGSUNG: PALADIN / RANGER DITANDAI spellcasting = false DI LEVEL 1
	var data: Dictionary = GameManager.get_player_data()
	var ability: String = StatBuilder.class_record(GameManager.selected_class)["spellcasting_ability"]
	var mod: int = StatBuilder.modifier(data["abilities"][ability])
	var proficiency: int = StatBuilder.proficiency_bonus(data["level"])

	return {
		"spell_attack_bonus": mod + proficiency,
		"spell_save_dc": 8 + mod + proficiency,
		"mod": mod}


func cast_spell(id: String) -> void:

	if current_turn_phase != PHASE_PLAYER or spell_block_reason(id) != "":
		return

	var spell: Dictionary = SpellData.SPELL_DATABASE[id]
	var targets: Array[Dictionary] = []

	if not is_self_spell(id):
		targets = spell_targets(id, get_selected_enemy())
		if targets.is_empty():
			combat_message = "Target is out of range!"
			return

	if int(spell["level"]) > 0 and not is_free_recast(id):
		spend_slot()

	if spell["casting_time"] == "bonus_action":
		bonus_action_used = true
		cast_bonus_spell = true
	else:
		player_attack_used = true
		cast_leveled_action = int(spell["level"]) > 0

	var numbers: Dictionary = spell_numbers()
	var text: String = str(spell["name"])

	if spell.has("heal_dice"):
		var amount: int = maxi(0, int(dice.damage(spell["heal_dice"])["total"]) + int(numbers["mod"]))
		var healed: int = 0
		var where: Vector2 = player_pixel_position
		if support_target.is_empty():
			healed = heal_from_outside(amount)
		else:
			healed = heal_ally(support_target, amount)
			where = grid_to_pixel(support_target["grid_position"])
			text += " -> %s" % support_target["name"]
		show_heal_effect(where)
		show_floating_text(where, "+%d" % healed, Color(0.4, 1.0, 0.5))
		sfx.play("heal")
		text += " | +%d HP" % healed

	elif spell.has("roll_bonus_dice"):
		start_concentration("bless")
		blessed_allies = bless_candidates()
		bless_rounds = BLESS_ROUNDS
		sfx.play("heal")
		text += " | +1d4 attacks and saves"

	elif spell.has("extra_damage_dice"):
		start_concentration("hunters_mark")
		marked_enemy = targets[0]
		text += " | %s marked, +1d6 weapon damage" % targets[0]["name"]

	elif spell.get("auto_hit", false):
		var total: int = 0
		for i in range(int(spell["projectiles"])):
			total += int(dice.damage(spell["damage_dice"])["total"])
		sfx.play_attack(GameManager.selected_class, true)
		var delay: float = 0.0
		for i in range(int(spell["projectiles"])):
			delay = play_projectile(player_pixel_position,
				grid_to_pixel(targets[0]["grid_position"]), COLOR_SPELL, i * 0.07)
		text += " | " + damage_by_spell(targets[0], total, delay)

	elif spell.has("attack"):
		text += " | " + await spell_attack(spell, targets[0], numbers)

	else:
		sfx.play_attack(GameManager.selected_class, true)
		var rolled: int = int(dice.damage(spell["damage_dice"])["total"])
		var parts: Array[String] = []
		for target in targets:
			parts.append(spell_save(spell, target, int(numbers["spell_save_dc"]), rolled))
		text += " | " + " | ".join(parts)

	combat_message = text
	print("SPELL: ", text)
	after_player_damage_dealt()


func spell_attack(spell: Dictionary, enemy: Dictionary, numbers: Dictionary) -> String:

	var mode: String = attack_mode(player_has_advantage(enemy),
		is_enemy_adjacent_to_player() or is_prone_far(enemy, player_grid_position))
	enemy["guided_until"] = 0
	is_hiding = false
	var bless: int = bless_die()
	var result: Dictionary = dice.attack_test(
		int(numbers["spell_attack_bonus"]) + bless, int(enemy["ac"]), mode)
	await show_player_die(result["chosen"])

	sfx.play_attack(GameManager.selected_class, result["success"])
	var delay: float = play_projectile(player_pixel_position,
		grid_to_pixel(enemy["grid_position"]), SPELL_COLORS.get(spell["id"], COLOR_SPELL))

	if not result["success"]:
		show_floating_text(grid_to_pixel(enemy["grid_position"]), tr("MISS"), Color(0.85, 0.85, 0.9), delay)
		return Dice.describe(result)

	var damage: int = dice.damage(spell["damage_dice"], result["critical"])["total"]
	var invoked: bool = spell["id"] == "eldritch_blast" and has_feature("eldritch_invocations")

	if invoked: # Agonizing Blast
		damage += int(numbers["mod"])

	if spell.has("speed_penalty_tiles"):
		enemy["slowed"] = true

	if spell.has("next_attack_against_target"):
		enemy["guided_until"] = current_turn_number + 1

	if result["critical"]:
		shake_screen(delay)

	var text: String = "%s, %s" % [Dice.describe(result), damage_by_spell(enemy, damage, delay, SPELL_COLORS.get(spell["id"], COLOR_SPELL))]

	if invoked and int(enemy["hp"]) > 0: # Repelling Blast
		push_enemy(enemy, REPELLING_BLAST_TILES)

	return text


func spell_save(spell: Dictionary, enemy: Dictionary, dc: int, rolled: int) -> String:

	var ability: String = spell["save_ability"]
	var bonus: int = int(enemy.get("dex_mod", 0)) if ability == "dex" else int(
		ENEMY_SAVES.get(enemy.get("id", ""), {}).get(ability, 0))
	var total: int = int(dice.roll(1, 20, bonus)["total"])
	var saved: bool = total >= dc
	var damage: int = rolled
	var delay: float = play_projectile(player_pixel_position,
		grid_to_pixel(enemy["grid_position"]), SPELL_COLORS.get(spell["id"], COLOR_SPELL))

	if saved:
		damage = int(rolled / 2.0) if spell["save_success"] == "half" else 0

	var text: String = "%s %s save %d vs DC %d %s" % [
		enemy["name"], ability.to_upper(), total, dc, "OK" if saved else "FAIL"]

	if damage <= 0:
		show_floating_text(grid_to_pixel(enemy["grid_position"]), tr("MISS"), Color(0.85, 0.85, 0.9), delay)
		return text

	text += ", " + damage_by_spell(
		enemy, damage, delay, SPELL_COLORS.get(spell["id"], COLOR_SPELL))

	if not saved and int(enemy["hp"]) > 0:
		if spell.has("push_tiles"):
			push_enemy(enemy, int(spell["push_tiles"]))
		if spell.has("target_next_attack"):
			enemy["mocked"] = true

	return text


func damage_by_spell(
		enemy: Dictionary, damage: int, delay: float = 0.0, color: Color = COLOR_SPELL) -> String:

	var was_alive: bool = int(enemy["hp"]) > 0
	var hp_before: int = int(enemy["hp"])
	enemy["hp"] = maxi(0, int(enemy["hp"]) - damage)
	hold_hp(enemy, hp_before - int(enemy["hp"]), delay)
	show_hit_effect(grid_to_pixel(enemy["grid_position"]), delay)
	show_impact(grid_to_pixel(enemy["grid_position"]), "magic", player_pixel_position, delay, color)
	show_floating_text(grid_to_pixel(enemy["grid_position"]), "-%d" % damage, Color(1.0, 0.9, 0.2), delay)
	if was_alive and int(enemy["hp"]) <= 0:
		fade_unit(enemy, delay)

	var text: String = "%d damage" % damage

	if int(enemy["hp"]) <= 0:
		text += ", %s DEFEATED!" % str(enemy["name"]).to_upper()

	return text


# DORONG MENJAUH (TIDAK MEMICU OPPORTUNITY ATTACK)
func push_enemy(enemy: Dictionary, tiles: int) -> void:

	var away: Vector2i = (enemy["grid_position"] - player_grid_position).sign()

	for i in range(tiles):
		var next_tile: Vector2i = enemy["grid_position"] + away
		if not is_tile_walkable(next_tile) or next_tile == player_grid_position:
			return
		enemy["grid_position"] = next_tile


func after_player_damage_dealt() -> void:

	if get_living_enemy_count() == 0:
		end_combat(PHASE_VICTORY)
	elif int(get_selected_enemy()["hp"]) <= 0:
		enemy_status_visible = false
		select_living_enemy()

	queue_redraw()


# ---------- EFEK PADA SERANGAN SENJATA DAN SERANGAN MUSUH ----------

func bless_die() -> int:

	return int(dice.roll(1, 4)["total"]) if concentration == "bless" else 0


func is_guided(enemy: Dictionary) -> bool:

	return int(enemy.get("guided_until", 0)) >= current_turn_number


func weapon_attack_roll(enemy: Dictionary) -> Dictionary:

	var mode: String = attack_mode(player_has_advantage(enemy), has_player_disadvantage(enemy))
	enemy["guided_until"] = 0
	is_hiding = false
	var bless: int = bless_die()

	var result: Dictionary = dice.attack_test(
		weapon_attack_bonus() + bless, int(enemy["ac"]), mode)
	result["mode"] = mode # dipakai Sneak Attack

	return result


func weapon_damage(enemy: Dictionary, critical: bool) -> int:

	var damage: int = dice.damage(weapon_damage_dice(), critical)["total"]

	if concentration == "hunters_mark" and is_same(marked_enemy, enemy):
		damage += int(dice.damage("1d6", critical)["total"])

	if raging:
		damage += int(feature_value("rage", "damage_bonus", 0))

	return damage


# TAMPILKAN DADU DENGAN ANGKA YANG SUDAH DIDAPAT, TUNGGU SAMPAI SELESAI / DI-SKIP.
# DAMAGE, LOG, DAN GILIRAN DIPROSES SESUDAH "await" INI
func show_player_die(value: int) -> void:

	if hud == null or (DisplayServer.get_name() == "headless" and not dice_in_headless):
		return

	dice_rolling = true
	hud.play_d20(value)
	await hud.dice_finished
	dice_rolling = false


# ADVANTAGE DAN DISADVANTAGE SALING MENIADAKAN (SRD)
static func attack_mode(advantage: bool, disadvantage: bool) -> String:

	if advantage == disadvantage:
		return "normal"

	return "advantage" if advantage else "disadvantage"


func enemy_attack_roll(enemy: Dictionary, ranged_adjacent: bool) -> Dictionary:

	var mode: String = attack_mode(reckless, ranged_adjacent or dodging
		or enemy.get("mocked", false) or enemy.get("prone", false))
	enemy["mocked"] = false
	var ac: int = player_ac() + (5 if shield_active else 0)
	var result: Dictionary = dice.attack_test(int(enemy["attack_bonus"]), ac, mode)

	if shield_would_block(result):
		spend_slot()
		player_reaction_used = true
		shield_active = true
		show_floating_text(player_pixel_position, tr("SHIELD!"), Color(0.5, 0.7, 1.0))
		print("REACTION: SHIELD")
		result = Dice.resolve_attack(result["rolls"], int(enemy["attack_bonus"]), ac + 5, mode)

	return result


# SHIELD HANYA DIPAKAI BILA +5 AC BENAR-BENAR MENGUBAH KENA JADI MELESET
func shield_would_block(result: Dictionary) -> bool:

	return (
		shield_auto
		and not shield_active
		and reaction_spell_ready("shield")
		and result["success"]
		and not result["critical"]
		and int(result["total"]) < int(result["target"]) + 5)


func reaction_spell_ready(id: String) -> bool:

	return (
		not player_reaction_used
		and slots_left() > 0
		and knows_reaction(id)
		and not (current_turn_phase == PHASE_PLAYER and cast_bonus_spell))


# DIPANGGIL SESUDAH PEMAIN KENA DAMAGE: CONCENTRATION, LALU HELLISH REBUKE
func on_player_damaged(damage: int, source: Dictionary) -> String:

	var text: String = ""

	if concentration != "":
		if GameManager.get_player_stat("hp") <= 0:
			end_concentration()
		else:
			var dc: int = maxi(10, int(damage / 2.0))
			var save: Dictionary = dice.roll(1, 20, player_save_bonus("con") + bless_die())
			await show_player_die(save["rolls"][0])
			if int(save["total"]) < dc:
				text += " (concentration lost)"
				end_concentration()

	if (GameManager.get_player_stat("hp") > 0
			and rebuke_auto
			and reaction_spell_ready("hellish_rebuke")
			and int(source["hp"]) > 0
			and get_distance_to_player(source) <= spell_range("hellish_rebuke")
			and has_line_of_sight(player_grid_position, source["grid_position"])):
		spend_slot()
		player_reaction_used = true
		var spell: Dictionary = SpellData.SPELL_DATABASE["hellish_rebuke"]
		var rolled: int = int(dice.damage(spell["damage_dice"])["total"])
		text += " | Hellish Rebuke: " + spell_save(
			spell, source, int(spell_numbers()["spell_save_dc"]), rolled)

	return text


func start_concentration(id: String) -> void:

	end_concentration()
	concentration = id


func end_concentration() -> void:

	concentration = ""
	blessed_allies = []
	bless_rounds = 0
	marked_enemy = {}


func start_turn_spell_effects() -> void:

	bonus_action_used = false
	cast_bonus_spell = false
	cast_leveled_action = false
	shield_active = false

	for enemy in enemies:
		enemy["slowed"] = false

	if bless_rounds > 0:
		bless_rounds -= 1
		if bless_rounds == 0:
			end_concentration()


# ==================================================
# 7B. BONUS ACTION
# ==================================================

# ALASAN SECOND WIND TIDAK BISA DIPAKAI ("" = BISA)

func get_second_wind_block_reason() -> String:

	if second_wind_used:
		return tr("Already used this combat")

	if GameManager.get_player_stat("hp") >= GameManager.get_player_stat("max_hp"):
		return tr("HP is full")

	return ""


# DAFTAR UNTUK HUD (KONTRAK T-004)

func get_bonus_actions() -> Array[Dictionary]:

	var actions: Array[Dictionary] = []

	if has_second_wind:

		var reason: String = get_second_wind_block_reason()

		actions.append({
			"id": "second_wind",
			"name": tr("Second Wind"),
			"enabled": reason == "",
			"reason": reason})

	if GameManager.selected_class == "Barbarian":
		actions.append(feature_entry(
			"rage", "%s (%d/%d)" % [tr("RAGE"),
				int(feature_value("rage", "uses_per_long_rest", 0)) - rage_uses_spent,
				int(feature_value("rage", "uses_per_long_rest", 0))],
			get_rage_block_reason()))

	if GameManager.selected_class == "Monk":
		actions.append(feature_entry(
			"unarmed_strike", tr("UNARMED STRIKE"), get_unarmed_block_reason()))

	append_level_2_bonus_actions(actions)

	for id in known_spells("bonus_action"):
		actions.append(feature_entry(
			"spell:" + id,
			str(SpellData.SPELL_DATABASE[id]["name"]) + slot_suffix(),
			spell_block_reason(id)))

	append_supply_actions(actions)
	append_berry_action(actions)

	return actions


# BEKAL (T-141): POTION DAN BERRY, TOMBOL HANYA MUNCUL SELAMA MASIH PUNYA
func append_supply_actions(actions: Array[Dictionary]) -> void:

	var potions: int = GameManager.get_item_qty("potion_of_healing")
	if potions > 0:
		actions.append(feature_entry(
			"potion", "%s x%d" % [tr("POTION"), potions], get_potion_block_reason()))


# GOODBERRY (SRD 5.2.1): MAKAN 1 BERRY = BONUS ACTION, PULIH 1 HP
func append_berry_action(actions: Array[Dictionary]) -> void:

	var berries: int = GameManager.get_item_qty("healing_berries")
	if berries > 0:
		actions.append(feature_entry(
			"berry", "%s x%d" % [tr("BERRY"), berries], get_berry_block_reason()))


func use_second_wind() -> void:

	if current_turn_phase != PHASE_PLAYER or cmd_state == CmdState.MOVING:
		return

	if not has_second_wind:
		return

	var reason: String = get_second_wind_block_reason()

	if reason != "":
		combat_message = reason
		queue_redraw()
		return

	second_wind_used = true

	var dice_roll: int = dice.roll(1, 10)["total"]
	var level: int = GameManager.get_player_stat("level")
	var hp_before: int = GameManager.get_player_stat("hp")

	GameManager.heal_player(dice_roll + level)
	sfx.play("heal")

	var healed: int = GameManager.get_player_stat("hp") - hp_before

	show_heal_effect(player_pixel_position)
	show_floating_text(
		player_pixel_position,
		"+%d" % healed,
		Color(0.4, 1.0, 0.5))

	combat_message = tr("Second Wind: roll %d + level %d | +%d HP") % [
		dice_roll,
		level,
		healed]

	print("SECOND WIND: ", dice_roll, " + ", level, " | HEALED: ", healed)

	# TUTUP SUBMENU; ACTION DAN SISA GERAK TIDAK TERPAKAI

	change_state(CmdState.MOVE_SELECT)


# ==================================================
# 7C. POTION DAN FITUR CLASS (T-124, SRD 5.1)
# ==================================================

# MINUM POTION = BONUS ACTION (T-141)
func get_potion_block_reason() -> String:

	if beast_hp > 0:
		return tr("Not in beast form")

	if bonus_action_used:
		return tr("Bonus action used")

	if GameManager.get_player_stat("hp") >= GameManager.get_player_stat("max_hp"):
		return tr("HP is full")

	return ""


func get_berry_block_reason() -> String:

	if beast_hp > 0:
		return tr("Not in beast form")

	if bonus_action_used:
		return tr("Bonus used")

	if GameManager.get_player_stat("hp") >= GameManager.get_player_stat("max_hp"):
		return tr("HP is full")

	return ""


func use_potion_action() -> void:

	use_supply("potion_of_healing")


# BERRY: BOLEH LEBIH DARI 1 DALAM SATU BONUS ACTION (ATURAN DIRECTOR)
func berry_max_count() -> int:

	var heal: int = maxi(1, int(ItemDatabase.ITEM_DATABASE["healing_berries"]["heal_flat"]))
	var missing: int = GameManager.get_player_stat("max_hp") - GameManager.get_player_stat("hp")

	return mini(GameManager.get_item_qty("healing_berries"), ceili(missing / float(heal)))


func open_berry_prompt() -> void:

	if current_turn_phase != PHASE_PLAYER or cmd_state == CmdState.MOVING or dice_rolling:
		return

	var reason: String = get_berry_block_reason()

	if reason != "" or berry_max_count() <= 0:
		combat_message = reason
		return

	change_state(CmdState.MOVE_SELECT)
	berry_prompt = 1


func eat_berries() -> void:

	var count: int = berry_prompt
	berry_prompt = 0
	use_supply("healing_berries", count)


# 1 POTION, ATAU count BERRY, PER BONUS ACTION
func use_supply(item_id: String, count: int = 1) -> void:

	if current_turn_phase != PHASE_PLAYER or cmd_state == CmdState.MOVING or dice_rolling:
		return

	var berry: bool = item_id == "healing_berries"
	var reason: String = get_berry_block_reason() if berry else get_potion_block_reason()

	if reason != "":
		combat_message = reason
		queue_redraw()
		return

	var hp_before: int = GameManager.get_player_stat("hp")
	var used: int = 0

	if berry:
		count = clampi(count, 1, berry_max_count())
		for i in range(count):
			used += GameManager.use_berry()
	else:
		used = GameManager.use_potion(dice)

	if used == 0:
		return

	bonus_action_used = true

	var healed: int = GameManager.get_player_stat("hp") - hp_before

	sfx.play("heal")
	show_heal_effect(player_pixel_position)
	show_floating_text(player_pixel_position, "+%d" % healed, Color(0.4, 1.0, 0.5))
	combat_message = (tr("Healing Berries x%d: +%d HP") % [count, healed] if berry
		else tr("Potion of Healing: +%d HP") % healed)
	print("SUPPLY ", item_id, " | HEALED: ", healed)
	change_state(CmdState.MOVE_SELECT)


# RAGE = BONUS ACTION: +2 DAMAGE MELEE, SETENGAH DAMAGE SENJATA YANG DITERIMA
func get_rage_block_reason() -> String:

	if raging:
		return tr("Already raging")

	if rage_uses_spent >= int(feature_value("rage", "uses_per_long_rest", 0)):
		return tr("No Rage uses left")

	if bonus_action_used:
		return tr("Bonus action used")

	return ""


func use_rage() -> void:

	if GameManager.selected_class != "Barbarian":
		return

	var reason: String = get_rage_block_reason()

	if reason != "":
		combat_message = reason
		return

	raging = true
	rage_rounds = int(feature_value("rage", "duration_rounds", 10))
	rage_uses_spent += 1
	bonus_action_used = true
	show_floating_text(player_pixel_position, tr("RAGE!"), Color(1.0, 0.45, 0.2))
	combat_message = tr("Rage! +2 melee damage, weapon damage halved")
	print("RAGE | USES SPENT: ", rage_uses_spent)
	change_state(CmdState.MOVE_SELECT)


# SRD: RAGE BERAKHIR BILA GILIRAN HABIS TANPA MENYERANG DAN TANPA KENA DAMAGE
# SEJAK GILIRAN SEBELUMNYA, ATAU SESUDAH 1 MENIT. true = BARU SAJA BERAKHIR
func update_rage_at_turn_end() -> bool:

	var active: bool = attacked_since_last_turn or damaged_since_last_turn
	attacked_since_last_turn = false
	damaged_since_last_turn = false

	if not raging:
		return false

	rage_rounds -= 1
	raging = active and rage_rounds > 0

	return not raging


# DAMAGE DARI SENJATA MUSUH (SEMUA SERANGAN MUSUH SAAT INI). HASIL = YANG DITERIMA
func damage_player(amount: int) -> int:

	if raging:
		amount = int(amount / 2.0)

	if amount > 0:
		damaged_since_last_turn = true
		is_hiding = false

	# BENTUK BEAST MENAHAN DAMAGE DULU, SISANYA KE HP DRUID
	var absorbed: int = mini(amount, beast_hp)
	var through: int = amount - absorbed

	# BOAR - RELENTLESS: DAMAGE <= 7 YANG AKAN MENJATUHKAN MENYISAKAN 1 HP
	if (beast_hp > 0 and not relentless_used and amount >= beast_hp
			and amount <= int(BEASTS[beast_id].get("relentless", -1))):
		relentless_used = true
		absorbed = beast_hp - 1
		through = 0
		show_floating_text(player_pixel_position + Vector2(0, -26), tr("RELENTLESS!"), COLOR_BEAST_BAR)

	beast_absorbed_last = absorbed

	if absorbed > 0:
		beast_hp -= absorbed
		if beast_hp == 0:
			end_wild_shape()

	GameManager.take_damage(through)

	return amount


# SNEAK ATTACK: SENJATA FINESSE / RANGED, DAN ADVANTAGE, ATAU ADA KAWAN DI
# SEBELAH TARGET TANPA DISADVANTAGE. 1x PER GILIRAN SUDAH TERJAMIN: HANYA 1
# SERANGAN DI GILIRAN SENDIRI DAN 1 REACTION DI GILIRAN LAIN
func sneak_attack_damage(enemy: Dictionary, result: Dictionary) -> int:

	if GameManager.selected_class != "Rogue":
		return 0

	var weapon: Dictionary = GameManager.player_data.get("weapon", {})

	if not (weapon.get("finesse", false) or weapon.get("ranged", false)):
		return 0

	var ally_adjacent: bool = allies.any(
		func(ally: Dictionary) -> bool:
			return int(ally["hp"]) > 0 and tile_distance(ally["grid_position"], enemy["grid_position"]) <= 1)

	if not (result["mode"] == "advantage" or (ally_adjacent and result["mode"] != "disadvantage")):
		return 0

	return int(dice.damage(
		str(feature_value("sneak_attack", "damage_dice", "1d6")), result["critical"])["total"])


# MARTIAL ARTS: SESUDAH ACTION ATTACK DENGAN SENJATA MONK (QUARTERSTAFF),
# 1 PUKULAN TANGAN KOSONG SEBAGAI BONUS ACTION. -1 = TIDAK ADA MUSUH DI SEBELAH
func find_unarmed_target() -> int:

	var order: Array = [selected_enemy_index]
	order.append_array(range(enemies.size()))

	for i in order:
		var enemy: Dictionary = enemies[i]
		if (int(enemy["hp"]) > 0 and get_distance_to_player(enemy) <= 1
				and has_line_of_sight(player_grid_position, enemy["grid_position"])):
			return i

	return -1


func get_unarmed_block_reason() -> String:

	if bonus_action_used:
		return tr("Bonus action used")

	if not weapon_attack_action_used:
		return tr("Attack first")

	if find_unarmed_target() == -1:
		return tr("No target in range")

	return ""


func use_unarmed_strike() -> void:

	if GameManager.selected_class != "Monk" or dice_rolling:
		return

	var reason: String = get_unarmed_block_reason()

	if reason != "":
		combat_message = reason
		return

	bonus_action_used = true
	await unarmed_attack()


# SATU PUKULAN TANGAN KOSONG KE MUSUH DI SEBELAH (MARTIAL ARTS DAN FLURRY)
func unarmed_attack() -> void:

	selected_enemy_index = find_unarmed_target()
	enemy_status_visible = true
	change_state(CmdState.MOVE_SELECT)

	var enemy: Dictionary = get_selected_enemy()
	var data: Dictionary = GameManager.get_player_data()
	var modifier: int = maxi(
		StatBuilder.modifier(data["abilities"]["str"]),
		StatBuilder.modifier(data["abilities"]["dex"]))
	var mode: String = attack_mode(player_has_advantage(enemy), false)
	enemy["guided_until"] = 0
	is_hiding = false
	var result: Dictionary = dice.attack_test(
		modifier + StatBuilder.proficiency_bonus(data["level"]) + bless_die(), int(enemy["ac"]), mode)
	await show_player_die(result["chosen"])

	sfx.play_attack("", result["success"])
	var delay: float = animate_attack(
		{}, player_pixel_position, grid_to_pixel(enemy["grid_position"]), false)

	if result["success"] and result["critical"]:
		shake_screen(delay)

	var damage: int = 0

	if result["success"]:
		damage = maxi(0, int(dice.damage("%s%+d" % [str(feature_value("martial_arts", "damage_die", "1d4")), modifier], result["critical"])["total"]))

	combat_message = "%s %s%s" % [
		tr("UNARMED STRIKE"), Dice.describe(result),
		apply_unit_damage(enemy, damage, Color(1.0, 0.9, 0.2), delay, "blunt", player_pixel_position)]
	print(combat_message)
	after_player_damage_dealt()


# ==================================================
# 7D. FITUR LEVEL 2 (T-131, SRD 5.1)
# "Short rest" belum ada di game: pemakaian terisi lagi tiap combat. Level 2
# baru tercapai sesudah long rest, dan cuma E3 yang dimainkan di level itu.
# ==================================================

func append_level_2_bonus_actions(actions: Array[Dictionary]) -> void:

	var spent: String = tr("Bonus action used") if bonus_action_used else ""

	if has_feature("reckless_attack"):
		actions.append(feature_entry("reckless", tr("RECKLESS ATTACK"), get_reckless_block_reason()))

	if has_feature("action_surge"):
		actions.append(feature_entry("action_surge", tr("ACTION SURGE"), get_action_surge_block_reason()))

	if has_feature("ki"):
		var ki: String = " %d/%d" % [ki_left(), int(feature_value("ki", "points", 0))]
		actions.append(feature_entry("flurry", tr("FLURRY") + ki, get_flurry_block_reason()))
		actions.append(feature_entry(
			"patient_defense", tr("DEFENSE") + ki, get_ki_block_reason()))
		actions.append(feature_entry("step_dash", tr("KI: DASH") + ki, get_ki_block_reason()))
		actions.append(feature_entry("step_disengage", tr("KI: ESCAPE") + ki, get_ki_block_reason()))

	if has_feature("cunning_action"):
		actions.append(feature_entry("cunning_dash", tr("DASH"), spent))
		actions.append(feature_entry("cunning_disengage", tr("DISENGAGE"), spent))
		actions.append(feature_entry("hide", tr("HIDE"), get_hide_block_reason()))

	if has_feature("font_of_magic"):
		actions.append(feature_entry(
			"create_slot", "%s (%d SP)" % [tr("CREATE SLOT"), sorcery_left()],
			get_create_slot_block_reason()))

	if has_feature("divine_smite"):
		actions.append(feature_entry(
			"smite_toggle", "%s: AUTO %s" % [tr("DIVINE SMITE"), "ON" if smite_auto else "OFF"], ""))

	if beast_hp > 0:
		actions.append(feature_entry("revert_form", tr("REVERT FORM"), spent))


func status_text() -> String:

	var words: Array[String] = []

	if raging:
		words.append(tr("RAGING"))
	if reckless:
		words.append(tr("RECKLESS"))
	if dodging:
		words.append(tr("DODGING"))
	if is_hiding:
		words.append(tr("HIDDEN"))
	if shown_beast_hp() > 0:
		words.append("%s HP %d/%d" % [
			tr(BEASTS[beast_id]["name"]).to_upper(), shown_beast_hp(), int(BEASTS[beast_id]["hp"])])

	return "" if words.is_empty() else "  ".join(words) + "  "


# HP DRUID TETAP TERLIHAT KECIL SELAMA BENTUK BEAST
func druid_hp_line() -> String:

	if shown_beast_hp() <= 0:
		return ""

	return "%s %d/%d\n" % [tr("HP druid"), shown_hp({}), GameManager.get_player_stat("max_hp")]


# Reckless Attack, Hide, Guiding Bolt, dan Pack Tactics (wolf)
func player_has_advantage(enemy: Dictionary) -> bool:

	return (
		is_guided(enemy)
		or is_hiding
		or (reckless and current_turn_phase == PHASE_PLAYER and not is_player_ranged())
		or (beast_hp > 0 and BEASTS[beast_id].get("pack_tactics", false) and is_ally_next_to(enemy))
		or is_prone_near(enemy, player_grid_position))


func is_ally_next_to(enemy: Dictionary) -> bool:

	return allies.any(
		func(ally: Dictionary) -> bool:
			return int(ally["hp"]) > 0 and tile_distance(ally["grid_position"], enemy["grid_position"]) <= 1)


func bonus_damage_text(sneak: int, smite: int) -> String:

	var text: String = ""

	if sneak > 0:
		text += " (%s +%d)" % [tr("Sneak Attack"), sneak]
	if smite > 0:
		text += " (%s +%d)" % [tr("Divine Smite"), smite]

	return text


# DIVINE SMITE: PUKULAN MELEE YANG KENA, PAKAI 1 SLOT. CRITICAL = DADU 2x
func divine_smite_damage(enemy: Dictionary, critical: bool) -> int:

	if (not smite_auto or not has_feature("divine_smite") or is_player_ranged()
			or slots_left() <= 0):
		return 0

	spend_slot()

	var damage: int = dice.damage(
		str(feature_value("divine_smite", "damage_dice", "2d8")), critical)["total"]

	if is_undead(enemy):
		damage += int(dice.damage(
			str(feature_value("divine_smite", "bonus_dice_vs_undead_fiend", "1d8")), critical)["total"])

	return damage


func is_undead(enemy: Dictionary) -> bool:

	return str(enemy.get("id", "")).begins_with("skeleton")


func finish_feature(message: String) -> void:

	combat_message = message
	print(message)
	change_state(CmdState.MOVE_SELECT)


# ---------- BARBARIAN ----------

func get_reckless_block_reason() -> String:

	if reckless:
		return tr("Already active")

	if attacked_since_last_turn and player_attack_used:
		return tr("Only before attacking")

	return ""


func use_reckless() -> void:

	if not has_feature("reckless_attack") or get_reckless_block_reason() != "":
		return

	reckless = true
	finish_feature(tr("Reckless! Your attacks and attacks against you have advantage"))


# ---------- FIGHTER ----------

func get_action_surge_block_reason() -> String:

	if action_surge_used:
		return tr("Already used this combat")

	if not player_attack_used:
		return tr("Use your action first")

	return ""


func use_action_surge() -> void:

	if not has_feature("action_surge") or get_action_surge_block_reason() != "":
		return

	action_surge_used = true
	player_attack_used = false
	finish_feature(tr("Action Surge! One more action"))


# ---------- MONK ----------

func ki_left() -> int:

	return int(feature_value("ki", "points", 0)) - ki_spent


func get_ki_block_reason() -> String:

	if bonus_action_used:
		return tr("Bonus action used")

	if ki_left() < 1:
		return tr("No ki left")

	return ""


func get_flurry_block_reason() -> String:

	var reason: String = get_ki_block_reason()

	if reason != "":
		return reason

	if not weapon_attack_action_used:
		return tr("Attack first")

	return tr("No target in range") if find_unarmed_target() == -1 else ""


func use_flurry() -> void:

	if not has_feature("flurry_of_blows") or dice_rolling or get_flurry_block_reason() != "":
		return

	bonus_action_used = true
	ki_spent += 1

	for i in range(2):
		if (current_turn_phase != PHASE_PLAYER or get_living_enemy_count() == 0
				or find_unarmed_target() == -1):
			break
		await unarmed_attack()


func use_patient_defense() -> void:

	if not has_feature("patient_defense") or get_ki_block_reason() != "":
		return

	bonus_action_used = true
	ki_spent += 1
	dodging = true
	finish_feature(tr("Patient Defense! Attacks against you have disadvantage"))


# ---------- DASH / DISENGAGE SEBAGAI BONUS ACTION (ROGUE, MONK) ----------

# true = biaya sudah dibayar
func pay_bonus_move(use_ki: bool) -> bool:

	if use_ki:
		if not has_feature("step_of_the_wind") or get_ki_block_reason() != "":
			return false
		ki_spent += 1
	elif not has_feature("cunning_action") or bonus_action_used:
		return false

	bonus_action_used = true
	return true


func use_bonus_dash(use_ki: bool) -> void:

	if not pay_bonus_move(use_ki):
		return

	movement_remaining += get_player_movement_max()
	movement_budget += get_player_movement_max()
	sfx.play("step_light")
	finish_feature(tr("Dash! Moves left: %d") % movement_remaining)


func use_bonus_disengage(use_ki: bool) -> void:

	if not pay_bonus_move(use_ki):
		return

	player_disengaged = true
	finish_feature(tr("Disengage! No opportunity attacks this turn."))


# ---------- ROGUE: HIDE ----------

# SRD: tidak bisa sembunyi dari makhluk yang melihatmu
func get_hide_block_reason() -> String:

	if is_hiding:
		return tr("Already hidden")

	if bonus_action_used:
		return tr("Bonus action used")

	for enemy in enemies:
		if int(enemy["hp"]) > 0 and has_line_of_sight(enemy["grid_position"], player_grid_position):
			return tr("An enemy can see you")

	return ""


func use_hide() -> void:

	if not has_feature("cunning_action") or get_hide_block_reason() != "":
		return

	bonus_action_used = true

	# PASSIVE PERCEPTION = 10 + WIS MUSUH YANG PALING AWAS
	var passive: int = 0

	for enemy in enemies:
		if int(enemy["hp"]) > 0:
			passive = maxi(passive, 10 + int(ENEMY_SAVES.get(enemy.get("id", ""), {}).get("wis", 0)))

	var check: Dictionary = GameManager.skill_check("Stealth", passive, "normal", dice)
	await show_player_die(check["chosen"])
	is_hiding = check["success"]
	finish_feature("Stealth %d vs %d: %s" % [
		check["total"], passive, tr("HIDDEN") if is_hiding else tr("noticed")])


# ---------- SORCERER ----------

func sorcery_left() -> int:

	return int(feature_value("font_of_magic", "points", 0)) - sorcery_spent


func get_create_slot_block_reason() -> String:

	if bonus_action_used:
		return tr("Bonus action used")

	if sorcery_left() < SLOT_COST_SORCERY_POINTS:
		return tr("Not enough sorcery points")

	return ""


func use_create_slot() -> void:

	if not has_feature("font_of_magic") or get_create_slot_block_reason() != "":
		return

	bonus_action_used = true
	sorcery_spent += SLOT_COST_SORCERY_POINTS
	GameManager.player_data["spell_slots"] = slots_left() + 1
	finish_feature(tr("Font of Magic: +1 spell slot"))


# ---------- CLERIC ----------

func get_turn_undead_block_reason() -> String:

	if player_attack_used:
		return tr("Action used")

	if channel_used:
		return tr("Already used this combat")

	return tr("No undead in range") if get_undead_in_range().is_empty() else ""


func get_undead_in_range() -> Array[Dictionary]:

	return enemies.filter(
		func(enemy: Dictionary) -> bool:
			return (int(enemy["hp"]) > 0 and is_undead(enemy)
				and get_distance_to_player(enemy) <= TURN_UNDEAD_RANGE))


func use_turn_undead() -> void:

	if not has_feature("channel_divinity") or get_turn_undead_block_reason() != "":
		return

	channel_used = true
	player_attack_used = true

	var dc: int = int(spell_numbers()["spell_save_dc"])
	var parts: Array[String] = []

	for enemy in get_undead_in_range():
		var wis: int = int(ENEMY_SAVES.get(enemy["id"], {}).get("wis", 0))
		var total: int = int(dice.roll(1, 20, wis)["total"])

		if total < dc:
			enemy["turned_rounds"] = TURN_UNDEAD_ROUNDS
			enemy["turned_hp"] = int(enemy["hp"])
			enemy["reaction_used"] = true
			show_floating_text(grid_to_pixel(enemy["grid_position"]), tr("TURNED!"), Color(1.0, 0.92, 0.55))

		parts.append("%s WIS %d vs DC %d %s" % [
			enemy["name"], total, dc, "FAIL" if total < dc else "OK"])

	finish_feature(tr("Turn Undead") + " | " + " | ".join(parts))


# BERAKHIR BILA HABIS WAKTU ATAU KENA DAMAGE
func is_turned(enemy: Dictionary) -> bool:

	return (
		int(enemy.get("turned_rounds", 0)) > 0
		and int(enemy["hp"]) >= int(enemy.get("turned_hp", 0)))


# PETAK TERJANGKAU YANG PALING JAUH DARI PEMAIN DAN NPC
func find_flee_path(enemy: Dictionary, speed: int) -> Array[Vector2i]:

	var start: Vector2i = enemy["grid_position"]
	var came_from: Dictionary = build_came_from(start)
	var best: Array[Vector2i] = []
	var best_distance: int = -1

	for tile in came_from:

		if not is_free_to_stop(tile) and tile != start:
			continue

		var path: Array[Vector2i] = trace_path(came_from, start, tile)

		if path.size() > speed:
			continue

		var nearest: int = tile_distance(tile, player_grid_position)

		for ally in allies:
			if int(ally["hp"]) > 0:
				nearest = mini(nearest, tile_distance(tile, ally["grid_position"]))

		if nearest > best_distance:
			best_distance = nearest
			best = path

	return best


# {unit: kekurangan sampai separuh HP maksimum}; unit {} = pemain
func get_preserve_life_targets() -> Array[Dictionary]:

	var targets: Array[Dictionary] = []
	var missing: int = int(GameManager.get_player_stat("max_hp") / 2.0) - GameManager.get_player_stat("hp")

	if missing > 0:
		targets.append({"unit": {}, "missing": missing})

	for ally in allies:
		missing = int(int(ally["max_hp"]) / 2.0) - int(ally["hp"])
		if (int(ally["hp"]) > 0 and missing > 0
				and tile_distance(player_grid_position, ally["grid_position"]) <= PRESERVE_LIFE_RANGE):
			targets.append({"unit": ally, "missing": missing})

	return targets


func get_preserve_life_block_reason() -> String:

	if player_attack_used:
		return tr("Action used")

	if channel_used:
		return tr("Already used this combat")

	return tr("No one below half HP") if get_preserve_life_targets().is_empty() else ""


func use_preserve_life() -> void:

	if not has_feature("preserve_life") or get_preserve_life_block_reason() != "":
		return

	var pool: int = PRESERVE_LIFE_PER_LEVEL * feature_level()
	var parts: Array[String] = []

	for target in get_preserve_life_targets():
		var amount: int = mini(pool, int(target["missing"]))

		if amount <= 0:
			break

		pool -= amount
		var unit: Dictionary = target["unit"]
		var where: Vector2 = player_pixel_position

		if unit.is_empty():
			heal_from_outside(amount)
		else:
			heal_ally(unit, amount)
			where = grid_to_pixel(unit["grid_position"])

		show_heal_effect(where)
		show_floating_text(where, "+%d" % amount, Color(0.4, 1.0, 0.5))
		parts.append("%s +%d" % ["YOU" if unit.is_empty() else str(unit["name"]), amount])

	channel_used = true
	player_attack_used = true
	sfx.play("heal")
	finish_feature(tr("Preserve Life") + " | " + " | ".join(parts))


# ---------- DRUID: WILD SHAPE ----------

func get_wild_shape_block_reason() -> String:

	if beast_hp > 0:
		return tr("Already active")

	if player_attack_used:
		return tr("Action used")

	if wild_shape_used >= int(feature_value("wild_shape", "uses_per_short_rest", 0)):
		return tr("No uses left")

	return ""


# SUBMENU PILIHAN BENTUK
func get_beast_entries() -> Array[Dictionary]:

	var entries: Array[Dictionary] = []

	for id in BEASTS:
		var beast: Dictionary = BEASTS[id]
		entries.append(feature_entry("beast:" + id, "%s\nHP %d - AC %d" % [
			tr(beast["name"]).to_upper(), beast["hp"], beast["ac"]], get_wild_shape_block_reason()))

	return entries


func use_wild_shape(form: String = "wolf") -> void:

	if (not BEASTS.has(form) or not has_feature("wild_shape")
			or get_wild_shape_block_reason() != ""):
		return

	var old_movement: int = get_player_movement_max()
	wild_shape_used += 1
	player_attack_used = true
	beast_id = form
	beast_hp = int(BEASTS[form]["hp"])
	shift_movement(get_player_movement_max() - old_movement)
	var form_name: String = tr(BEASTS[form]["name"])
	show_floating_text(player_pixel_position, form_name.to_upper() + "!", BEASTS[form]["ring"])
	finish_feature(tr("Wild Shape: %s form, %d HP") % [form_name.to_lower(), beast_hp])


func use_revert_form() -> void:

	if beast_hp <= 0 or bonus_action_used:
		return

	bonus_action_used = true
	end_wild_shape()
	finish_feature(tr("You return to your normal form"))


func end_wild_shape() -> void:

	beast_hp = 0
	shift_movement(get_player_movement_max() - int(BEASTS[beast_id]["movement"]))
	queue_redraw()


# ---------- SERANGAN BEAST ----------

func current_attack() -> Dictionary:

	return active_attack if not active_attack.is_empty() else BEASTS[beast_id]["attacks"][0]


# GERAK TERAKHIR >= 20 ft LURUS DAN TARGET TEPAT DI DEPAN
func charge_ready(enemy: Dictionary) -> bool:

	if beast_hp <= 0 or not (BEASTS[beast_id].has("charge") or BEASTS[beast_id].has("pounce")):
		return false

	var run: Vector2i = player_grid_position - move_origin
	var straight: bool = run.x == 0 or run.y == 0 or absi(run.x) == absi(run.y)

	return (straight and maxi(absi(run.x), absi(run.y)) >= CHARGE_TILES
		and enemy["grid_position"] == player_grid_position + run.sign())


# DAMAGE DI KARTU PEMAIN; BERUANG PUNYA DUA SERANGAN
func damage_summary() -> String:

	if beast_hp <= 0:
		return weapon_damage_dice()

	var parts: Array[String] = []

	for attack in BEASTS[beast_id]["attacks"]:
		parts.append(str(attack["damage"]))

	return "/".join(parts)


# SERANGAN YANG DIPAKAI SATU ACTION ATTACK
func attack_plan(enemy: Dictionary) -> Array:

	if BEASTS[beast_id].has("pounce") and charge_ready(enemy):
		return [BEASTS[beast_id]["pounce"]]

	return BEASTS[beast_id]["attacks"]


func beast_strike(enemy: Dictionary, attack: Dictionary, charging: bool = false) -> String:

	active_attack = attack
	var result: Dictionary = weapon_attack_roll(enemy)
	await show_player_die(result["chosen"])

	sfx.play_attack("", result["success"])
	var delay: float = animate_attack(
		{}, player_pixel_position, grid_to_pixel(enemy["grid_position"]), false)
	var damage: int = 0
	var rush: Dictionary = BEASTS[beast_id].get("charge", {}) if charging else {}

	if result["success"]:
		damage = weapon_damage(enemy, result["critical"])
		if not rush.is_empty():
			damage += int(dice.damage(rush["extra"], result["critical"])["total"])
		if result["critical"]:
			shake_screen(delay)

	var text: String = "%s %s%s" % [tr(attack["name"]), Dice.describe(result),
		apply_unit_damage(enemy, damage, Color(1.0, 0.9, 0.2), delay,
			str(attack["kind"]), player_pixel_position)]

	var dc: int = int(rush.get("dc", attack.get("prone_dc", 0)))
	if result["success"] and dc > 0:
		text += try_knock_prone(enemy, dc, delay)

	active_attack = {}
	return text


func beast_attack(enemy: Dictionary) -> void:

	var charging: bool = charge_ready(enemy)
	var pounce: bool = charging and BEASTS[beast_id].has("pounce")
	var plan: Array = attack_plan(enemy)
	var parts: Array[String] = []
	move_origin = player_grid_position # Charge / Pounce hanya sekali per gerak

	for attack in plan:
		if int(enemy["hp"]) <= 0:
			break
		parts.append(await beast_strike(enemy, attack, charging))

	# PANTHER: POUNCE MENJATUHKAN = GIGIT SEBAGAI BONUS ACTION
	if pounce and enemy.get("prone", false) and int(enemy["hp"]) > 0 and not bonus_action_used:
		bonus_action_used = true
		parts.append(await beast_strike(enemy, BEASTS[beast_id]["attacks"][0]))

	combat_message = " | ".join(parts)
	print("BEAST ATTACK: ", combat_message)
	after_player_damage_dealt()


func shift_movement(difference: int) -> void:

	movement_remaining = maxi(0, movement_remaining + difference)
	movement_budget = maxi(0, movement_budget + difference)


# ---------- TK-006: ATURAN BEAST DAN PRONE ----------

# SAVE PEMAIN; BENTUK BEAST MEMAKAI ANGKANYA SENDIRI UNTUK STR / DEX / CON
func player_save_bonus(ability: String) -> int:

	if beast_hp > 0 and BEASTS[beast_id]["saves"].has(ability):
		return int(BEASTS[beast_id]["saves"][ability])

	var data: Dictionary = GameManager.get_player_data()
	var bonus: int = StatBuilder.modifier(data["abilities"][ability])

	if ability in StatBuilder.class_record(GameManager.selected_class)["saving_throws"]:
		bonus += StatBuilder.proficiency_bonus(data["level"])

	return bonus


# HEAL DARI SPELL / FITUR: SAAT JADI BEAST MENGISI HP BEAST. HASIL = HP PULIH
func heal_from_outside(amount: int) -> int:

	if beast_hp > 0:
		var beast_before: int = beast_hp
		beast_hp = mini(int(BEASTS[beast_id]["hp"]), beast_hp + maxi(amount, 0))
		queue_redraw()
		return beast_hp - beast_before

	var before: int = GameManager.get_player_stat("hp")
	GameManager.heal_player(amount)
	return GameManager.get_player_stat("hp") - before


func is_prone_near(enemy: Dictionary, attacker_tile: Vector2i) -> bool:

	return (enemy.get("prone", false)
		and tile_distance(attacker_tile, enemy["grid_position"]) <= 1)


func is_prone_far(enemy: Dictionary, attacker_tile: Vector2i) -> bool:

	return (enemy.get("prone", false)
		and tile_distance(attacker_tile, enemy["grid_position"]) > 1)


# STR SAVE ATAU PRONE. MENGEMBALIKAN TAMBAHAN TEKS LOG
func try_knock_prone(enemy: Dictionary, dc: int, delay: float) -> String:

	if int(enemy["hp"]) <= 0 or enemy.get("prone", false):
		return ""

	var bonus: int = int(ENEMY_SAVES.get(enemy.get("id", ""), {}).get("str", 0))
	var total: int = int(dice.roll(1, 20, bonus)["total"])
	var failed: bool = total < dc

	if failed:
		enemy["prone"] = true
		show_floating_text(grid_to_pixel(enemy["grid_position"]) + Vector2(0, -26),
			tr("PRONE!"), COLOR_BEAST_BAR, delay)

	return " | STR save %d vs DC %d %s" % [total, dc, tr("PRONE!") if failed else "OK"]


# ==================================================
# 8. UTILITAS GRID & PENCARIAN JALUR (BFS)
# ==================================================

func grid_to_pixel(tile: Vector2i) -> Vector2:

	return GRID_ORIGIN + Vector2(
		tile.x * TILE_SIZE + TILE_SIZE / 2.0,
		tile.y * TILE_SIZE + TILE_SIZE / 2.0)


func tile_to_rect(tile: Vector2i) -> Rect2:

	return Rect2(
		GRID_ORIGIN + Vector2(
			tile.x * TILE_SIZE,
			tile.y * TILE_SIZE),
		Vector2(TILE_SIZE, TILE_SIZE))


func is_inside_grid(tile: Vector2i) -> bool:

	return (
		tile.x >= 0
		and tile.x < GRID_WIDTH
		and tile.y >= 0
		and tile.y < GRID_HEIGHT)


func is_tile_walkable(tile: Vector2i) -> bool:

	if not is_inside_grid(tile):
		return false

	if BLOCKED_TILES.has(tile) or WATER_TILES.has(tile):
		return false

	if find_enemy_at(tile) != -1 or find_ally_at(tile) != -1:
		return false

	return true


# friendly: petak NPC pembantu ikut bisa dilewati (bukan untuk berhenti)
func is_tile_passable(tile: Vector2i, friendly: bool) -> bool:

	if is_tile_walkable(tile):
		return true

	return (
		friendly
		and find_ally_at(tile) != -1
		and find_enemy_at(tile) == -1)


func is_free_to_stop(tile: Vector2i) -> bool:

	return is_tile_walkable(tile) and tile != player_grid_position


# PETAK KOSONG TERDEKAT YANG BISA MENYERANG TARGET; TIDAK ADA = DEKATI
func find_ally_path(ally: Dictionary, target: Dictionary) -> Array[Vector2i]:

	var start: Vector2i = ally["grid_position"]
	var goal: Vector2i = target["grid_position"]
	var came_from: Dictionary = build_came_from(start)
	var best: Array[Vector2i] = []

	for tile in came_from:

		if (tile == start or not is_free_to_stop(tile)
				or tile_distance(tile, goal) > int(ally.get("attack_range", 1))
				or not has_line_of_sight(tile, goal)):
			continue

		var path: Array[Vector2i] = trace_path(came_from, start, tile)

		if best.is_empty() or path.size() < best.size():
			best = path

	return best if not best.is_empty() else find_approach_path(start, goal)


func find_path(
	start: Vector2i,
	target: Vector2i) -> Array[Vector2i]:

	# VALIDATE DESTINATION

	if not is_tile_walkable(target):
		return []

	return trace_path(build_came_from(start, target), start, target)


# BFS DARI start. BERHENTI DI stop_at; TANPA stop_at = JELAJAHI SEMUA TILE

func build_came_from(
	start: Vector2i,
	stop_at: Vector2i = Vector2i(-1, -1)) -> Dictionary:

	var queue: Array[Vector2i] = [start]

	var came_from: Dictionary = {}

	came_from[start] = start

	# PEMAIN DAN NPC BOLEH SALING MELEWATI; MUSUH TIDAK
	var friendly: bool = find_enemy_at(start) == -1

	# 8 DIRECTIONS

	var directions = [
		Vector2i(0, -1),
		Vector2i(0, 1),
		Vector2i(-1, 0),
		Vector2i(1, 0),

		Vector2i(-1, -1),
		Vector2i(1, -1),
		Vector2i(-1, 1),
		Vector2i(1, 1)]

	# BREADTH FIRST SEARCH

	while not queue.is_empty():

		var current = queue.pop_front()

		if current == stop_at:
			break

		for direction in directions:
			var next_position = current + direction
			# CHECK GRID AND OBSTACLE

			# stop_at BOLEH TERISI (TILE TARGET); UNIT LAIN TIDAK MENEMBUS TILE PEMAIN
			if not is_tile_passable(next_position, friendly) and next_position != stop_at:
				continue

			if not friendly and next_position == player_grid_position and next_position != stop_at:
				continue

			if came_from.has(next_position):
				continue

			# DIAGONAL CORNER RESTRICTION

			if direction.x != 0 and direction.y != 0:

				var horizontal_tile = Vector2i(
					current.x + direction.x,
					current.y)

				var vertical_tile = Vector2i(
					current.x,
					current.y + direction.y)

				if not is_tile_passable(horizontal_tile, friendly):
					continue

				if not is_tile_passable(vertical_tile, friendly):
					continue

			came_from[next_position] = current
			queue.append(next_position)

	return came_from


func trace_path(
	came_from: Dictionary,
	start: Vector2i,
	target: Vector2i) -> Array[Vector2i]:

	# CHECK IF DESTINATION IS REACHABLE

	if not came_from.has(target):
		return []

	# RECONSTRUCT PATH

	var path: Array[Vector2i] = []

	var current_position = target

	while current_position != start:
		path.push_front(current_position)
		current_position = came_from[current_position]

	return path



# SEMUA TILE YANG BISA DICAPAI DENGAN SISA GERAK
# (ATURAN SAMA DENGAN find_path: 8 ARAH, TIDAK MEMOTONG SUDUT)

func get_reachable_tiles() -> Array[Vector2i]:

	var reachable: Array[Vector2i] = []
	var steps: Dictionary = {player_grid_position: 0}
	var queue: Array[Vector2i] = [player_grid_position]

	while not queue.is_empty():

		var current: Vector2i = queue.pop_front()

		if steps[current] >= movement_remaining:
			continue

		for x in range(-1, 2):

			for y in range(-1, 2):

				var next_position: Vector2i = current + Vector2i(x, y)

				if steps.has(next_position) or not is_tile_passable(next_position, true):
					continue

				if x != 0 and y != 0:

					if not is_tile_passable(current + Vector2i(x, 0), true):
						continue

					if not is_tile_passable(current + Vector2i(0, y), true):
						continue

				steps[next_position] = steps[current] + 1
				queue.append(next_position)

				# PETAK KAWAN BISA DILEWATI, BUKAN TUJUAN
				if is_tile_walkable(next_position):
					reachable.append(next_position)

	return reachable


func can_attack_enemy(enemy: Dictionary) -> bool:

	return (
		not player_attack_used
		and int(enemy["hp"]) > 0
		and get_distance_to_player(enemy) <= weapon_max_range()
		and has_line_of_sight(player_grid_position, enemy["grid_position"]))


func can_attack_any_enemy() -> bool:

	for enemy in enemies:
		if can_attack_enemy(enemy):
			return true

	return false


# ==================================================
# 9. STATE PERINTAH & SELEKSI
# ==================================================

func clear_destination() -> void:

	selected_destination = Vector2i(-1, -1)

	proposed_path.clear()

	movement_distance = 0

	queue_redraw()


func change_state(new_state: CmdState) -> void:

	# SATU-SATUNYA PINTU UNTUK MENGGANTI STATE PERINTAH.
	# PREVIEW JALUR HANYA BOLEH ADA SAAT MOVE_SELECT.

	if new_state != CmdState.MOVE_SELECT:
		clear_destination()

	if new_state != CmdState.CONFIRM_ATTACK:
		pending_spell = ""

	if new_state != CmdState.ACTION_MENU:
		spell_page = false
		beast_page = false

	berry_prompt = 0

	cmd_state = new_state

	queue_redraw()


func token_is_selected() -> bool:

	# PEMAIN DIANGGAP TERPILIH DI SEMUA STATE KECUALI IDLE

	return cmd_state != CmdState.IDLE


func is_movement_used() -> bool:

	return movement_remaining <= 0


func deselect_player() -> void:

	if cmd_state == CmdState.MOVING:
		return

	change_state(CmdState.IDLE)

	print("PLAYER DESELECTED")


func go_back() -> void:

	# TOMBOL BACK / CANCEL / ESC: MUNDUR SATU LEVEL

	if berry_prompt > 0:
		berry_prompt = 0
		return

	match cmd_state:

		CmdState.CONFIRM_ATTACK:
			cancel_attack()

		CmdState.CONFIRM_END_TURN:
			cancel_end_turn()

		CmdState.ACTION_MENU, CmdState.BONUS_MENU:
			change_state(CmdState.MOVE_SELECT)

		CmdState.MOVE_SELECT:

			if proposed_path.is_empty():
				deselect_player()
			else:
				clear_destination()
				print("DESTINATION CLEARED")


func confirm_current() -> void:

	# TOMBOL CONFIRM / ENTER / SPACE: SESUAI STATE SAAT INI

	if berry_prompt > 0:
		eat_berries()
		return

	match cmd_state:

		CmdState.CONFIRM_ATTACK:
			confirm_attack()

		CmdState.CONFIRM_END_TURN:
			end_player_turn()

		CmdState.MOVE_SELECT:
			confirm_movement()


func request_end_turn() -> void:

	if current_turn_phase != PHASE_PLAYER:
		return

	if cmd_state == CmdState.MOVING:
		return

	# TAP KEDUA (ATAU KONFIRMASI DIMATIKAN) = LANGSUNG AKHIRI GILIRAN

	if cmd_state == CmdState.CONFIRM_END_TURN or not END_TURN_NEEDS_CONFIRM:
		end_player_turn()
		return

	combat_message = "End your turn? Tap END TURN again."
	change_state(CmdState.CONFIRM_END_TURN)


func cancel_end_turn() -> void:

	if cmd_state != CmdState.CONFIRM_END_TURN:
		return

	combat_message = "End turn cancelled."
	change_state(CmdState.MOVE_SELECT)


func clear_all_selection() -> void:

	enemy_status_visible = false

	change_state(CmdState.IDLE)


# ==================================================
# 10. GERAKAN PEMAIN
# ==================================================

func update_destination(target: Vector2i) -> void:

	if cmd_state != CmdState.MOVE_SELECT:
		return

	if is_movement_used():
		combat_message = "No movement left."
		print("MOVEMENT ACTION ALREADY USED")
		return

	if target == player_grid_position:

		clear_destination()
		return

	var path = find_path(
		player_grid_position,
		target)

	if path.is_empty():

		# TILE TAK TERJANGKAU: BUANG PREVIEW LAMA DAN BERI TAHU PEMAIN

		clear_destination()
		combat_message = tr("Can't reach that tile.")
		return

	selected_destination = target

	proposed_path = path

	movement_distance = proposed_path.size()

	# PLAYER POSITION REMAINS UNCHANGED

	print(
		"PREVIEW: ",
		movement_distance,
		" MOVEMENT POINTS")

	queue_redraw()


func update_keyboard_destination(direction: Vector2i) -> void:

	match cmd_state:

		CmdState.MOVE_SELECT:
			pass

		# TOMBOL ARAH SAAT SUBMENU TERBUKA = SUBMENU DITUTUP, LANJUT PILIH TUJUAN

		CmdState.ACTION_MENU, CmdState.BONUS_MENU:
			change_state(CmdState.MOVE_SELECT)

		_:
			return

	var current_target = player_grid_position

	if is_inside_grid(selected_destination):

		current_target = selected_destination

	var new_target = current_target + direction

	if not is_inside_grid(new_target):
		return

	# KEYBOARD: MENABRAK RINTANGAN = KURSOR TETAP DI TEMPAT

	if new_target != player_grid_position and not is_tile_walkable(new_target):
		combat_message = tr("Can't reach that tile.")
		return

	update_destination(new_target)


func confirm_movement() -> void:

	if cmd_state != CmdState.MOVE_SELECT:
		return

	if proposed_path.is_empty():
		return

	if is_movement_used():
		print("NO MOVEMENT LEFT")
		return

	# MOVEMENT LIMIT VALIDATION (DIBANDINGKAN DENGAN SISA GERAK)

	if movement_distance > movement_remaining:
		print("EXCEED REMAINING MOVEMENT")
		return

	# SAVE CONFIRMED PATH

	var confirmed_path: Array[Vector2i] = []

	for tile in proposed_path:
		confirmed_path.append(tile)

	var spent: int = movement_distance

	# KURANGI SISA GERAK

	movement_remaining -= spent

	print(
		"MOVEMENT CONFIRMED: ",
		spent,
		" TILES | LEFT: ",
		movement_remaining)

	combat_message = "Moved %d tiles. %d left." % [
		spent,
		movement_remaining]

	clear_destination()

	# EXECUTE MOVEMENT (execute_movement MENGUNCI INPUT LEWAT STATE MOVING)

	execute_movement(confirmed_path)


func set_player_pixel_position(value: Vector2) -> void:

	player_pixel_position = value
	queue_redraw()


# KAMERA IKUT SELAMA TOKEN PEMAIN BERJALAN
func follow_player(value: Vector2) -> void:

	set_player_pixel_position(value)
	focus_on(value)


func execute_movement(path: Array[Vector2i]) -> void:

	change_state(CmdState.MOVING)
	move_origin = player_grid_position

	var reaction_log: Array[String] = []

	for next_tile in path:

		# KELUAR DARI JANGKAUAN MUSUH: SERANGAN SEBELUM MELANGKAH
		for enemy in enemies:
			if not enemy_can_opportunity_attack(enemy, next_tile):
				continue
			reaction_log.append(await enemy_opportunity_attack(enemy))
			combat_message = " | ".join(reaction_log)
			queue_redraw()
			await get_tree().create_timer(0.4).timeout
			if GameManager.get_player_stat("hp") <= 0:
				combat_message = "YOU HAVE FALLEN..."
				print("PLAYER DEFEATED")
				end_combat(PHASE_DEFEAT)
				return

			# HELLISH REBUKE BISA MEMBUNUH MUSUH TERAKHIR
			if get_living_enemy_count() == 0:
				end_combat(PHASE_VICTORY)
				return


		var target_position = grid_to_pixel(next_tile)
		var tween = create_tween()

		tween.tween_method(
			follow_player,
			player_pixel_position,
			target_position,
			MOVE_DURATION)

		add_footprints(player_grid_position, next_tile, FOOTPRINT_PLAYER)
		await tween.finished
		sfx.play("step_light")
		player_grid_position = next_tile
		queue_redraw()

	# SELESAI JALAN: PEMAIN TETAP TERPILIH (SISA GERAK 0 -> HUD: "Movement used")

	change_state(CmdState.MOVE_SELECT)
	print("MOVEMENT COMPLETED")

	print(
		"NEW POSITION: ",
		player_grid_position)



# ==================================================
# 11. INPUT
# ==================================================

func _unhandled_input(event: InputEvent) -> void:

	if story_active:
		return

	# GESER PETA (BOLEH KAPAN SAJA, TERMASUK GILIRAN MUSUH)

	if event is InputEventScreenTouch:

		if event.pressed:
			if event.index == 0:
				touches.clear()

			touches[event.index] = event.position

			if touches.size() > 1:
				pinch_used = true
		else:
			touches.erase(event.index)

		return

	if event is InputEventScreenDrag:
		handle_pinch(event)
		return

	# SCROLL MOUSE = ZOOM (PC)

	if event is InputEventMouseButton and event.pressed:

		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			zoom_at(event.position, scale.x * ZOOM_WHEEL_STEP)
			return

		if event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			zoom_at(event.position, scale.x / ZOOM_WHEEL_STEP)
			return

	if event is InputEventMouseMotion:

		if press_active and not pinch_used:
			if event.position.distance_to(press_position) > DRAG_THRESHOLD:
				is_dragging = true

			if is_dragging:
				position = clamp_pan(position + event.relative)
				queue_redraw()

		return

	# TAP DIPROSES SAAT DILEPAS, HANYA JIKA TIDAK MENGGESER

	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:

		if event.pressed:
			press_active = true
			is_dragging = false
			pinch_used = false
			press_position = event.position
			return

		var is_tap: bool = press_active and not is_dragging and not pinch_used
		press_active = false

		if is_tap and current_turn_phase == PHASE_PLAYER and cmd_state != CmdState.MOVING:
			handle_tap(to_local(event.position))

		return

	if cmd_state == CmdState.MOVING:
		return

	if current_turn_phase != PHASE_PLAYER:
		return

	# KEYBOARD INPUT

	if event is InputEventKey:

		if not event.pressed or event.echo:
			return

		# CONFIRM

		if event.keycode == KEY_ENTER or event.keycode == KEY_SPACE:

			confirm_current()

			return

		if berry_prompt > 0:
			if event.keycode == KEY_ESCAPE:
				go_back()
			return

		# GANTI TARGET: PANAH KIRI / KANAN (A / D) SAAT KONFIRMASI SERANGAN
		if cmd_state == CmdState.CONFIRM_ATTACK:
			if event.keycode in [KEY_A, KEY_LEFT]:
				cycle_target(-1)
				return
			if event.keycode in [KEY_D, KEY_RIGHT]:
				cycle_target(1)
				return

		# DASH (F) / DISENGAGE (G): PINTASAN PC, TOMBOL HUD MENYUSUL

		if event.keycode == KEY_F:
			_on_hud_command("ability:dash")
			return

		if event.keycode == KEY_G:
			_on_hud_command("ability:disengage")
			return

		# CANCEL

		if event.keycode == KEY_ESCAPE:

			go_back()

			return

		# DIRECTION INPUT

		var direction = Vector2i.ZERO

		match event.keycode:

			# CARDINAL

			KEY_W, KEY_UP:
				direction = Vector2i(0, -1)

			KEY_S, KEY_DOWN:
				direction = Vector2i(0, 1)

			KEY_A, KEY_LEFT:
				direction = Vector2i(-1, 0)

			KEY_D, KEY_RIGHT:
				direction = Vector2i(1, 0)

			# DIAGONAL

			KEY_Q:
				direction = Vector2i(-1, -1)

			KEY_E:
				direction = Vector2i(1, -1)

			KEY_Z:
				direction = Vector2i(-1, 1)

			KEY_C:
				direction = Vector2i(1, 1)

		if direction != Vector2i.ZERO:

			update_keyboard_destination(direction)

	# CATATAN: TAP TETAP LEWAT KLIK MOUSE TIRUAN ("EMULATE MOUSE FROM TOUCH").
	# InputEventScreenTouch HANYA DIPAKAI UNTUK PINCH, JANGAN PANGGIL handle_tap() DARI SANA.


func handle_tap(tap_pos: Vector2) -> void:

	# SAAT POPUP KONFIRMASI TERBUKA, TAP DI PETA DIABAIKAN
	# (KONFIRMASI / BATAL LEWAT TOMBOL DI HUD)

	if berry_prompt > 0:
		return

	if cmd_state == CmdState.CONFIRM_ATTACK and pending_spell != "":
		retarget_spell(Vector2i(
			floori((tap_pos.x - GRID_ORIGIN.x) / TILE_SIZE),
			floori((tap_pos.y - GRID_ORIGIN.y) / TILE_SIZE)))
		return

	if cmd_state == CmdState.CONFIRM_ATTACK or cmd_state == CmdState.CONFIRM_END_TURN:
		return

	# TAP TOKEN PEMAIN: PILIH / BATAL PILIH

	if tap_pos.distance_to(player_pixel_position) <= 30:

		if token_is_selected():
			deselect_player()

		else:
			change_state(CmdState.MOVE_SELECT)

			print(
				GameManager.selected_class.to_upper()
				+ " SELECTED")

		queue_redraw()
		return

	var target = Vector2i(
		floori(
			(tap_pos.x - GRID_ORIGIN.x) / TILE_SIZE),
		floori(
			(tap_pos.y - GRID_ORIGIN.y) / TILE_SIZE))

	# TAP DI MANA SAJA PADA TILE MUSUH (TERMASUK POJOKNYA)

	var tapped_enemy: int = find_enemy_at(target)

	if tapped_enemy != -1:

		# PINDAH KE MUSUH LAIN: KARTU LANGSUNG TAMPIL, BUKAN DITUTUP

		if tapped_enemy != selected_enemy_index:
			enemy_status_visible = false
			selected_enemy_index = tapped_enemy

		if token_is_selected():

			# PEMAIN TERPILIH: TAP MUSUH = MINTA SERANGAN (SELALU, TERMASUK SAAT GERAK HABIS)

			enemy_status_visible = true
			request_attack()

		else:

			enemy_status_visible = not enemy_status_visible

			print(
				str(get_selected_enemy()["name"]).to_upper()
				+ (" STATUS SHOWN" if enemy_status_visible else " STATUS HIDDEN"))

		queue_redraw()
		return

	# TAP TILE = PILIH TUJUAN GERAK (HANYA JIKA PEMAIN TERPILIH)

	if not token_is_selected():
		return

	if not is_inside_grid(target):
		return

	# TAP DI PETA SAAT SUBMENU TERBUKA = SUBMENU DITUTUP, LANJUT PILIH TUJUAN

	if cmd_state == CmdState.ACTION_MENU or cmd_state == CmdState.BONUS_MENU:
		change_state(CmdState.MOVE_SELECT)

	update_destination(target)


# ==================================================
# 12. GAMBAR (_draw)
# ==================================================

func _draw() -> void:

	# grow: tepi layar tidak bolong saat bergetar
	draw_rect(Rect2(-position / scale.x, get_viewport_rect().size / scale.x).grow(32.0), COLOR_BACKGROUND)
	draw_grid()
	draw_highlights()
	draw_footprints()
	draw_move_preview()
	draw_spell_area()
	if not player_token_hidden:
		draw_player_token()
	for enemy in enemies:
		if is_enemy_on_map(enemy):
			draw_enemy_token(enemy)
	for ally in allies:
		if int(ally["hp"]) > 0:
			draw_round_token(
				token_center(ally), ALLY_TOKENS[ally["id"]], ALLY_RING_COLOR)
	draw_selection_rings()
	draw_attack_target_ring()
	draw_token_hp_bars()


func draw_grid() -> void:

	# MAP BERGAMBAR: RINTANGAN SUDAH TERLIHAT DI GAMBAR, CUKUP GARIS GRID TIPIS
	if map_texture != null:
		var map_size: Vector2 = Vector2(GRID_WIDTH, GRID_HEIGHT) * TILE_SIZE
		draw_texture_rect(map_texture, Rect2(GRID_ORIGIN, map_size), false)
		for x in range(GRID_WIDTH + 1):
			var line_x: float = GRID_ORIGIN.x + x * TILE_SIZE
			draw_line(Vector2(line_x, GRID_ORIGIN.y), Vector2(line_x, GRID_ORIGIN.y + map_size.y), MAP_GRID_COLOR, 1.0)
		for y in range(GRID_HEIGHT + 1):
			var line_y: float = GRID_ORIGIN.y + y * TILE_SIZE
			draw_line(Vector2(GRID_ORIGIN.x, line_y), Vector2(GRID_ORIGIN.x + map_size.x, line_y), MAP_GRID_COLOR, 1.0)
		return

	for x in range(GRID_WIDTH):

		for y in range(GRID_HEIGHT):

			var tile: Vector2i = Vector2i(x, y)
			var tile_rect: Rect2 = tile_to_rect(tile)

			# DUNGEON STONE FLOOR

			var tile_color: Color = Color(0.20, 0.22, 0.27)

			if (x + y) % 2 == 0:
				tile_color = Color(0.25, 0.27, 0.32)

			# MOSSY TERRAIN VARIATION

			if (x * 3 + y * 7) % 11 == 0:
				tile_color = Color(0.20, 0.29, 0.25)

			draw_rect(tile_rect, tile_color)

			draw_rect(
				tile_rect,
				Color(0.40, 0.45, 0.38),
				false,
				1.0)

			# BLOCKED TILES (BATU)

			if BLOCKED_TILES.has(tile):
				draw_rock(tile_rect.position)

			if WATER_TILES.has(tile):
				draw_rect(tile_rect.grow(-1.0), Color(0.12, 0.28, 0.45))

				for offset_y in [22.0, 42.0]:
					draw_line(
						tile_rect.position + Vector2(14, offset_y),
						tile_rect.position + Vector2(44, offset_y),
						Color(0.45, 0.70, 0.90, 0.7),
						2.0)


func draw_rock(tile_position: Vector2) -> void:

	# BACKGROUND TILE

	draw_rect(
		Rect2(tile_position, Vector2(TILE_SIZE, TILE_SIZE)),
		Color(0.12, 0.12, 0.15))

	# MAIN ROCK SHAPE

	draw_colored_polygon(
		PackedVector2Array([
			tile_position + Vector2(8, 50),
			tile_position + Vector2(12, 20),
			tile_position + Vector2(27, 8),
			tile_position + Vector2(47, 18),
			tile_position + Vector2(55, 48),
			tile_position + Vector2(38, 56)]),
		Color(0.40, 0.42, 0.46))

	# ROCK HIGHLIGHT

	draw_line(
		tile_position + Vector2(15, 22),
		tile_position + Vector2(28, 10),
		Color(0.62, 0.64, 0.68),
		3.0)

	# ROCK SHADOW (HANYA DI TILE BATU)

	draw_line(
		tile_position + Vector2(38, 56),
		tile_position + Vector2(55, 48),
		Color(0.18, 0.18, 0.22),
		3.0)


func draw_highlights() -> void:

	if current_turn_phase != PHASE_PLAYER:
		return

	if cmd_state != CmdState.MOVE_SELECT and cmd_state != CmdState.ACTION_MENU:
		return

	# PUTIH: TILE PEMAIN AKTIF

	draw_rect(
		tile_to_rect(player_grid_position).grow(-2.0),
		Color(1.0, 1.0, 1.0, 0.8),
		false,
		2.0)

	# BIRU: TILE YANG MASIH BISA DICAPAI

	if cmd_state == CmdState.MOVE_SELECT:

		for tile in get_reachable_tiles():
			var rect: Rect2 = tile_to_rect(tile).grow(-2.0)
			draw_rect(rect, Color(0.2, 0.6, 1.0, 0.18))
			draw_rect(rect, Color(0.35, 0.7, 1.0, 0.55), false, 1.0)

	# MERAH: MUSUH YANG BISA DISERANG SEKARANG

	for enemy in enemies:

		if can_attack_enemy(enemy):

			var target_rect: Rect2 = tile_to_rect(enemy["grid_position"]).grow(-2.0)
			draw_rect(target_rect, Color(1.0, 0.2, 0.15, 0.35))
			draw_rect(target_rect, Color(1.0, 0.3, 0.25), false, 2.0)


func draw_move_preview() -> void:

	var over_limit: bool = movement_distance > get_player_movement_limit()

	# PATH PREVIEW

	if cmd_state == CmdState.MOVE_SELECT:

		var path_color: Color = Color(0.1, 0.55, 0.9, 0.35)

		if over_limit:
			path_color = Color(0.9, 0.15, 0.1, 0.35)

		for tile in proposed_path:
			draw_rect(tile_to_rect(tile), path_color)

	# DESTINATION PREVIEW

	if is_inside_grid(selected_destination):

		var destination_color: Color = Color.GREEN

		if over_limit:
			destination_color = Color.RED

		var destination_rect: Rect2 = tile_to_rect(selected_destination)

		draw_rect(
			destination_rect,
			Color(destination_color, 0.30))

		draw_rect(
			destination_rect,
			destination_color,
			false,
			3.0)


func load_player_art() -> void:

	player_art = {}
	beast_art = {}
	for id in BEASTS:
		beast_art[id] = make_token_art(BEAST_TOKEN_PATH % id, BEASTS[id]["face"], BEASTS[id]["crop"])
	var portrait_id: String = str(GameManager.player_data.get("portrait_id", ""))

	for portrait in CharacterSelect.PORTRAITS:

		if portrait["id"] != portrait_id:
			continue

		player_art = make_token_art(portrait["path"], portrait["face_center"], PLAYER_CROP)


# {} = FILE TIDAK ADA
func make_token_art(path: String, face: Vector2, crop: float) -> Dictionary:

	if not ResourceLoader.exists(path):
		return {}

	# GAMBAR DIIMPOR TANPA MIPMAP: BUAT DI SINI SUPAYA TOKEN KECIL TIDAK BINTIK
	var image: Image = (load(path) as Texture2D).get_image()

	if image.is_compressed():
		image.decompress()

	image.generate_mipmaps()

	return {
		"texture": ImageTexture.create_from_image(image),
		"center": face,
		"radius": Vector2(crop, crop * image.get_width() / image.get_height())}


func draw_player_token(canvas: CanvasItem = self) -> void:

	var center: Vector2 = player_pixel_position + player_anim_offset
	var shifted: bool = shown_beast_hp() > 0
	var form_art: Dictionary = beast_art.get(beast_id, {}) if shifted else {}
	var art: Dictionary = form_art if not form_art.is_empty() else player_art
	# TRANSPARAN HANYA TOKEN DI PETA; BAYANGAN TUJUAN DAN TOKEN TUMBANG TIDAK
	var alpha: float = player_token_alpha if canvas == self else 1.0

	if not art.is_empty():
		draw_round_token(
			center, art, BEASTS[beast_id]["ring"] if shifted else PLAYER_RING_COLOR, canvas, alpha)
		if shifted and form_art.is_empty():
			draw_token_text(center + Vector2(0, -14), tr(BEASTS[beast_id]["name"]).to_upper(), 14, canvas)
		return

	# TOKEN LAMA (TANPA POTRET)

	# Shadow
	canvas.draw_circle(
		center + Vector2(0, 5),
		23,
		Color(0.05, 0.05, 0.05, 0.45 * alpha))

	# Outer aura
	canvas.draw_circle(
		center,
		22,
		Color(0.18, 0.38, 0.65, alpha))

	# Body / tunic
	canvas.draw_colored_polygon(
		PackedVector2Array([
			center + Vector2(-13, 4),
			center + Vector2(13, 4),
			center + Vector2(0, 19)]),
		Color(0.15, 0.35, 0.75, alpha))

	# Head
	canvas.draw_circle(
		center + Vector2(0, -6),
		9,
		Color(0.92, 0.72, 0.52, alpha))

	# Hair
	canvas.draw_arc(
		center + Vector2(0, -7),
		9,
		PI,
		TAU,
		16,
		Color(0.25, 0.15, 0.08, alpha),
		4.0)

	# Sword
	canvas.draw_line(
		center + Vector2(13, 2),
		center + Vector2(21, -13),
		Color(0.85, 0.90, 1.0, alpha),
		3.0)

	# Shield
	canvas.draw_colored_polygon(
		PackedVector2Array([
			center + Vector2(-17, -2),
			center + Vector2(-10, -5),
			center + Vector2(-9, 9),
			center + Vector2(-14, 14),
			center + Vector2(-18, 8)]),
		Color(0.65, 0.45, 0.20, alpha))

	if shifted:
		draw_token_text(center + Vector2(0, -14), tr(BEASTS[beast_id]["name"]).to_upper(), 14, canvas)


func draw_enemy_token(enemy: Dictionary) -> void:

	# CINCIN MERAH = MUSUH
	draw_round_token(
		token_center(enemy),
		ENEMY_TOKENS[enemy["token"]],
		Color(0.75, 0.22, 0.18))


func draw_round_token(
		center: Vector2, art: Dictionary, ring_color: Color, canvas: CanvasItem = self,
		alpha: float = 1.0) -> void:

	# BAYANGAN
	canvas.draw_circle(
		center + Vector2(0, 4), ENEMY_TOKEN_RADIUS, Color(0.05, 0.05, 0.05, 0.45 * alpha))

	# GAMBAR DIPOTONG BULAT: POLIGON LINGKARAN DENGAN UV
	var points: PackedVector2Array = PackedVector2Array()
	var uvs: PackedVector2Array = PackedVector2Array()

	for i in range(40):
		var direction: Vector2 = Vector2.from_angle(TAU * i / 40.0)
		points.append(center + direction * ENEMY_TOKEN_RADIUS)
		uvs.append(art["center"] + direction * art["radius"])

	canvas.draw_colored_polygon(points, Color(1.0, 1.0, 1.0, alpha), uvs, art["texture"])

	canvas.draw_arc(
		center, ENEMY_TOKEN_RADIUS, 0, TAU, 48, Color(ring_color, ring_color.a * alpha), 2.5, true)


# HP BAR DI BAWAH TOKEN

func draw_token_hp_bars() -> void:

	if not player_token_hidden:
		draw_player_hp_bar()

	for enemy in enemies:
		if is_enemy_on_map(enemy):
			draw_hp_bar(
				token_center(enemy),
				shown_hp(enemy),
				int(enemy["max_hp"]))

	for ally in allies:
		if int(ally["hp"]) > 0:
			draw_hp_bar(
				token_center(ally), shown_hp(ally), int(ally["max_hp"]))

	draw_token_badges()


func draw_player_hp_bar(canvas: CanvasItem = self) -> void:

	var center: Vector2 = player_pixel_position + player_anim_offset

	if shown_beast_hp() <= 0:
		draw_hp_bar(center, shown_hp({}), GameManager.get_player_stat("max_hp"), canvas)
		return

	# BENTUK BEAST: BAR AMBER BERISI HP BEAST
	var max_hp: int = int(BEASTS[beast_id]["hp"])
	var bar: Rect2 = Rect2(center + Vector2(-31, 23), Vector2(62, 12))
	var ratio: float = clampf(float(shown_beast_hp()) / max_hp, 0.0, 1.0)
	canvas.draw_rect(bar.grow(1.0), Color.BLACK)
	canvas.draw_rect(bar, Color(0.25, 0.16, 0.05))
	canvas.draw_rect(Rect2(bar.position, Vector2(bar.size.x * ratio, bar.size.y)), COLOR_BEAST_BAR)
	draw_token_text(bar.get_center(),
		"HP %s %d/%d" % [tr(BEASTS[beast_id]["name"]), shown_beast_hp(), max_hp], 11, canvas)


# TAMENG AC SEMUA UNIT + TANDA PRONE. DIGAMBAR SESUDAH BAR SUPAYA TIDAK TERTUTUP
func draw_token_badges() -> void:

	if not player_token_hidden:
		draw_ac_badge(player_pixel_position + player_anim_offset,
			player_shown_ac(), player_shown_ac() > player_base_ac())

	for enemy in enemies:
		if is_enemy_on_map(enemy):
			draw_ac_badge(token_center(enemy), int(enemy["ac"]))
			if enemy.get("prone", false):
				draw_token_text(token_center(enemy) + Vector2(0, -24), tr("PRONE"), 13)

	for ally in allies:
		if int(ally["hp"]) > 0:
			draw_ac_badge(token_center(ally), int(ally["ac"]))


func draw_ac_badge(
		center: Vector2, ac: int, raised: bool = false, canvas: CanvasItem = self) -> void:

	var at: Vector2 = center + AC_BADGE_OFFSET
	var points: PackedVector2Array = PackedVector2Array([
		at + Vector2(-10, -10), at + Vector2(10, -10), at + Vector2(10, 2),
		at + Vector2(0, 12), at + Vector2(-10, 2)])

	canvas.draw_colored_polygon(points, COLOR_BADGE_FILL)
	points.append(points[0])
	canvas.draw_polyline(
		points, COLOR_BADGE_RAISED if raised else COLOR_BADGE_LINE,
		3.0 if raised else 2.0, true)
	draw_token_text(at + Vector2(0, -1), str(ac), 14, canvas)


# TEKS KECIL BERGARIS HITAM, DIPUSATKAN DI at
func draw_token_text(
		at: Vector2, text: String, font_size: int, canvas: CanvasItem = self) -> void:

	var from: Vector2 = at + Vector2(
		-40, (TOKEN_FONT.get_ascent(font_size) - TOKEN_FONT.get_descent(font_size)) / 2.0)
	canvas.draw_string_outline(
		TOKEN_FONT, from, text, HORIZONTAL_ALIGNMENT_CENTER, 80, font_size, 3, Color.BLACK)
	canvas.draw_string(
		TOKEN_FONT, from, text, HORIZONTAL_ALIGNMENT_CENTER, 80, font_size, COLOR_BADGE_TEXT)


func draw_hp_bar(
		center: Vector2, hp: int, max_hp: int, canvas: CanvasItem = self) -> void:

	var ratio: float = clampf(float(hp) / float(maxi(1, max_hp)), 0.0, 1.0)
	var bar: Rect2 = Rect2(center + Vector2(-22, 24), Vector2(44, 6))
	var fill_color: Color = Color(0.2, 0.8, 0.3)

	if ratio <= 0.25:
		fill_color = Color(0.9, 0.25, 0.2)
	elif ratio <= 0.5:
		fill_color = Color(0.95, 0.75, 0.2)

	# BINGKAI HITAM, LALU ISI SESUAI SISA HP
	canvas.draw_rect(bar.grow(1.0), Color.BLACK)
	canvas.draw_rect(Rect2(bar.position, Vector2(bar.size.x * ratio, bar.size.y)), fill_color)


func draw_selection_rings() -> void:

	if token_is_selected():

		draw_arc(
			player_pixel_position,
			29,
			0,
			TAU,
			48,
			Color.YELLOW,
			3.0)

	if enemy_status_visible:

		draw_arc(
			grid_to_pixel(get_selected_enemy()["grid_position"]),
			29,
			0,
			TAU,
			48,
			Color.YELLOW,
			3.0)


func draw_attack_target_ring() -> void:

	# LINGKARAN HIJAU DI SASARAN HEAL
	if (cmd_state == CmdState.CONFIRM_ATTACK and pending_spell != ""
			and SpellData.SPELL_DATABASE[pending_spell].has("heal_dice")):
		draw_arc(
			player_pixel_position if support_target.is_empty()
				else grid_to_pixel(support_target["grid_position"]),
			29, 0, TAU, 48, ALLY_RING_COLOR, 3.0)

	# LINGKARAN MERAH DI TARGET SAAT MENUNGGU KONFIRMASI SERANGAN

	if cmd_state == CmdState.CONFIRM_ATTACK and not is_self_spell(pending_spell):

		draw_arc(
			grid_to_pixel(get_selected_enemy()["grid_position"]),
			29,
			0,
			TAU,
			48,
			Color.RED,
			3.0)

# EFEK KENA (KILATAN DI ATAS TOKEN)

func show_hit_effect(
		world_position: Vector2,
		delay: float = 0.0,
		color: Color = Color(1.0, 0.18, 0.12, 0.85)) -> void:

	var points: PackedVector2Array = PackedVector2Array()

	for i in range(24):
		points.append(Vector2.from_angle(TAU * i / 24.0) * 24.0)

	var flash: Polygon2D = Polygon2D.new()
	flash.polygon = points
	flash.color = color
	flash.position = world_position
	flash.z_index = 5
	add_child(flash)

	# MEMBESAR SAMBIL MEMUDAR, LALU HAPUS DIRI

	var tween: Tween = flash.create_tween()

	if delay > 0.0:
		flash.visible = false
		tween.tween_interval(delay)
		tween.tween_callback(flash.show)

	tween.tween_property(flash, "scale", Vector2(1.6, 1.6), HIT_EFFECT_DURATION)
	tween.parallel().tween_property(flash, "modulate:a", 0.0, HIT_EFFECT_DURATION)
	tween.tween_callback(flash.queue_free)


# ---------- EFEK PER SENJATA DAN HP BAR TERTUNDA (T-134) ----------

func player_hit_kind() -> String:

	if beast_hp > 0:
		return str(current_attack()["kind"])
	if uses_cantrip():
		return "magic"

	return WEAPON_HIT_KIND.get(GameManager.player_data.get("weapon", {}).get("id", ""), "slash")


func unit_hit_kind(unit: Dictionary) -> String:

	return UNIT_HIT_KIND.get(
		unit.get("id", ""), "arrow" if int(unit.get("attack_range", 1)) > 1 else "slash")


func player_magic_color() -> Color:

	var record: Dictionary = StatBuilder.class_record(GameManager.selected_class)
	return SPELL_COLORS.get(
		record.get("starting_equipment", {}).get("weapon_id", ""), COLOR_SPELL)


# TK-006: SELAMA BAR MASIH DITAHAN, WUJUD BEAST MASIH DIGAMBAR
func shown_beast_hp() -> int:

	if beast_id == "":
		return 0

	return mini(int(BEASTS[beast_id]["hp"]), beast_hp + beast_hp_pending)


func hold_beast_hp(amount: int, delay: float) -> void:

	if amount <= 0 or delay <= 0.0:
		return

	add_beast_pending(amount)
	var tween: Tween = create_tween()
	tween.tween_interval(delay)
	tween.tween_callback(add_beast_pending.bind(-amount))


func add_beast_pending(amount: int) -> void:

	beast_hp_pending = maxi(0, beast_hp_pending + amount)
	queue_redraw()


# unit {} = PEMAIN. DATA HP SUDAH BERKURANG, HANYA TAMPILAN BAR YANG DITAHAN
func hold_hp(unit: Dictionary, amount: int, delay: float) -> void:

	if amount <= 0 or delay <= 0.0:
		return

	add_pending_hp(unit, amount)
	var tween: Tween = create_tween()
	tween.tween_interval(delay)
	tween.tween_callback(add_pending_hp.bind(unit, -amount))


func add_pending_hp(unit: Dictionary, amount: int) -> void:

	if unit.is_empty():
		player_hp_pending = maxi(0, player_hp_pending + amount)
	else:
		unit["hp_pending"] = maxi(0, int(unit.get("hp_pending", 0)) + amount)

	queue_redraw()


func shown_hp(unit: Dictionary) -> int:

	if unit.is_empty():
		return mini(
			GameManager.get_player_stat("max_hp"),
			GameManager.get_player_stat("hp") + player_hp_pending)

	return mini(int(unit["max_hp"]), int(unit["hp"]) + int(unit.get("hp_pending", 0)))


# from = POSISI PENYERANG (MENENTUKAN ARAH TUSUKAN / PANAH)
func show_impact(
		where: Vector2,
		kind: String,
		from: Vector2,
		delay: float = 0.0,
		color: Color = COLOR_SPELL) -> void:

	var effect: Node2D = Node2D.new()
	effect.position = where
	effect.z_index = 7
	effect.set_meta("kind", kind)
	effect.set_meta("progress", 0.0)
	var angle: float = 0.0 if from == where else from.angle_to_point(where)
	effect.draw.connect(draw_impact.bind(effect, kind, angle, color))
	add_child(effect)

	var tween: Tween = effect.create_tween()

	if delay > 0.0:
		effect.visible = false
		tween.tween_interval(delay)
		tween.tween_callback(effect.show)

	tween.tween_method(set_impact_progress.bind(effect), 0.0, 1.0,
		ARROW_STUCK_TIME if kind == "arrow" else IMPACT_TIME)
	tween.tween_callback(effect.queue_free)


func set_impact_progress(progress: float, effect: Node2D) -> void:

	effect.set_meta("progress", progress)
	effect.queue_redraw()


func draw_impact(effect: Node2D, kind: String, angle: float, color: Color) -> void:

	var t: float = effect.get_meta("progress")
	var fade: float = 1.0 - t * t
	var grow: float = minf(1.0, t * 3.0) # gerakan cepat di awal
	var forward: Vector2 = Vector2.from_angle(angle)
	var side: Vector2 = forward.orthogonal()

	match kind:

		"slash": # tiga goresan miring
			for i in range(3):
				var shift: Vector2 = Vector2(9, 9) * (i - 1)
				var start: Vector2 = Vector2(20, -22) + shift
				var end: Vector2 = start.lerp(Vector2(-20, 22) + shift, grow)
				effect.draw_line(start, end, Color(0.1, 0.1, 0.1, fade), 7.0 - absi(i - 1) * 2.0)
				effect.draw_line(start, end, Color(1, 1, 1, fade), 4.0 - absi(i - 1) * 1.5)

		"pierce": # ujung runcing menusuk dari arah penyerang
			var tip: Vector2 = forward * lerpf(-14.0, 12.0, grow)
			var base: Vector2 = tip - forward * 38.0
			effect.draw_colored_polygon(
				PackedVector2Array([tip, base + side * 8.0, base - side * 8.0]),
				Color(0.92, 0.96, 1.0, fade))
			for turn in [-0.9, -0.45, 0.45, 0.9]:
				var ray: Vector2 = forward.rotated(turn)
				effect.draw_line(tip + ray * 6.0, tip + ray * (6.0 + 18.0 * grow),
					Color(1.0, 0.95, 0.6, fade), 3.0)

		"blunt": # gelombang benturan
			effect.draw_arc(Vector2.ZERO, lerpf(8.0, 34.0, t), 0, TAU, 40,
				Color(1.0, 0.8, 0.25, fade), 6.0 * (1.0 - t) + 1.0)
			for i in range(8):
				var ray: Vector2 = Vector2.from_angle(TAU * i / 8.0 + 0.4)
				effect.draw_line(ray * (10.0 + 14.0 * t), ray * (20.0 + 20.0 * t),
					Color(1, 1, 1, fade), 4.0)

		"arrow": # anak panah menancap, lalu memudar
			var alpha: float = 1.0 if t < 0.65 else (1.0 - t) / 0.35
			var tip: Vector2 = forward * -6.0
			var tail: Vector2 = tip - forward * 30.0
			effect.draw_line(tail, tip, Color(0.1, 0.08, 0.05, alpha), 6.0)
			effect.draw_line(tail, tip, Color(COLOR_ARROW, alpha), 3.0)
			for offset in [0.0, 6.0]:
				var root_point: Vector2 = tail + forward * offset
				effect.draw_line(root_point, root_point - forward * 7.0 + side * 7.0, Color(0.95, 0.95, 0.9, alpha), 3.0)
				effect.draw_line(root_point, root_point - forward * 7.0 - side * 7.0, Color(0.95, 0.95, 0.9, alpha), 3.0)

		"magic": # cipratan sihir sewarna spell
			effect.draw_circle(Vector2.ZERO, 10.0 + 18.0 * t, Color(color, 0.55 * fade))
			for i in range(12):
				var drop: Vector2 = Vector2.from_angle(TAU * i / 12.0) * (8.0 + (26.0 + 10.0 * (i % 3)) * t)
				effect.draw_circle(drop, 6.0 * (1.0 - t) + 1.5, Color(color.lightened(0.25), fade))


# TEKS MELAYANG (ANGKA DAMAGE / MISS) DI ATAS TOKEN

func show_floating_text(
		world_position: Vector2,
		text: String,
		color: Color,
		delay: float = 0.0) -> void:

	var label: Label = Label.new()

	label.text = text
	label.size = Vector2(120, 36)
	label.position = world_position - Vector2(60, 44)
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	label.z_index = 10
	label.add_theme_font_size_override("font_size", 28)
	label.add_theme_color_override("font_color", color)
	label.add_theme_color_override("font_outline_color", Color.BLACK)
	label.add_theme_constant_override("outline_size", 8)
	add_child(label)

	# NAIK SAMBIL MEMUDAR, LALU HAPUS DIRI

	var tween: Tween = label.create_tween()

	if delay > 0.0:
		label.visible = false
		tween.tween_interval(delay)
		tween.tween_callback(label.show)

	tween.tween_property(
		label,
		"position:y",
		label.position.y - 36.0,
		FLOAT_TEXT_DURATION)

	tween.parallel().tween_property(
		label,
		"modulate:a",
		0.0,
		FLOAT_TEXT_DURATION * 0.35).set_delay(FLOAT_TEXT_DURATION * 0.65)

	tween.tween_callback(label.queue_free)


# ==================================================
# 12B. ANIMASI (T-129)
# ==================================================

func token_center(unit: Dictionary) -> Vector2:

	return grid_to_pixel(unit["grid_position"]) + unit.get("anim_offset", Vector2.ZERO)


# JARAK DEKAT = MAJU LALU KEMBALI; JARAK JAUH = PROYEKTIL. unit {} = PEMAIN.
# HASIL = DETIK SAMPAI SERANGAN MENGENAI SASARAN
func animate_attack(unit: Dictionary, from: Vector2, to: Vector2, ranged: bool) -> float:

	if ranged:
		# pemain dengan cantrip menembakkan bola sihir, bukan anak panah
		if unit.is_empty() and uses_cantrip():
			return play_projectile(from, to, player_magic_color())
		return play_projectile(from, to, COLOR_ARROW, 0.0, true)

	var reach: Vector2 = from.direction_to(to) * LUNGE_DISTANCE
	var tween: Tween = create_tween()
	var move: Callable = set_anim_offset.bind(unit)
	tween.tween_method(move, Vector2.ZERO, reach, LUNGE_OUT_TIME)
	tween.tween_method(move, reach, Vector2.ZERO, LUNGE_BACK_TIME)

	return LUNGE_OUT_TIME


func set_anim_offset(offset: Vector2, unit: Dictionary) -> void:

	if unit.is_empty():
		player_anim_offset = offset
	else:
		unit["anim_offset"] = offset

	queue_redraw()


func play_projectile(
		from: Vector2,
		to: Vector2,
		color: Color,
		wait_time: float = 0.0,
		arrow: bool = false) -> float:

	var shape: PackedVector2Array = PackedVector2Array()

	if arrow:
		shape = PackedVector2Array([
			Vector2(14, 0), Vector2(2, -5), Vector2(2, -2), Vector2(-14, -2),
			Vector2(-14, 2), Vector2(2, 2), Vector2(2, 5)])
	else:
		for i in range(16):
			shape.append(Vector2.from_angle(TAU * i / 16.0) * 8.0)

	var bolt: Polygon2D = Polygon2D.new()
	bolt.polygon = shape
	bolt.color = color
	bolt.position = from
	bolt.rotation = from.angle_to_point(to)
	bolt.z_index = 6
	bolt.visible = wait_time <= 0.0
	add_child(bolt)

	var travel: float = clampf(from.distance_to(to) / PROJECTILE_SPEED, 0.1, 0.35)
	var tween: Tween = bolt.create_tween()

	if wait_time > 0.0:
		tween.tween_interval(wait_time)
		tween.tween_callback(bolt.show)

	tween.tween_property(bolt, "position", to, travel)
	tween.tween_callback(bolt.queue_free)

	return wait_time + travel


# GETARKAN PETA SAJA. YANG DIGESER TRANSFORM VIEWPORT, BUKAN "position", JADI
# KAMERA DAN HUD TIDAK TERGANGGU. _exit_tree MENGEMBALIKANNYA
func shake_screen(delay: float = 0.0) -> void:

	var tween: Tween = create_tween()

	if delay > 0.0:
		tween.tween_interval(delay)

	tween.tween_method(set_shake, 1.0, 0.0, SHAKE_TIME)


func set_shake(strength: float) -> void:

	var offset: Vector2 = Vector2(
		randf_range(-1.0, 1.0), randf_range(-1.0, 1.0)) * SHAKE_STRENGTH * strength
	get_viewport().canvas_transform = Transform2D(0.0, offset)


# KILATAN HIJAU SAAT HEAL
func show_heal_effect(world_position: Vector2) -> void:

	show_hit_effect(world_position, 0.0, Color(0.3, 1.0, 0.45, 0.8))


# PEMAIN KENA SERANGAN: KILAT, ANGKA, GETAR BILA CRITICAL, MEMUDAR BILA TUMBANG
func show_player_hit(damage: int, critical: bool, delay: float) -> void:

	show_hit_effect(player_pixel_position, delay)
	show_floating_text(player_pixel_position, "-%d" % damage, Color(1.0, 0.35, 0.3), delay)

	if critical:
		shake_screen(delay)

	if GameManager.get_player_stat("hp") <= 0:
		fade_player(delay)


func show_attack_on_player(attacker: Dictionary, hp_before: int, delay: float) -> void:

	hold_hp({}, hp_before - GameManager.get_player_stat("hp"), delay)
	hold_beast_hp(beast_absorbed_last, delay)
	show_impact(player_pixel_position, unit_hit_kind(attacker),
		grid_to_pixel(attacker["grid_position"]), delay)


# TOKEN MUSUH / NPC YANG TUMBANG: SALINAN GAMBARNYA MEMUDAR (ASLINYA SUDAH TIDAK DIGAMBAR)
func fade_unit(unit: Dictionary, delay: float) -> void:

	var center: Vector2 = grid_to_pixel(unit["grid_position"])
	var art: Dictionary = ENEMY_TOKENS[unit["token"]] if unit.has("token") else ALLY_TOKENS[unit["id"]]
	var ring: Color = Color(0.75, 0.22, 0.18) if unit.has("token") else ALLY_RING_COLOR

	fade_ghost(
		func(canvas: CanvasItem) -> void:
			draw_round_token(center, art, ring, canvas)
			if shown_hp(unit) > 0:
				draw_hp_bar(center, shown_hp(unit), int(unit["max_hp"]), canvas)
			draw_ac_badge(center, int(unit["ac"]), false, canvas),
		delay)


func fade_player(delay: float) -> void:

	if player_token_hidden:
		return

	player_token_hidden = true
	fade_ghost(
		func(canvas: CanvasItem) -> void:
			draw_player_token(canvas)
			if shown_hp({}) > 0:
				draw_player_hp_bar(canvas)
			draw_ac_badge(player_pixel_position, player_shown_ac(), false, canvas),
		delay)
	queue_redraw()


# painter(canvas) MENGGAMBAR TOKEN KE NODE SEMENTARA YANG MEMUDAR
func fade_ghost(painter: Callable, delay: float) -> void:

	var ghost: Node2D = Node2D.new()
	ghost.texture_filter = texture_filter
	ghost.draw.connect(painter.bind(ghost))
	add_child(ghost)

	var tween: Tween = ghost.create_tween()

	if delay > 0.0:
		tween.tween_interval(delay)
		tween.tween_callback(ghost.queue_redraw) # HP bar turun saat serangan sampai

	tween.tween_property(ghost, "modulate:a", 0.0, DEATH_FADE_TIME)
	tween.tween_callback(ghost.queue_free)


# ==================================================
# 12C. BAYANGAN TUJUAN DAN JEJAK KAKI (T-131)
# ==================================================

# TOKEN SEMI-TRANSPARAN DI PETAK YANG DIPILIH SEBELUM CONFIRM
func sync_destination_ghost() -> void:

	var show_ghost: bool = (
		cmd_state == CmdState.MOVE_SELECT
		and is_inside_grid(selected_destination))

	if destination_ghost == null:
		if not show_ghost:
			return
		destination_ghost = Node2D.new()
		destination_ghost.texture_filter = texture_filter
		destination_ghost.modulate = Color(1.0, 1.0, 1.0, 0.5)
		destination_ghost.draw.connect(draw_player_token.bind(destination_ghost))
		add_child(destination_ghost)

	destination_ghost.visible = show_ghost

	if show_ghost:
		var target: Vector2 = grid_to_pixel(selected_destination) - player_pixel_position
		if destination_ghost.position != target:
			destination_ghost.position = target
			destination_ghost.queue_redraw()


# TIGA TAPAK ANTARA DUA PETAK, KIRI-KANAN BERGANTIAN
func add_footprints(from: Vector2i, to: Vector2i, color: Color) -> void:

	var start: Vector2 = grid_to_pixel(from)
	var end: Vector2 = grid_to_pixel(to)
	var direction: Vector2 = start.direction_to(end)

	for i in range(3):
		var side: float = 1.0 if footprints.size() % 2 == 0 else -1.0
		var mark: Dictionary = {
			"at": start.lerp(end, (i + 0.5) / 3.0) + direction.orthogonal() * 7.0 * side,
			"angle": direction.angle(),
			"color": color,
			"alpha": 0.0}
		footprints.append(mark)
		var tween: Tween = create_tween()
		tween.tween_interval(i * MOVE_DURATION / 3.0)
		tween.tween_method(set_footprint_alpha.bind(mark), 0.0, 0.75, 0.12)


func set_footprint_alpha(alpha: float, mark: Dictionary) -> void:

	mark["alpha"] = alpha
	queue_redraw()


func clear_footprints() -> void:

	footprints.clear()
	queue_redraw()


func draw_footprints() -> void:

	for mark in footprints:
		var color: Color = Color(mark["color"], mark["alpha"])
		draw_set_transform(mark["at"], mark["angle"])
		# TELAPAK DAN TUMIT
		draw_circle(Vector2(2.0, 0.0), 4.0, color)
		draw_circle(Vector2(-5.0, 0.0), 2.8, color)

	draw_set_transform(Vector2.ZERO)


# ==================================================
# 13. HUD (JEMBATAN KE combat_hud.gd)
# ==================================================

func build_hud_state() -> Dictionary:

	var is_player_phase: bool = current_turn_phase == PHASE_PLAYER
	var has_path: bool = not proposed_path.is_empty()
	var over_limit: bool = movement_distance > get_player_movement_limit()
	var enemy: Dictionary = get_selected_enemy()

	# PANEL KONTEKS: DITURUNKAN DARI cmd_state

	var context_title: String = "MOVEMENT"
	var context_info: String = "Select Character"
	var context_color: Color = Color.WHITE
	var confirm_text: String = "CONFIRM"
	var confirm_enabled: bool = not over_limit
	var show_context_buttons: bool = has_path

	match cmd_state:

		CmdState.CONFIRM_ATTACK:

			if pending_spell != "":
				context_title = "SPELL"
				context_info = spell_confirm_text() + spell_info()
				confirm_text = "CAST"
			else:
				context_title = "ATTACK"
				context_info = attack_info(enemy)
				confirm_text = "ATTACK"
			confirm_enabled = true
			show_context_buttons = true

		CmdState.CONFIRM_END_TURN:

			context_title = "END TURN"
			context_info = "End your turn?"
			confirm_text = "END TURN"
			confirm_enabled = true
			show_context_buttons = true

		_:

			if has_path:

				context_info = "Distance: %d / %d tiles" % [
					movement_distance,
					get_player_movement_limit()]

				if over_limit:
					context_color = Color(1.0, 0.35, 0.3)
				else:
					context_color = Color(0.4, 1.0, 0.4)

				if not over_limit and path_provokes(proposed_path):
					context_info += tr(" - Opportunity attack!")
					context_color = Color(1.0, 0.6, 0.2)

			elif token_is_selected() and is_movement_used():

				if can_attack_any_enemy():
					context_info = tr("Moved - Attack or End Turn")
				else:
					context_info = tr("Movement used - End Turn")

				context_color = Color(1.0, 0.6, 0.2)

			elif token_is_selected():

				context_info = "Choose destination"

	# SUBMENU HUD

	var menu: String = ""

	if cmd_state == CmdState.ACTION_MENU:
		menu = "action"
	elif cmd_state == CmdState.BONUS_MENU:
		menu = "bonus"

	var back_visible: bool = (
		has_path
		or cmd_state == CmdState.ACTION_MENU
		or cmd_state == CmdState.BONUS_MENU
		or cmd_state == CmdState.CONFIRM_ATTACK
		or cmd_state == CmdState.CONFIRM_END_TURN)

	return {
		"map_name": tr(map_name),
		"turn_text": "TURN %d - %s" % [
			current_turn_number, current_turn_phase if acting_ally.is_empty() else "ALLY"],
		"commands_visible": is_player_phase,

		"player_visible": token_is_selected(),
		"player_title": "%s - %s" % [GameManager.selected_class,
			tr(BEASTS[beast_id]["name"]) + " form" if beast_hp > 0 else GameManager.selected_race],
		"player_hp": shown_beast_hp() if shown_beast_hp() > 0 else shown_hp({}),
		"player_max_hp": (int(BEASTS[beast_id]["hp"]) if shown_beast_hp() > 0
			else GameManager.get_player_stat("max_hp")),
		"player_stats": druid_hp_line() + status_text() + slot_text() + "ATK +%d  DMG %s  AC %d  RNG %d" % [
			weapon_attack_bonus(),
			damage_summary(),
			player_shown_ac(),
			weapon_range()],

		"context_title": context_title,
		"context_info": context_info,
		"context_color": context_color,
		"status_line": "Moves left: %d/%d   Action: %s" % [
			movement_remaining,
			movement_budget,
			"Used" if player_attack_used else "Ready"],
		"show_context_buttons": show_context_buttons,
		"confirm_text": confirm_text,
		"confirm_enabled": confirm_enabled,

		"enemy_visible": enemy_status_visible,
		"enemy_title": "ENEMY: %s" % str(enemy["name"]),
		"enemy_hp": shown_hp(enemy),
		"enemy_max_hp": int(enemy["max_hp"]),
		"enemy_stats": "ATK +%d  DMG %s  AC %d" % [
			int(enemy["attack_bonus"]),
			enemy["damage"],
			int(enemy["ac"])],

		"menu": menu,
		"target_count": target_choices().size(),
		"target_number": target_position_in(target_choices()) + 1,
		"berry_prompt": {} if berry_prompt <= 0 else {
			"count": berry_prompt,
			"max": berry_max_count(),
			"owned": GameManager.get_item_qty("healing_berries"),
			"heal": mini(
				berry_prompt * int(ItemDatabase.ITEM_DATABASE["healing_berries"]["heal_flat"]),
				GameManager.get_player_stat("max_hp") - GameManager.get_player_stat("hp"))},
		"move_enabled": not is_movement_used(),
		"action_enabled": not player_attack_used or has_usable_spell(),
		"back_visible": back_visible,
		"bonus_actions": get_bonus_page(),
		"actions": (get_beast_entries() if beast_page
			else get_spell_page() if spell_page else get_action_page()),
		"round": current_turn_number,
		"turn_order": get_turn_order(),

		"message": combat_message}


func _on_hud_command(command: String) -> void:

	if story_active:
		return

	# POPUP JUMLAH BERRY TERBUKA: HANYA TOMBOL POPUP YANG DITERIMA
	if berry_prompt > 0:
		match command:
			"berry_less":
				berry_prompt = maxi(1, berry_prompt - 1)
			"berry_more":
				berry_prompt = mini(berry_max_count(), berry_prompt + 1)
			"berry_max":
				berry_prompt = berry_max_count()
			"berry_confirm", "confirm":
				eat_berries()
			"berry_cancel", "cancel", "back":
				berry_prompt = 0
		queue_redraw()
		return

	# CENTER BOLEH KAPAN SAJA: KE UNIT YANG SEDANG GILIRAN

	if command == "center":
		if not acting_ally.is_empty():
			focus_on(grid_to_pixel(acting_ally["grid_position"]))
		elif current_turn_phase == PHASE_ENEMY:
			focus_on(grid_to_pixel(enemies[acting_enemy_index]["grid_position"]))
		else:
			focus_on_player()
		return

	# TAP CHIP TURN ORDER: KAMERA KE UNIT ITU, BOLEH KAPAN SAJA

	if command.begins_with("focus:"):
		var unit_id: String = command.trim_prefix("focus:")
		if unit_id == "player":
			focus_on_player()
		else:
			var index: int = int(unit_id.get_slice("#", 1))
			var list: Array[Dictionary] = allies if unit_id.begins_with("ally#") else enemies
			focus_on(grid_to_pixel(list[index]["grid_position"]))
		return

	# TOMBOL X DI KARTU MUSUH: BOLEH KAPAN SAJA

	if command == "close_enemy":
		enemy_status_visible = false
		queue_redraw()
		return

	# PERINTAH DARI TOMBOL HUD HANYA SAAT GILIRAN PEMAIN & TOKEN TIDAK SEDANG JALAN

	if current_turn_phase != PHASE_PLAYER:
		return

	if cmd_state == CmdState.MOVING:
		return

	if command.begins_with("ability:spell:"):
		request_spell(command.trim_prefix("ability:spell:"))
		queue_redraw()
		return

	match command:

		"end_turn":
			request_end_turn()

		"confirm":
			confirm_current()

		"cancel", "back":
			go_back()

		"move":

			if is_movement_used():
				return

			combat_message = "Tap a tile to choose a destination."
			change_state(CmdState.MOVE_SELECT)

		"action":

			if cmd_state == CmdState.ACTION_MENU:
				change_state(CmdState.MOVE_SELECT)
			else:
				action_page_index = 0
				change_state(CmdState.ACTION_MENU)

		"bonus":

			if cmd_state == CmdState.BONUS_MENU:
				change_state(CmdState.MOVE_SELECT)
			else:
				bonus_page_index = 0
				change_state(CmdState.BONUS_MENU)

		"ability:second_wind":
			use_second_wind()

		"ability:actions_more":
			action_page_index += 1

		"ability:bonus_more":
			bonus_page_index += 1

		"ability:turn_undead":
			use_turn_undead()

		"ability:preserve_life":
			use_preserve_life()

		"ability:wild_shape":
			beast_page = get_wild_shape_block_reason() == ""

		"ability:beast:wolf", "ability:beast:boar", "ability:beast:panther", "ability:beast:black_bear":
			use_wild_shape(command.trim_prefix("ability:beast:"))

		"target_prev":
			cycle_target(-1)

		"target_next":
			cycle_target(1)

		"ability:revert_form":
			use_revert_form()

		"ability:reckless":
			use_reckless()

		"ability:action_surge":
			use_action_surge()

		"ability:flurry":
			use_flurry()

		"ability:patient_defense":
			use_patient_defense()

		"ability:step_dash":
			use_bonus_dash(true)

		"ability:step_disengage":
			use_bonus_disengage(true)

		"ability:cunning_dash":
			use_bonus_dash(false)

		"ability:cunning_disengage":
			use_bonus_disengage(false)

		"ability:hide":
			use_hide()

		"ability:create_slot":
			use_create_slot()

		"ability:smite_toggle":
			smite_auto = not smite_auto

		"ability:potion":
			use_potion_action()

		"ability:berry":
			open_berry_prompt()

		"ability:rage":
			use_rage()

		"ability:unarmed_strike":
			use_unarmed_strike()

		"ability:spells":
			spell_page = has_usable_spell()
			spell_page_index = 0

		"ability:spells_more":
			spell_page_index += 1

		"ability:toggle:shield":
			shield_auto = not shield_auto

		"ability:toggle:hellish_rebuke":
			rebuke_auto = not rebuke_auto

		"ability:dash":
			use_dash()

		"ability:disengage":
			use_disengage()

		"ability_attack", "ability:attack":

			# JIKA GAGAL (MIS. DI LUAR JANGKAUAN), PEMAIN KEMBALI KE MOVE_SELECT DENGAN PESAN

			change_state(CmdState.MOVE_SELECT)

			# TARGET TERPILIH TIDAK BISA DISERANG: PINDAH KE MUSUH LAIN YANG BISA

			select_living_enemy()

			if not can_attack_enemy(get_selected_enemy()):
				for i in range(enemies.size()):
					if can_attack_enemy(enemies[i]):
						selected_enemy_index = i
						break

			enemy_status_visible = true
			request_attack()

	queue_redraw()
