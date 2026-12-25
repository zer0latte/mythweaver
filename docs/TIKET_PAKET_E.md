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

# TIKET LANJUTAN (25 Des 2026, 19:02)

## T-084 | PM -> DEV-2 | pasang 7 potret baru + latar
File: scripts/main/character_select.gd, scripts/main/main_menu.gd, scenes terkait
Potret (folder assets/art/characters/, awalan portrait_, akhiran _01.png) dan face_center usulan PM:
- barbarian_dwarf_male        Barbarian, Dwarf, Male          Vector2(0.52, 0.22)
- druid_dwarf_female          Druid, Dwarf, Female            Vector2(0.56, 0.25)
- monk_half_orc_male          Monk, Half-Orc, Male            Vector2(0.52, 0.22)
- paladin_dragonborn_male     Paladin, Dragonborn, Male       Vector2(0.50, 0.19)
- paladin_halfling_male       Paladin, Halfling, Male         Vector2(0.49, 0.19)
- sorcerer_halfling_female    Sorcerer, Halfling, Female      Vector2(0.56, 0.23)
- warlock_tiefling_female     Warlock, Tiefling, Female       Vector2(0.58, 0.25)
"id" mengikuti nama file tanpa "portrait_".
Selesai bila:
[ ] Layar Race: bila gender contoh (SAMPLE_GENDER) tidak punya potret, pakai gender lain (Half-Orc, Tiefling).
[ ] Hanya Gnome dan Half-Elf yang masih "?".
[ ] Token bulat terpusat di wajah untuk ke-7 potret.
[ ] Latar: background_menu_01 di main menu, background_charselect_01 di buat karakter (teks tetap terbaca).
[ ] Tes Gagal 0.

## T-071 | PM -> DEV-4 | review + tes T-087, T-072, T-073, dan OA/Dash/Disengage/spell
File: tests/
Selesai bila: tes alur S2 sampai S6 ada; temuan bug dilaporkan sebagai tiket, bukan diperbaiki sendiri; Gagal 0.

## T-088 | PM -> ALT-1 | potret Gnome + Half-Elf
Output: portrait_wizard_gnome_female_01.png, portrait_ranger_half_elf_male_01.png (512x768), di assets/art/characters/

## T-089 | PM -> ALT-1 | gambar retakan pengganti Pngtree
Output: ui_crack_corner_01.png (nama sama, menimpa file lama, kode tidak berubah), di assets/art/ui/cracks/

# PAKET F (25 Des 2026, 19:28)

## T-090 | PM -> DEV-2 | daftarkan 2 potret
File: scripts/main/character_select.gd
- portrait_ranger_half_elf_male_01    Ranger, Half-Elf, Male    face_center Vector2(0.57, 0.22)
- portrait_wizard_gnome_female_01     Wizard, Gnome, Female     face_center Vector2(0.55, 0.28)
Selesai bila: [ ] tidak ada "?" di layar Race [ ] token di wajah [ ] tes Gagal 0

## T-052 | PM -> DEV-2 | main menu + Choose Adventure
File: scripts/main/main_menu.gd, character_select.gd, scenes/ui/ (spesifikasi: T-048 dan ALUR_ADVENTURE_TUTORIAL)
Bergantung: T-090 di-push
Selesai bila: [ ] New Game -> Choose Adventure -> buat karakter -> prolog [ ] kartu dari AdventureData.ADVENTURES
[ ] kartu available=false tidak bisa dipilih [ ] Back berfungsi [ ] tes Gagal 0

## T-075 | PM -> DEV-1 | spell di combat
File: scripts/main/main.gd (data spell: spell_database.gd, hanya dibaca)
Selesai bila: [ ] class spellcaster bisa memakai spell dari daftar yang disetujui [ ] slot berkurang dan habis
[ ] non-spellcaster tidak berubah [ ] bila perlu ubah combat_hud.gd, tulis usulan tiket DEV-2, jangan ubah sendiri
[ ] tes Gagal 0
