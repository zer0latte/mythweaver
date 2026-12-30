# LAPORAN TK-005 revisi ilustrasi | DEV-2
File: scripts/data/adventure_database.gd (milik DEV-3, hanya field "art" S5T), scripts/main/prologue.gd (LINE_ART).

## Perubahan
- S5T (sesudah E3, QUAKE_01): 10_battle_on_keep_hall -> 10_after_battle.
- LIGHT_03 dan LIGHT_04 (lantern sudah menyala): 06_ending -> 06b_tower_lights.
- S6 (sesudah narasi pendant fade): tetap 06_ending; gambar revisinya otomatis terpakai.
- 09_pendant_fade revisi: otomatis terpakai di S5C.

## Cek
- Gambar semua adegan lain dibandingkan dengan narasinya (lembar kontak): tidak ada yang diubah.
- Tes sementara: gambar tiap baris cerita ada, hilang 0.
- run_tests: 65 tes, Gagal 0. run_stat_tests: 12 tes, Gagal 0.
- Belum dites di layar / HP.

## Tes director
- [ ] Menang lawan Goblin Boss: muncul gambar after battle.
- [ ] Sesudah lantern menyala ("Golden light pours down..."): muncul 06b.
- [ ] Sesudah narasi pendant: muncul 06 ending.
