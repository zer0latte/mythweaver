extends RefCounted
# DADU (T-025a). Acuan: spesifikasi T-027 bagian 1 dan 4.

var rng: RandomNumberGenerator = RandomNumberGenerator.new()


func _init() -> void:

	rng.randomize()


# UNTUK TES: SEED SAMA = HASIL SAMA

func set_seed(value: int) -> void:

	rng.seed = value


# {"rolls": Array[int], "total": int}. TOTAL MINIMAL 0

func roll(count: int, sides: int, bonus: int = 0) -> Dictionary:

	var rolls: Array[int] = []
	var total: int = bonus

	for i in range(count):
		var value: int = rng.randi_range(1, sides)
		rolls.append(value)
		total += value

	return {"rolls": rolls, "total": maxi(total, 0)}


# "1d6+2" -> {"count": 1, "sides": 6, "bonus": 2}. TIDAK SAH -> {}

static func parse(notation: String) -> Dictionary:

	var regex: RegEx = RegEx.create_from_string("^(\\d+)d(\\d+)([+-]\\d+)?$")
	var found: RegExMatch = regex.search(notation.strip_edges())

	if found == null:
		return {}

	return {
		"count": found.get_string(1).to_int(),
		"sides": found.get_string(2).to_int(),
		"bonus": found.get_string(3).to_int()}


# CRITICAL: DADU DILEMPAR DUA KALI, MODIFIER SEKALI

func damage(notation: String, critical: bool = false) -> Dictionary:

	var dice: Dictionary = parse(notation)

	if dice.is_empty():
		push_warning("Notasi dadu tidak sah: " + notation)
		return {"rolls": [], "total": 0}

	var count: int = dice["count"] * (2 if critical else 1)
	return roll(count, dice["sides"], dice["bonus"])


# SERANGAN: d20 + bonus vs AC. NATURAL 20 SELALU KENA (CRITICAL), NATURAL 1 SELALU MELESET.
# mode: "normal" | "advantage" | "disadvantage"

func attack_test(bonus: int, target: int, mode: String = "normal") -> Dictionary:

	var rolls: Array[int] = [rng.randi_range(1, 20)]

	if mode != "normal":
		rolls.append(rng.randi_range(1, 20))

	return resolve_attack(rolls, bonus, target, mode)


# DIPISAH AGAR ATURAN BISA DITES DENGAN ANGKA PASTI

static func resolve_attack(rolls: Array[int], bonus: int, target: int, mode: String = "normal") -> Dictionary:

	var chosen: int = rolls[0]

	if mode == "advantage":
		chosen = maxi(rolls[0], rolls[1])
	elif mode == "disadvantage":
		chosen = mini(rolls[0], rolls[1])

	var total: int = chosen + bonus

	return {
		"rolls": rolls,
		"chosen": chosen,
		"bonus": bonus,
		"total": total,
		"target": target,
		"success": chosen == 20 or (chosen != 1 and total >= target),
		"critical": chosen == 20}


# "d20 (14) + 5 = 19 vs AC 13 - HIT"

static func describe(result: Dictionary) -> String:

	var shown: String = str(result["chosen"])

	if result["rolls"].size() > 1:
		shown = "%d,%d > %d" % [result["rolls"][0], result["rolls"][1], result["chosen"]]

	var verdict: String = "MISS"

	if result["critical"]:
		verdict = "CRITICAL"
	elif result["success"]:
		verdict = "HIT"

	return "d20 (%s) %+d = %d vs AC %d - %s" % [
		shown, result["bonus"], result["total"], result["target"], verdict]
