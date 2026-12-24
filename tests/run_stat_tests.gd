extends SceneTree

# TES STAT BUILDER DAN DATA CLASS/RACE (T-031). Cara menjalankan: tests/README.md
# Angka harapan DIKETIK ULANG dari spesifikasi T-021/T-027 dan SRD 5.1.
# Jangan diganti dengan membaca database: itu membuat tes tidak bisa menangkap salah data.

const SB: GDScript = preload("res://scripts/systems/stat_builder.gd")
const ClassData: GDScript = preload("res://scripts/data/class_database.gd")
const RaceData: GDScript = preload("res://scripts/data/race_database.gd")

const AB: Array = ["str", "dex", "con", "int", "wis", "cha"]

# hit die, standard array (urut AB), saving throw, jumlah skill, jumlah opsi,
# dadu senjata, jangkauan, ability serang, rumus AC, ability spell
const CLASSES: Dictionary = {
	"Barbarian": [12, [15, 13, 14, 8, 12, 10], ["str", "con"], 2, 6, 12, 1, ["str"], "barbar", ""],
	"Bard": [8, [8, 14, 13, 10, 12, 15], ["dex", "cha"], 3, 18, 8, 1, ["str", "dex"], "leather", "cha"],
	"Cleric": [8, [14, 8, 13, 10, 15, 12], ["wis", "cha"], 2, 5, 6, 1, ["str"], "scale+shield", "wis"],
	"Druid": [8, [8, 13, 14, 12, 15, 10], ["int", "wis"], 2, 8, 6, 1, ["str", "dex"], "leather+shield", "wis"],
	"Fighter": [10, [15, 13, 14, 8, 12, 10], ["str", "con"], 2, 8, 8, 1, ["str"], "chain+shield", ""],
	"Monk": [8, [10, 15, 13, 8, 14, 12], ["str", "dex"], 2, 6, 6, 1, ["str", "dex"], "monk", ""],
	"Paladin": [10, [15, 8, 13, 10, 12, 14], ["wis", "cha"], 2, 6, 8, 1, ["str"], "chain+shield", ""],
	"Ranger": [10, [10, 15, 13, 8, 14, 12], ["str", "dex"], 3, 8, 8, 4, ["dex"], "scale", ""],
	"Rogue": [8, [8, 15, 14, 13, 12, 10], ["dex", "int"], 4, 11, 8, 1, ["str", "dex"], "leather", ""],
	"Sorcerer": [6, [8, 13, 14, 10, 12, 15], ["con", "cha"], 2, 6, 10, 4, ["cha"], "none", "cha"],
	"Warlock": [8, [8, 13, 14, 12, 10, 15], ["wis", "cha"], 2, 7, 10, 4, ["cha"], "leather", "cha"],
	"Wizard": [6, [8, 13, 14, 15, 12, 10], ["int", "wis"], 2, 6, 10, 4, ["int"], "none", "int"],
}
const CANTRIP_CLASSES: Array = ["Sorcerer", "Warlock", "Wizard"] # damage tanpa modifier

# bonus ability, movement (tile)
const RACES: Dictionary = {
	"Human": [{"str": 1, "dex": 1, "con": 1, "int": 1, "wis": 1, "cha": 1}, 6],
	"Elf": [{"dex": 2, "int": 1}, 6],
	"Dwarf": [{"con": 2, "wis": 1}, 5],
	"Halfling": [{"dex": 2, "cha": 1}, 5],
	"Dragonborn": [{"str": 2, "cha": 1}, 6],
	"Gnome": [{"int": 2, "con": 1}, 5],
	"Half-Elf": [{"cha": 2}, 6],
	"Half-Orc": [{"str": 2, "con": 1}, 6],
	"Tiefling": [{"cha": 2, "int": 1}, 6],
}

var checks: int = 0
var failures: Array[String] = []
var current_test: String = ""
var reached_end: bool = false


func _initialize() -> void:
	var names: Array = []
	for method in get_script().get_script_method_list():
		if str(method["name"]).begins_with("test_"):
			names.append(method["name"])

	for test_name in names:
		current_test = test_name
		reached_end = false
		var before: int = failures.size()
		call(test_name)
		if not reached_end:
			failures.append("%s: berhenti di tengah (lihat SCRIPT ERROR)" % test_name)
		print("[%s] %s" % ["LOLOS" if failures.size() == before else "GAGAL", test_name])

	print("\n==== HASIL ====")
	print("Tes: %d | Pemeriksaan: %d | Gagal: %d" % [names.size(), checks, failures.size()])
	for failure in failures.slice(0, 30):
		print("  GAGAL -> ", failure)
	quit(0 if failures.is_empty() else 1)


func check(condition: bool, label: String) -> void:
	checks += 1
	if not condition:
		failures.append("%s: %s" % [current_test, label])

func eq(got: Variant, want: Variant, label: String) -> void:
	check(got == want, "%s (dapat %s, harusnya %s)" % [label, got, want])

func scores(values: Array) -> Dictionary:
	var result: Dictionary = {}
	for i in 6:
		result[AB[i]] = values[i]
	return result

# floor((skor - 10) / 2), dihitung terpisah dari StatBuilder
func mod_of(score: int) -> int:
	return (score - (score % 2)) / 2 - 5

func expected_ac(formula: String, m: Dictionary) -> int:
	match formula:
		"barbar": return 10 + m["dex"] + m["con"]
		"monk": return 10 + m["dex"] + m["wis"]
		"none": return 10 + m["dex"]
		"leather": return 11 + m["dex"]
		"leather+shield": return 13 + m["dex"]
		"scale": return 14 + mini(m["dex"], 2)
		"scale+shield": return 16 + mini(m["dex"], 2)
		"chain+shield": return 18
	return -999


func test_01_daftar_lengkap() -> void:
	eq(ClassData.CLASS_DATABASE.size(), 12, "jumlah class")
	eq(RaceData.RACE_DATABASE.size(), 9, "jumlah race")
	for id in CLASSES:
		check(ClassData.CLASS_DATABASE.has(id), "class %s ada" % id)
	for id in RACES:
		check(RaceData.RACE_DATABASE.has(id), "race %s ada" % id)
	reached_end = true


func test_02_data_class() -> void:
	for id in CLASSES:
		var want: Array = CLASSES[id]
		var got: Dictionary = ClassData.CLASS_DATABASE[id]
		eq(got["hit_die"], want[0], id + " hit die")
		eq(got["standard_array"], scores(want[1]), id + " standard array")
		eq(got["saving_throws"], want[2], id + " saving throw")
		eq(got["skill_choices"]["count"], want[3], id + " jumlah skill")
		var options: Array = got["skill_choices"]["options"]
		eq(options.size(), want[4], id + " jumlah opsi skill")
		var unique: Dictionary = {}
		for skill in options:
			unique[skill] = true
		eq(unique.size(), options.size(), id + " opsi skill tidak dobel")
		for item_id in got["starting_equipment"].values():
			check(item_id == "" or ClassData.ITEM_DATABASE.has(item_id), "%s item %s ada" % [id, item_id])
		var used: Array = want[1].duplicate()
		used.sort()
		eq(used, [8, 10, 12, 13, 14, 15], id + " memakai standard array")
	reached_end = true


# Tabel T-021 bagian 5
func test_03_cantrip_spell_slot() -> void:
	var full: Array = [[2], [3], [4, 2], [4, 3]]
	var half: Array = [[], [2], [3], [3]]
	var cantrips: Dictionary = {"Bard": [2, 2, 2, 3], "Cleric": [3, 3, 3, 4], "Druid": [2, 2, 2, 3],
		"Sorcerer": [4, 4, 4, 5], "Warlock": [2, 2, 2, 3], "Wizard": [3, 3, 3, 4]}
	var known: Dictionary = {"Bard": [4, 5, 6, 7], "Sorcerer": [2, 3, 4, 5],
		"Warlock": [2, 3, 4, 5], "Ranger": [0, 2, 3, 3]}
	for level in 4:
		for id in ["Bard", "Cleric", "Druid", "Sorcerer", "Wizard", "Paladin", "Ranger"]:
			var want: Array = half[level] if id in ["Paladin", "Ranger"] else full[level]
			eq(ClassData.CLASS_DATABASE[id]["spell_slots"][level], want, "%s slot lv%d" % [id, level + 1])
		for id in cantrips:
			eq(ClassData.CLASS_DATABASE[id]["cantrips_known"][level], cantrips[id][level], "%s cantrip lv%d" % [id, level + 1])
		for id in known:
			eq(ClassData.CLASS_DATABASE[id]["spells_known"][level], known[id][level], "%s spell lv%d" % [id, level + 1])
		var pact: Dictionary = ClassData.CLASS_DATABASE["Warlock"]["pact_slots"]
		eq([pact["count"][level], pact["level"][level]], [[1, 1], [2, 1], [2, 2], [2, 2]][level], "Warlock pact lv%d" % (level + 1))
	reached_end = true


func test_04_modifier_dan_proficiency() -> void:
	var table: Dictionary = {1: -5, 3: -4, 7: -2, 8: -1, 9: -1, 10: 0, 11: 0, 12: 1, 13: 1,
		14: 2, 15: 2, 16: 3, 17: 3, 18: 4, 19: 4, 20: 5}
	for score in table:
		eq(SB.modifier(score), table[score], "modifier %d" % score)
	for level in [1, 2, 3, 4]:
		eq(SB.proficiency_bonus(level), 2, "proficiency lv%d" % level)
	reached_end = true


func test_05_semua_class_x_race() -> void:
	for class_id in CLASSES:
		var c: Array = CLASSES[class_id]
		for race_id in RACES:
			for level in [1, 2, 3, 4]:
				var tag: String = "%s/%s lv%d" % [class_id, race_id, level]
				var got: Dictionary = SB.build(class_id, race_id, level)
				check(not got.is_empty(), tag + " terhitung")
				if got.is_empty():
					continue
				var a: Dictionary = {}
				var m: Dictionary = {}
				for i in 6:
					a[AB[i]] = c[1][i] + RACES[race_id][0].get(AB[i], 0)
					m[AB[i]] = mod_of(a[AB[i]])
				eq(got["abilities"], a, tag + " ability")
				eq(got["modifiers"], m, tag + " modifier")
				var dwarf: int = 1 if race_id == "Dwarf" else 0
				eq(got["max_hp"], c[0] + m["con"] + (level - 1) * (c[0] / 2 + 1 + m["con"]) + level * dwarf, tag + " HP")
				eq(got["ac"], expected_ac(c[8], m), tag + " AC")
				var best: int = -99
				for ability in c[7]:
					best = maxi(best, m[ability])
				eq(got["attack_bonus"], best + 2, tag + " attack bonus")
				eq(got["damage_die"], c[5], tag + " dadu")
				eq(got["damage_bonus"], 0 if class_id in CANTRIP_CLASSES else best, tag + " damage bonus")
				eq(got["attack_range"], c[6], tag + " jangkauan")
				var monk: int = 2 if class_id == "Monk" and level >= 2 else 0
				eq(got["movement"], RACES[race_id][1] + monk, tag + " movement")
				eq(got["pending_ability_choices"], 2 if race_id == "Half-Elf" else 0, tag + " pilihan tertunda")
				if c[9] != "":
					eq(got.get("spell_attack_bonus"), m[c[9]] + 2, tag + " spell attack")
					eq(got.get("spell_save_dc"), 10 + m[c[9]], tag + " spell DC")
				else:
					check(not got.has("spell_attack_bonus"), tag + " tanpa spell")
	reached_end = true


# Contoh dihitung tangan, sebagai pengaman kedua
func test_06_contoh_tetap() -> void:
	var fighter: Dictionary = SB.build("Fighter", "Human")
	eq([fighter["max_hp"], fighter["ac"], fighter["attack_bonus"], fighter["damage_bonus"]], [12, 18, 5, 3], "Fighter Human")
	var wizard: Dictionary = SB.build("Wizard", "Elf")
	eq([wizard["max_hp"], wizard["ac"], wizard["attack_bonus"], wizard["spell_save_dc"]], [8, 12, 5, 13], "Wizard Elf")
	eq(SB.build("Warrior", "Human"), SB.build("Fighter", "Human"), "Warrior = Fighter")
	reached_end = true


func test_07_half_elf() -> void:
	var others: Array = ["str", "dex", "con", "int", "wis"]
	var base: Dictionary = scores([10, 10, 10, 10, 10, 10])
	for i in 5:
		for j in range(i + 1, 5):
			var want: Dictionary = base.duplicate()
			want["cha"] = 12
			want[others[i]] = 11
			want[others[j]] = 11
			eq(SB.apply_race(base, "Half-Elf", [others[i], others[j]]), want, "pilihan %s+%s" % [others[i], others[j]])
	for bad in [["str"], ["str", "str"], ["str", "cha"], ["str", "dex", "con"], ["str", "luck"]]:
		eq(SB.apply_race(base, "Half-Elf", bad), {}, "ditolak %s" % [bad])
	eq(SB.apply_race(base, "Human", ["str", "dex"]), {}, "race lain tidak boleh memilih")
	eq(SB.apply_race(scores([19, 10, 10, 10, 10, 19]), "Half-Elf", ["str", "dex"])["cha"], 20, "maks 20")
	reached_end = true


func test_08_input_tidak_sah() -> void:
	eq(SB.build("Ninja", "Human"), {}, "class salah")
	eq(SB.build("Fighter", "Orc"), {}, "race salah")
	eq(SB.build("Fighter", "Human", 0), {}, "level 0")
	eq(SB.build("Fighter", "Human", 5), {}, "level 5 belum didukung")
	eq(SB.build("Fighter", "Human", 1, {"str": 15}), {}, "skor tidak lengkap")
	reached_end = true


func test_09_point_buy() -> void:
	var sb: RefCounted = SB.new()
	var cost: Dictionary = {8: 0, 9: 1, 10: 2, 11: 3, 12: 4, 13: 5, 14: 7, 15: 9}
	for value in cost:
		eq(SB.point_buy_remaining(scores([value, 8, 8, 8, 8, 8])), 27 - cost[value], "biaya %d" % value)
	eq(SB.point_buy_remaining(SB.point_buy_start()), 27, "awal 27 poin")
	# Semua 8^6 = 262144 kombinasi 8-15: sah hanya bila biaya <= 27
	var wrong: int = 0
	var legal: int = 0
	for n in 262144:
		var values: Array = []
		var total: int = 0
		var rest: int = n
		for i in 6:
			values.append(8 + rest % 8)
			total += cost[8 + rest % 8]
			rest /= 8
		var accepted: bool = sb.check_scores("point_buy", scores(values)) == ""
		if accepted != (total <= 27):
			wrong += 1
		if accepted:
			legal += 1
	eq(wrong, 0, "kombinasi yang salah diputuskan")
	check(legal > 0 and legal < 262144, "ada yang sah dan ada yang ditolak")
	check(sb.check_scores("point_buy", scores([7, 8, 8, 8, 8, 8])) != "", "7 ditolak")
	check(sb.check_scores("point_buy", scores([16, 8, 8, 8, 8, 8])) != "", "16 ditolak")
	reached_end = true


func test_10_standard_array() -> void:
	var sb: RefCounted = SB.new()
	eq(sb.check_scores("standard", scores([8, 10, 12, 13, 14, 15])), "", "boleh ditukar")
	check(sb.check_scores("standard", scores([15, 15, 13, 12, 10, 8])) != "", "angka dobel ditolak")
	check(sb.check_scores("cheat", scores([15, 14, 13, 12, 10, 8])) != "", "metode salah ditolak")
	var copy: Dictionary = SB.standard_scores("Fighter")
	copy["str"] = 99
	eq(SB.standard_scores("Fighter")["str"], 15, "database tidak ikut berubah")
	reached_end = true


func test_11_random_dan_lempar_ulang() -> void:
	var sb: RefCounted = SB.new()
	sb.set_seed(7)
	check(sb.check_scores("random", scores([10, 10, 10, 10, 10, 10])) != "", "belum dilempar")
	eq(sb.rerolls_left, 3, "jatah awal")
	var last: Array = []
	for i in 4:
		var rolled: Array = sb.roll_scores()
		eq(rolled.size(), 6, "6 angka")
		eq(sb.rerolls_left, 3 - i, "sisa setelah lemparan %d" % (i + 1))
		check(rolled != last, "lemparan %d baru (seed 7)" % (i + 1))
		last = rolled
	for i in 5:
		eq(sb.roll_scores(), last, "jatah habis: hasil tetap")
	eq(sb.rerolls_left, 0, "tidak jadi negatif")
	eq(sb.check_scores("random", scores(last)), "", "hasil terakhir sah")
	var changed: Array = last.duplicate()
	changed[0] = 19
	check(sb.check_scores("random", scores(changed)) != "", "angka karangan ditolak")
	# Mengubah larik hasil tidak boleh mengubah data di dalam
	var leaked: Array = sb.roll_scores()
	leaked[0] = 99
	eq(sb.roll_scores(), last, "hasil tidak bisa diubah dari luar")
	eq(SB.new().rerolls_left, 3, "karakter baru = jatah penuh")
	reached_end = true


func test_12_dadu_4d6() -> void:
	var sb: RefCounted = SB.new()
	sb.set_seed(99)
	var lowest: int = 99
	var highest: int = 0
	var total: int = 0
	for i in 100000:
		var value: int = sb.roll_4d6_drop_lowest()
		lowest = mini(lowest, value)
		highest = maxi(highest, value)
		total += value
	eq([lowest, highest], [3, 18], "rentang")
	var average: float = total / 100000.0
	check(absf(average - 12.24) < 0.1, "rata-rata sekitar 12.24 (dapat %.3f)" % average)
	var a: RefCounted = SB.new()
	var b: RefCounted = SB.new()
	a.set_seed(5)
	b.set_seed(5)
	eq(a.roll_scores(), b.roll_scores(), "seed sama = hasil sama")
	reached_end = true
