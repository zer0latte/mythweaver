# LAPORAN T-105 adegan | DEV-3
File: scripts/data/adventure_database.gd (18 adegan, teks NASKAH_PT1), ally_database.gd (Keep Soldier -> Bram).
DEV-1 (main.gd, load_encounter): musuh = data.get("enemies_player_first", data["enemies"]) bila player_first, selain itu data["enemies"]. Tanpa ini E2 selalu 3 musuh.
DEV-2 T-106 (prologue.gd): tipe "choice" (choices: line, skill, dc, success/failure.lines + items -> GameManager.add_item). Sekarang hanya tampil CHOICE_B, potion belum didapat.
DEV-2: gambar pakai data.get("art", "") menggantikan ILLUSTRATIONS; sekarang adegan baru tanpa gambar, S3 bergambar gerbang. Potret Bram/Goblin belum ada.
DEV-4 T-110: test_56 (60 langkah kurang, urutan baru, cek HP di S5 -> S5A), test_57 (YARD 2 baris), test_59 (naskah boss pindah ke S5A).
Tes AI: stat Gagal 0; run_tests GAGAL 50. Dengan test_56/57 disesuaikan sementara: 46 (45 lama + test_59), alur S2 sampai tamat lolos. User: belum tes.
ALLY_SOLDIER dan ALLY_MAREN dibuang (tidak ada di naskah).
