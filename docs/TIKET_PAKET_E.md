# TIKET PAKET E (25 Des 2026, 18:24)

Urutan: T-087 -> T-072. T-073 boleh paralel setelah field di T-087 di-push. T-084 sesudah T-073.

## Kesepakatan antarlayar (dibuat DEV-3, dipakai DEV-1 dan DEV-2)
- GameManager.adventure_scene_id: String = ""   (ID di AdventureData.SCENES, mis. "S2", "E1")
- GameManager.player_first: bool = false        (hasil skill check S4, dipakai E2, lalu direset)
- GameManager.long_rest() dan GameManager.level_up_to(level: int)
- Layar narasi selesai: id = next; combat -> scenes/main/main.tscn, selain itu tetap layar narasi.
- Combat menang: id = next, pindah ke scenes/ui/prologue.tscn. next "" = kembali ke main menu.

## T-087 | PM -> DEV-3 | fondasi alur + level 2
File: scripts/systems/game_manager.gd
Bergantung: -
Selesai bila:
[ ] Empat item kesepakatan di atas ada; reset saat adventure baru.
[ ] Level 2 (SRD 5.1): HP + nilai tetap (d6 4, d8 5, d10 6, d12 7) + mod CON, plus bonus ras bila ada.
[ ] Slot level 1: Bard/Cleric/Druid/Sorcerer/Wizard 3; Paladin/Ranger 2; Warlock 2. Fitur class lain ditunda.
[ ] long_rest() memulihkan HP penuh dan slot.
[ ] tests/run_tests.gd dan run_stat_tests.gd: Gagal 0.

## T-072 | PM -> DEV-1 | encounter E1-E3
File: scripts/main/main.gd (main.tscn bila perlu)
Bergantung: T-087
Selesai bila:
[ ] Musuh diambil dari AdventureData.SCENES[id]["enemies"]; posisi awal per encounter.
[ ] E3: baris BOSS_00, BOSS_01 tampil sebelum combat; kalah menampilkan DEFEAT_LINE + Retry/menu.
[ ] E2 memakai player_first.
[ ] Menang pindah ke scene berikutnya sesuai kesepakatan.
[ ] Tanpa adventure (id ""), combat lama tetap jalan; tes Gagal 0.

## T-073 | PM -> DEV-2 | layar narasi + skill check
File: scripts/main/prologue.gd, scenes/ui/prologue.tscn
Bergantung: field T-087
Selesai bila:
[ ] Menampilkan lines per scene (tr()), speaker, tombol Continue.
[ ] S2 pakai illustration_ashford_01_prologue, S3 illustration_ashford_02_gate + potret Maren.
[ ] S4: tombol skill check Perception DC 12, tampilkan hasil dadu, lalu success/failure.
[ ] S5 memanggil long_rest() dan level_up_to(2). S6 lalu kembali ke main menu.
[ ] Ilustrasi 3/4 belum ada: tampil tanpa gambar, tidak error.
