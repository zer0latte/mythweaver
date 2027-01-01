# LAPORAN T-143 - DEV-3 (fitur level 4-5, spell level 3)

- Tanggal: 1 Jan 2027
- Basis: commit 65e828a. Godot 4.8 stable Linux, headless.
- File diubah: scripts/data/ability_database.gd, scripts/data/spell_catalog.gd
- Hasil tes: run_tests 81 tes / 1821 pemeriksaan, Gagal 0; run_stat_tests 12 / 5704, Gagal 0. Cek tambahan (di luar repo): 177 dan 164, Gagal 0.
- Commit: belum (director). Pesan: "[DEV-3][T-143] fitur class level 4-5, spell level 3"

## Dikerjakan
- Fitur level 4-5 SRD 5.1 untuk 12 class; domain_spells dan oath_spells ditambah level 5.
- 42 spell level 3 dengan summary (catalog jadi 153 entri). Belum disambungkan ke combat.
- Empat cantrip catalog dengan damage (Acid Splash, Chill Touch, Poison Spray, Shocking Grasp) dapat damage_dice_level_5.

## Untuk DEV-1
- Larik sekarang level 1-5: Rage [2,2,3,3,3], Sneak Attack [1d6,1d6,2d6,2d6,3d6], points_by_level Ki dan Sorcery [0,2,3,4,5]. feature_value sudah membatasi indeks.
- Nilai datar lama tetap ada. Untuk level 5 pakai kunci baru: martial_arts "damage_die_by_level" (main.gd masih membaca "damage_die" kalau belum diubah), bardic_inspiration "die_by_level".
- Kunci baru lain: wild_shape "max_cr_by_level", eldritch_invocations "count_by_level".
- Cantrip di spell_database.gd belum naik di level 5 (di luar file tiket): Fire Bolt 2d10, Sacred Flame 2d8, Ray of Frost 2d8, Produce Flame 2d8, Vicious Mockery 2d4, Eldritch Blast 2 sinar.
- range_ft -1 = tak terbatas (Sending).

## Sumber dan verifikasi
- PDF SRD 5.1 CC yang sama dengan T-126 (lihat hash di LAPORAN T-126). summary adalah parafrase.
- Dicek otomatis untuk spell: level, class, casting time, range, komponen, durasi, concentration, angka dadu (d4 ditulis "d4" di PDF).
- Fitur level 4-5 dan upcast dicocokkan manual. Kunci efek lain diisi manual.
- *_tiles = adaptasi 5 ft = 1 tile.

## Belum tercakup
- Efek fitur level 4-5 belum dibuat di game (data saja).
- Upcast yang bukan angka sederhana tidak punya kunci (mis. Counterspell, Dispel Magic, Bestow Curse, Conjure Animals).
- Plant Growth: casting time dicatat "action" (versi 8 jam tidak dicatat).
- Daftar Circle Spells per jenis tanah belum dimasukkan.
- class_database.gd belum punya level_3 sampai level_5_features.
