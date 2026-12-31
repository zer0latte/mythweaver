# LAPORAN T-136 - DEV-3 (fitur level 3, spell level 2, summary catalog)

- Tanggal: 31 Des 2026
- Basis: commit 09f1fc0 (handoff v86). Godot 4.8 stable Linux, headless.
- File diubah: scripts/data/ability_database.gd, scripts/data/spell_catalog.gd (game_manager.gd tidak disentuh)
- Hasil tes: run_tests 81 tes / 1821 pemeriksaan, Gagal 0; run_stat_tests 12 / 5704, Gagal 0. Cek tambahan (di luar repo): 148 dan 118, Gagal 0.
- Commit: belum (director). Pesan: "[DEV-3][T-136] fitur class level 3, spell level 2, summary catalog"

## Dikerjakan
- ability_database.gd: fitur level 3 SRD 5.1 termasuk subclass (berserker, lore, land, champion, open_hand, devotion, hunter, thief).
- spell_catalog.gd: 54 spell level 2 (total 111 entri) dan summary untuk semuanya. Belum disambungkan ke combat.
- Susulan T-132: Life Domain "bonus_proficiency" (heavy armor, level 1) terlewat, sekarang ditambahkan. Ditambah "domain_spells".

## Angka yang berubah (untuk DEV-1)
- Rage uses_per_long_rest [2,2,3], damage_bonus [2,2,2]
- Sneak Attack damage_dice ["1d6","1d6","2d6"]
- Ki dan Font of Magic: kunci baru points_by_level [0,2,3]; "points" lama (nilai level 2) tetap ada.
- spells_by_level: kunci berupa teks ("1", "3"), isinya id spell.

## Sumber dan verifikasi
- PDF SRD 5.1 CC yang sama dengan T-126 (lihat hash di LAPORAN T-126). summary adalah parafrase.
- Dicek otomatis untuk spell: level, class, casting time, range, komponen, durasi, concentration, angka dadu (d4 ditulis "d4" di PDF).
- Upcast level 2 dan fitur level 3 dicocokkan manual dengan teks PDF. Kunci efek lain diisi manual.
- range_tiles, size_tiles, *_tiles = adaptasi 5 ft = 1 tile.

## Belum tercakup
- Upcast yang tidak per 1 slot tidak punya kunci: Flame Blade, Spiritual Weapon (per 2 slot), Magic Weapon (slot 4 dan 6), Animal Messenger (durasi).
- Daftar Circle Spells per jenis tanah belum dimasukkan (hanya fiturnya).
- class_database.gd belum punya level_3_features (di luar file tiket).
- Belum ada efek level 3 di game.
- Level 4-5 dan spell level 3 belum dikerjakan.
