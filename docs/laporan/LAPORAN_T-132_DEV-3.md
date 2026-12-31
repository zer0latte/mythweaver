# LAPORAN T-132 - DEV-3 (fitur class level 1-2 + deskripsi spell)

- Tanggal: 31 Des 2026
- Basis: commit 703b5ec (handoff v85). Godot 4.8 stable Linux, headless.
- File diubah: scripts/data/ability_database.gd, scripts/data/spell_database.gd
- Hasil tes: run_tests 81 tes / 1821 pemeriksaan, Gagal 0; run_stat_tests 12 / 5704, Gagal 0. Cek tambahan T-132 (di luar repo): 121, Gagal 0.
- Commit: belum (director). Pesan: "[DEV-3][T-132] fitur class level 1-2, deskripsi spell, angka Rage/Second Wind/Sneak Attack"

## Dikerjakan
- ability_database.gd: fitur level 1-2 untuk 12 class, termasuk subclass SRD (kunci "subclass": life, land, draconic, fiend, evocation). summary bahasa Inggris.
- spell_database.gd: kunci "summary" untuk 16 spell (semuanya aktif di combat).
- Aturan dicocokkan dengan PDF SRD 5.1 CC, salinan yang sama dengan T-126 (lihat hash di LAPORAN T-126). Summary adalah parafrase.

## Angka untuk DEV-1 (baca dari database, ganti konstanta main.gd)
- Barbarian "rage": uses_per_long_rest [2,2], damage_bonus [2,2], duration_rounds 10
- Fighter "second_wind": heal_dice "1d10", add_class_level true, uses_per_short_rest 1
- Rogue "sneak_attack": damage_dice ["1d6","1d6"]
- Monk "martial_arts": damage_die "1d4"
- Larik: indeks = level - 1, baru level 1-2. Batasi indeks (clampi) sampai level 3-5 diisi.
- Nilai Rage, Sneak Attack, Martial Arts sudah dicek sama dengan konstanta main.gd sekarang.
- Ambil record berdasarkan "id", jangan urutan.

## Untuk DEV-2 / DEV-5 (UI)
- combat_hud.gd belum membaca "summary", jadi deskripsi belum tampil di game. ACTION_INFO dan describe_spell bisa memakainya.

## Catatan untuk PM
- summary menulis aturan SRD, belum tentu semuanya jalan di game. Contoh: Rage di SRD memberi advantage cek/save Strength dan resistance semua damage fisik; cek dulu dengan main.gd sebelum teksnya ditampilkan ke pemain.
- Fitur level 2 hanya data. Belum ada efeknya (T-131).
- action_type baru: free_action (Reckless Attack, Action Surge).
- speed_bonus_tiles (Unarmored Movement) adalah adaptasi 10 ft = 2 tile.
- spell_catalog.gd belum punya "summary" (di luar tiket, karena belum aktif).
- Level 3-5 belum dikerjakan.
