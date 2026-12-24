extends SceneTree

# T-044: bug yang BELUM diperbaiki. Sekarang HARUS gagal; sesudah diperbaiki pindahkan ke run_tests.gd.

var fails := 0

func _initialize() -> void:
	run.call_deferred()

func check(ok: bool, what: String) -> void:
	print(("LOLOS " if ok else "GAGAL ") + what)
	if not ok:
		fails += 1

func run() -> void:
	var gm = root.get_node("GameManager")

	# BUG 1: initiative tidak memakai DEX pilihan pemain
	gm.reset_game()
	gm.select_class("Fighter")
	gm.select_race("Human")
	gm.player_data["abilities"]["dex"] = 18
	check(gm.get_player_data().get("dex_mod", null) == 4, "player_data menyediakan dex_mod dari skor karakter")

	# BUG 2: Expertise dari skill race lama tertinggal setelah ganti race
	var screen = load("res://scenes/ui/character_select.tscn").instantiate()
	root.add_child(screen)
	screen.d = screen.new_draft()
	screen.choose("Elf")
	screen.d.step = 1
	screen.choose("Rogue")
	screen.d.class_skills = ["Stealth", "Acrobatics", "Deception", "Insight"]
	screen.d.expertise = ["Perception", "Stealth"] # Perception dari Elf
	screen.d.step = 0
	screen.choose("Human")
	var owned: Array = screen.all_skills()
	check(screen.d.expertise.all(func(s): return s in owned), "expertise hanya berisi skill yang dimiliki")

	print("GAGAL: ", fails)
	quit(1 if fails > 0 else 0)
