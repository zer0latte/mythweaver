extends Node
# SEMUA SUARA GAME (DIBUAT LEWAT KODE). Pemanggil cukup play() / play_attack().

const SFX_RATE: int = 22050

# CLASS YANG TIDAK ADA DI SINI = SERANGAN JARAK DEKAT
const CLASS_ATTACK_STYLE: Dictionary = {
	"Ranger": "arrow",
	"Wizard": "fire",
	"Sorcerer": "fire",
	"Warlock": "ray",
	"Cleric": "ray",
	"Druid": "ray",
	"Bard": "ray"}

var cache: Dictionary = {} # nama suara -> AudioStreamWAV (dibuat sekali saja)


func play_attack(class_key: String, is_hit: bool) -> void:

	var style: String = CLASS_ATTACK_STYLE.get(class_key, "melee")
	play(style + ("_hit" if is_hit else "_miss"))


# MENGEMBALIKAN PEMUTARNYA SUPAYA BISA DIHENTIKAN (null KALAU TIDAK DIKENAL)
func play(sound: String) -> AudioStreamPlayer:

	if not cache.has(sound):
		cache[sound] = make(sound)

	if cache[sound] == null:
		push_warning("SFX tidak dikenal: " + sound)
		return null

	var player: AudioStreamPlayer = AudioStreamPlayer.new()
	player.stream = cache[sound]

	# SEDIKIT VARIASI NADA AGAR TIDAK MONOTON (LAGU TIDAK DIUBAH)
	if sound != "victory" and sound != "defeat":
		player.pitch_scale = randf_range(0.93, 1.07)

	add_child(player)
	player.finished.connect(player.queue_free)
	player.play()
	return player


func make(sound: String) -> AudioStreamWAV:

	match sound:
		"melee_hit":
			return make_melee_hit()
		"melee_miss":
			return make_melee_miss()
		"arrow_hit":
			return make_arrow(true)
		"arrow_miss":
			return make_arrow(false)
		"fire_hit":
			return make_fire(true)
		"fire_miss":
			return make_fire(false)
		"ray_hit":
			return make_ray(true)
		"ray_miss":
			return make_ray(false)
		"step_light":
			return make_step(false)
		"step_heavy":
			return make_step(true)
		"heal":
			return make_heal()
		"victory":
			return make_victory()
		"defeat":
			return make_defeat()
		"dice_roll":
			return make_dice_roll()
		"dice_land":
			return make_dice_land()
		"button":
			return make_button_click()

	return null


# ---------- ALAT BANTU ----------

# SAMPEL -> DISAMAKAN KERASNYA KE "peak" -> STREAM 16-BIT

func to_stream(samples: PackedFloat32Array, peak: float) -> AudioStreamWAV:

	var loudest: float = 0.001

	for value in samples:
		loudest = maxf(loudest, absf(value))

	var data: PackedByteArray = PackedByteArray()
	data.resize(samples.size() * 2)

	for i in range(samples.size()):
		data.encode_s16(i * 2, int(samples[i] / loudest * peak * 32767.0))

	var stream: AudioStreamWAV = AudioStreamWAV.new()
	stream.format = AudioStreamWAV.FORMAT_16_BITS
	stream.mix_rate = SFX_RATE
	stream.data = data
	return stream


func silence(seconds: float) -> PackedFloat32Array:

	var samples: PackedFloat32Array = PackedFloat32Array()
	samples.resize(int(SFX_RATE * seconds))
	samples.fill(0.0)
	return samples


# ANGIN: DESIS DISARING SEMPIT, NADANYA BERGERAK from -> to -> back

func add_whoosh(samples: PackedFloat32Array, start: float, length: float,
		from_hz: float, to_hz: float, back_hz: float, volume: float) -> void:

	var low: float = 0.0
	var band: float = 0.0
	var first: int = int(SFX_RATE * start)
	var count: int = int(SFX_RATE * length)

	for i in range(count):
		if first + i >= samples.size():
			return

		var p: float = float(i) / count
		var hz: float = lerpf(from_hz, to_hz, p * 2.0) if p < 0.5 else lerpf(to_hz, back_hz, p * 2.0 - 1.0)
		var f: float = 2.0 * sin(PI * hz / SFX_RATE)
		low += f * band
		var high: float = randf_range(-1.0, 1.0) - low - 0.35 * band
		band += f * high
		samples[first + i] += band * pow(sin(PI * p), 2.0) * volume


# HANTAMAN: NADA RENDAH YANG TURUN CEPAT

func add_thud(samples: PackedFloat32Array, start: float, from_hz: float, to_hz: float,
		decay: float, volume: float) -> void:

	var phase: float = 0.0
	var first: int = int(SFX_RATE * start)

	for i in range(first, samples.size()):
		var t: float = float(i - first) / SFX_RATE
		phase += TAU * lerpf(from_hz, to_hz, minf(t / 0.1, 1.0)) / SFX_RATE
		samples[i] += sin(phase) * minf(t / 0.002, 1.0) * exp(-t * decay) * volume


# BASAH (DAGING): DESIS TUMPUL YANG BERGUMPAL-GUMPAL

func add_splat(samples: PackedFloat32Array, start: float, decay: float, volume: float) -> void:

	var low: float = 0.0
	var lump: float = 1.0
	var first: int = int(SFX_RATE * start)

	for i in range(first, samples.size()):
		var t: float = float(i - first) / SFX_RATE

		if (i - first) % 140 == 0:
			lump = randf_range(0.2, 1.0)

		low += (randf_range(-1.0, 1.0) - low) * lerpf(0.5, 0.08, minf(t / 0.15, 1.0))
		samples[i] += low * lump * minf(t / 0.003, 1.0) * exp(-t * decay) * volume


# KRESEK (SEMAK / API): LETUPAN KECIL ACAK

func add_crackle(samples: PackedFloat32Array, start: float, decay: float, volume: float) -> void:

	var pop: float = 0.0
	var previous: float = 0.0
	var first: int = int(SFX_RATE * start)

	for i in range(first, samples.size()):
		var t: float = float(i - first) / SFX_RATE

		if randf() < 0.012:
			pop = randf_range(0.4, 1.0)

		var noise: float = randf_range(-1.0, 1.0)
		samples[i] += (noise - previous) * 0.5 * pop * exp(-t * decay) * volume
		previous = noise
		pop *= 0.985


func fade_end(samples: PackedFloat32Array) -> void:

	var tail: int = int(SFX_RATE * 0.03)

	for i in range(tail):
		samples[samples.size() - 1 - i] *= float(i) / tail


# ---------- JARAK DEKAT ----------

func make_melee_hit() -> AudioStreamWAV:

	var samples: PackedFloat32Array = silence(0.38)
	add_whoosh(samples, 0.0, 0.1, 500.0, 1800.0, 900.0, 0.25)
	add_thud(samples, 0.07, 150.0, 45.0, 20.0, 0.9)
	add_splat(samples, 0.07, 14.0, 1.6)
	add_crackle(samples, 0.08, 16.0, 0.6)
	fade_end(samples)
	return to_stream(samples, 0.9)


func make_melee_miss() -> AudioStreamWAV:

	var samples: PackedFloat32Array = silence(0.34)
	add_whoosh(samples, 0.0, 0.32, 280.0, 1500.0, 350.0, 1.0)
	fade_end(samples)
	return to_stream(samples, 0.7)


# ---------- PANAH: TALI BUSUR, DESING, LALU TANCAP ----------

func make_arrow(is_hit: bool) -> AudioStreamWAV:

	var samples: PackedFloat32Array = silence(0.48)
	add_thud(samples, 0.0, 240.0, 180.0, 40.0, 0.5)
	add_whoosh(samples, 0.03, 0.27 if is_hit else 0.42, 3200.0, 2200.0, 900.0, 0.8)

	if is_hit:
		add_thud(samples, 0.28, 190.0, 70.0, 30.0, 1.0)
		add_splat(samples, 0.28, 30.0, 1.1)

	fade_end(samples)
	return to_stream(samples, 0.8)


# ---------- FIREBALL: API MENDERU, LALU LEDAKAN ----------

func make_fire(is_hit: bool) -> AudioStreamWAV:

	var samples: PackedFloat32Array = silence(0.85)
	add_whoosh(samples, 0.0, 0.48 if is_hit else 0.8, 150.0, 900.0, 300.0, 1.0)
	add_crackle(samples, 0.05, 4.0, 0.5)

	if is_hit:
		add_thud(samples, 0.38, 110.0, 35.0, 8.0, 1.3)
		add_splat(samples, 0.38, 7.0, 1.6)
		add_crackle(samples, 0.42, 6.0, 1.0)

	fade_end(samples)
	return to_stream(samples, 0.9)


# ---------- RAY: MENGUMPULKAN TENAGA, ZAP, DESIS KENA ----------

func make_ray(is_hit: bool) -> AudioStreamWAV:

	var samples: PackedFloat32Array = silence(0.62)
	var phase: float = 0.0

	for i in range(int(SFX_RATE * 0.45)):
		var t: float = float(i) / SFX_RATE
		var hz: float = lerpf(300.0, 1100.0, t / 0.15) if t < 0.15 else lerpf(1500.0, 500.0, (t - 0.15) / 0.3)
		hz *= 1.0 + 0.08 * sin(TAU * 38.0 * t)
		phase += TAU * hz / SFX_RATE
		var envelope: float = t / 0.15 * 0.5 if t < 0.15 else 1.0 - (t - 0.15) / 0.3
		samples[i] += (sin(phase) + 0.5 * sin(phase * 2.01)) * envelope * 0.5

	add_whoosh(samples, 0.14, 0.3, 1200.0, 3000.0, 1500.0, 0.35)

	if is_hit:
		add_thud(samples, 0.36, 200.0, 60.0, 16.0, 0.8)
		add_crackle(samples, 0.36, 9.0, 1.4)

	fade_end(samples)
	return to_stream(samples, 0.7)


# ---------- PENYEMBUHAN: EMPAT NADA LEMBUT YANG NAIK DAN BERKILAU ----------

func make_heal() -> AudioStreamWAV:

	var samples: PackedFloat32Array = silence(0.75)
	var notes: Array[float] = [523.25, 659.25, 783.99, 1046.5]

	for n in range(notes.size()):
		var first: int = int(SFX_RATE * 0.09 * n)

		for i in range(first, samples.size()):
			var t: float = float(i - first) / SFX_RATE
			var wave: float = sin(TAU * notes[n] * t) + 0.25 * sin(TAU * notes[n] * 2.0 * t)
			samples[i] += wave * minf(t / 0.015, 1.0) * exp(-t * 6.0) * 0.4

	add_whoosh(samples, 0.05, 0.6, 1800.0, 4200.0, 3000.0, 0.12)
	fade_end(samples)
	return to_stream(samples, 0.6)


# ---------- DADU: KETUKAN YANG MAKIN JARANG, LALU MENDARAT ----------

func make_dice_roll() -> AudioStreamWAV:

	var samples: PackedFloat32Array = silence(1.15)
	var at: float = 0.0
	var gap: float = 0.055

	while at < 1.05:
		add_knock(samples, at, randf_range(650.0, 1100.0), randf_range(0.45, 0.9))
		at += gap
		gap *= 1.16

	fade_end(samples)
	return to_stream(samples, 0.55)


func make_dice_land() -> AudioStreamWAV:

	var samples: PackedFloat32Array = silence(0.2)
	add_knock(samples, 0.0, 520.0, 1.0)
	add_knock(samples, 0.07, 700.0, 0.35)
	fade_end(samples)
	return to_stream(samples, 0.7)


# KETUKAN BENDA KERAS DI MEJA: NADA PENDEK + SEDIKIT DESIS

func add_knock(samples: PackedFloat32Array, start: float, hz: float, volume: float) -> void:

	var first: int = int(SFX_RATE * start)

	for i in range(int(SFX_RATE * 0.05)):
		if first + i >= samples.size():
			return

		var t: float = float(i) / SFX_RATE
		var wave: float = sin(TAU * hz * t) + 0.6 * randf_range(-1.0, 1.0) * exp(-t * 300.0)
		samples[first + i] += wave * minf(t / 0.001, 1.0) * exp(-t * 110.0) * volume


# ---------- TOMBOL: KLIK KAYU PENDEK ----------

func make_button_click() -> AudioStreamWAV:

	var samples: PackedFloat32Array = silence(0.07)
	add_thud(samples, 0.0, 620.0, 420.0, 90.0, 1.0)
	fade_end(samples)
	return to_stream(samples, 0.35)


# ---------- LANGKAH DAN MUSIK (DIPINDAH APA ADANYA) ----------

# LANGKAH SEPATU LEMBUT: TUMIT LALU UJUNG KAKI

func make_step(heavy: bool) -> AudioStreamWAV:

	var samples: PackedFloat32Array = PackedFloat32Array()
	samples.resize(int(SFX_RATE * 0.13))
	var first: float = 0.0
	var second: float = 0.0
	var smoothing: float = 0.09 if heavy else 0.15

	for i in range(samples.size()):
		var t: float = float(i) / SFX_RATE

		# DUA KALI DISARING = BUNYI TUMPUL, TANPA DESIS

		first += (randf_range(-1.0, 1.0) - first) * smoothing
		second += (first - second) * smoothing

		var envelope: float = minf(t / 0.008, 1.0) * exp(-t * 60.0)

		if t >= 0.045:
			var u: float = t - 0.045
			envelope += 0.55 * minf(u / 0.008, 1.0) * exp(-u * 70.0)

		samples[i] = second * envelope

	return to_stream(samples, 0.4 if heavy else 0.32)


# MELODI PENDEK: TIAP NADA = Vector2(frekuensi, lama detik)

# GAYA 8-BIT: GELOMBANG KOTAK. Vector2(frekuensi, durasi); frekuensi 0 = jeda

func add_voice(samples: PackedFloat32Array, notes: Array[Vector2], duty: float, volume: float) -> void:

	var index: int = 0

	for note in notes:
		var count: int = int(SFX_RATE * note.y)

		for i in range(count):
			if index >= samples.size():
				return

			if note.x > 0.0:
				var t: float = float(i) / SFX_RATE
				var wave: float = 1.0 if fposmod(note.x * t, 1.0) < duty else -1.0
				var envelope: float = minf(t / 0.005, 1.0) * minf((note.y - t) / 0.03, 1.0)
				envelope *= 1.0 - 0.4 * float(i) / count
				samples[index] += wave * envelope * volume

			index += 1


func make_chiptune(lead: Array[Vector2], bass: Array[Vector2]) -> AudioStreamWAV:

	var length: float = 0.0

	for note in lead:
		length += note.y

	var samples: PackedFloat32Array = PackedFloat32Array()
	samples.resize(int(SFX_RATE * length))
	add_voice(samples, lead, 0.25, 1.0)
	add_voice(samples, bass, 0.5, 0.6)
	return to_stream(samples, 0.35)


func make_victory() -> AudioStreamWAV:

	# FANFARE ORISINAL: ARPEGGIO NAIK C - F - G - C

	return make_chiptune([
		Vector2(392.0, 0.09), Vector2(523.25, 0.09), Vector2(659.25, 0.09), Vector2(783.99, 0.27),
		Vector2(698.46, 0.09), Vector2(880.0, 0.09), Vector2(1046.5, 0.27),
		Vector2(987.77, 0.18), Vector2(1174.66, 0.18), Vector2(1046.5, 0.9)],
		[
		Vector2(130.81, 0.54), Vector2(174.61, 0.45),
		Vector2(196.0, 0.36), Vector2(130.81, 0.9)])


func make_defeat() -> AudioStreamWAV:

	# LAGU KALAH ORISINAL: LAMBAT, TURUN, A MINOR

	return make_chiptune([
		Vector2(659.25, 0.4), Vector2(523.25, 0.4), Vector2(587.33, 0.4), Vector2(493.88, 0.4),
		Vector2(523.25, 0.3), Vector2(415.3, 0.3), Vector2(440.0, 1.2)],
		[
		Vector2(220.0, 0.8), Vector2(196.0, 0.8),
		Vector2(174.61, 0.3), Vector2(164.81, 0.3), Vector2(110.0, 1.2)])
