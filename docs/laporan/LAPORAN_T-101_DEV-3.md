# LAPORAN T-101 | DEV-3
File: baru scripts/data/weapon_database.gd + item_database.gd (+.uid); ubah scripts/systems/game_manager.gd.
Isi: senjata per class/ras, range_ft, attack_range_ft, tanpa shield bila dua tangan, inventory [{id, qty}] + use_potion().
Tes: stat 12, Gagal 0. run_tests 65, GAGAL 36 pemeriksaan di test_01/40/41/42/44 (masih mengharap senjata/AC lama) -> DEV-4. User: belum tes.
Tafsiran (cek director): senjata ikut ability utama (Bard/Rogue rapier, Druid scimitar+shield); Cleric greatclub tanpa shield (AC -2); Fighter/Paladin greatsword.
T-104 (DEV-1): player_data["weapon"] utk class cantrip; attack_range tile lama (1/4) dipertahankan; known_spells() masih baca senjata awal; potion belum ada tombol.
DEV-2: character_select masih menampilkan perlengkapan awal dan peringatan heavy lama.
