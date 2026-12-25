extends Node
# PEMUTAR MUSIK (T-051). Pasang sebagai autoload bernama "Music".
# Trek dipilih otomatis dari scene aktif; scene lain tidak perlu memanggil apa pun.
# MP3 dicari di assets/audio/music/ lewat nomor trek Pixabay di nama file.

const FOLDER: String = "res://assets/audio/music/"
const SETTINGS_PATH: String = "user://settings.cfg"
const BUS: String = "Music"
const FADE_SECONDS: float = 2.0
const DUCK_DB: float = -10.0 # SAAT NARASI BERSUARA (T-048)
const DEFAULT_VOLUME: float = 0.7
const TRACKS: Dictionary = {"menu": "236809", "char_select": "420207", "narration": "463719",
	"combat": "217791", "boss": "239599"}
# Menyamakan kekerasan: trek menu asli sekitar 13 dB lebih pelan.
const TRACK_GAIN_DB: Dictionary = {"menu": 8.0, "char_select": -4.0, "narration": -4.0,
	"combat": -4.0, "boss": 3.0}
# Detik untuk kembali ke awal, supaya hening di ujung file terlewat.
const TRACK_END: Dictionary = {"menu": 207.5, "combat": 122.6, "boss": 187.0}
# Scene combat ditangani combat_track(). Scene di luar daftar = tanpa musik.
const COMBAT_SCENE: String = "res://scenes/main/main.tscn"
const BOSS_ID: String = "goblin_boss"
const SCENE_TRACKS: Dictionary = {
	"res://scenes/ui/main_menu.tscn": "menu",
	"res://scenes/ui/credits.tscn": "menu",
	"res://scenes/ui/character_select.tscn": "char_select",
	"res://scenes/ui/prologue.tscn": "narration"}

var current_track: String = ""
var volume: float = DEFAULT_VOLUME
var ducked: bool = false
var players: Array[AudioStreamPlayer] = []
var active: int = 0
var fade: Tween
var last_scene: String = ""


func _ready() -> void:

	if AudioServer.get_bus_index(BUS) < 0:
		AudioServer.add_bus()
		AudioServer.set_bus_name(AudioServer.bus_count - 1, BUS)

	for i in 2:
		var player := AudioStreamPlayer.new()
		player.bus = BUS
		add_child(player)
		players.append(player)

	var config := ConfigFile.new()

	if config.load(SETTINGS_PATH) == OK:
		volume = clampf(float(config.get_value("audio", "music", DEFAULT_VOLUME)), 0.0, 1.0)

	apply_volume()


func _process(_delta: float) -> void:

	var scene: Node = get_tree().current_scene

	if scene != null and scene.scene_file_path != last_scene:
		last_scene = scene.scene_file_path
		if last_scene != COMBAT_SCENE:
			play_track(SCENE_TRACKS.get(last_scene, ""))

	if scene != null and scene.scene_file_path == COMBAT_SCENE:
		play_track(combat_track(scene))

	if TRACK_END.has(current_track) and players[active].playing:
		if players[active].get_playback_position() >= TRACK_END[current_track]:
			players[active].seek(0.0)


# Hanya membaca state main.gd. Setelah menang/kalah musik berhenti agar jingle terdengar.

func combat_track(scene: Node) -> String:

	if scene.get("current_turn_phase") in ["VICTORY", "DEFEAT"]:
		return ""

	var enemies: Variant = scene.get("enemies")

	if enemies is Array:
		for enemy in enemies:
			if enemy.get("id", "") == BOSS_ID:
				return "boss"

	return "combat"


# "" = berhenti (fade). Trek yang sama tidak diulang dari awal.

func play_track(track: String) -> void:

	if track == current_track:
		return

	current_track = track

	if fade:
		fade.kill()

	var old: AudioStreamPlayer = players[active]
	active = 1 - active
	var next: AudioStreamPlayer = players[active]
	next.stop()
	next.volume_linear = 0.0
	next.stream = load_track(track)

	fade = create_tween().set_parallel()
	fade.tween_property(old, "volume_linear", 0.0, FADE_SECONDS)

	if next.stream:
		next.play()
		fade.tween_property(next, "volume_linear",
			db_to_linear(TRACK_GAIN_DB.get(track, 0.0)), FADE_SECONDS)

	fade.chain().tween_callback(old.stop)


func load_track(track: String) -> AudioStream:

	if not TRACKS.has(track):
		return null

	for file in ResourceLoader.list_directory(FOLDER):
		if TRACKS[track] in file and file.get_extension().to_lower() in ["mp3", "ogg"]:
			var stream: AudioStream = load(FOLDER + file)
			stream.set("loop", true)
			return stream

	push_warning("Musik belum ada: " + track)
	return null


# ---------- PENGATURAN (dipakai layar SETTINGS, T-052) ----------

func get_volume() -> float:

	return volume


# 0.0 - 1.0; langsung tersimpan.

func set_volume(value: float) -> void:

	volume = clampf(value, 0.0, 1.0)
	apply_volume()

	var config := ConfigFile.new()
	config.load(SETTINGS_PATH) # pertahankan pengaturan lain
	config.set_value("audio", "music", volume)
	config.save(SETTINGS_PATH)


func set_ducked(value: bool) -> void:

	ducked = value
	apply_volume()


func apply_volume() -> void:

	var bus: int = AudioServer.get_bus_index(BUS)
	AudioServer.set_bus_mute(bus, volume <= 0.0)
	AudioServer.set_bus_volume_db(bus, linear_to_db(maxf(volume, 0.0001)) + (DUCK_DB if ducked else 0.0))
