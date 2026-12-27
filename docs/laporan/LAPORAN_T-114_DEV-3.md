# LAPORAN T-114 jarak archer SRD | DEV-3
File: scripts/data/enemy_database.gd (taruh menimpa file lama).
Ubah: skeleton_archer dan goblin_archer attack_range 4 -> 16 (shortbow 80 ft); komentar adaptasi skeleton disesuaikan. Stat lain tetap.

Long range (cek main.gd, hanya dibaca): TIDAK perlu field baru sekarang. Grid 18x12, jarak terjauh 17 tile, jadi long range (tile 17-64) hanya berlaku di satu kasus: selisih kolom 17. Di situ archer harus maju dulu, bukan menembak dengan disadvantage. Kalau nanti mau sesuai SRD penuh atau map diperbesar, perlu field baru dan perubahan main.gd.
Efek gameplay: archer hampir selalu bisa menembak dari posisi awal selama ada line of sight, jadi E1-E3 kemungkinan lebih sulit. Saran: dicek di tes keseimbangan (T-109).

Tes (Godot 4.8 Linux headless):
- run_stat_tests: lulus, sebelum dan sesudah.
- run_tests: sudah gagal SEBELUM diubah: test_30, 56, 57, 59.
- Gagal BARU: test_02_awal_combat "Archer HP 13, range 4" (tests/run_tests.gd baris 213). Harapan lama; seharusnya 16. PERHATIAN DEV-4.
User: belum tes.

## Tes manual
1. Mulai E1/E2: archer yang punya line of sight menembak dari jauh tanpa mendekat.
2. Berlindung di balik rintangan: archer bergerak mencari garis tembak.
3. Berdiri menempel archer: serangannya disadvantage.

## Commit
git pull
git add scripts/data/enemy_database.gd docs/laporan/LAPORAN_T-114_DEV-3.md
git commit -m "T-114: jarak archer 16 tile (shortbow SRD)"
git push
