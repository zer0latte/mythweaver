# LAPORAN T-113 E2 + warning | DEV-1
File: scripts/main/main.gd (taruh menimpa file lama).
E2: load_encounter() memakai data["enemies_player_first"] bila player_goes_first. Berhasil = 1 scout + 1 archer, pemain duluan. Gagal = 2 scout + 1 archer. E1/E3 tidak berubah.
Catatan: field ada di data adegan (adventure_database.gd), bukan di GameManager.
Warning: 4 integer division (hasil sama), var "log" -> "turn_log" (3 fungsi), 2 player_data tak terpakai dihapus.
Tes (Godot 4.8 Linux headless): stat Gagal 0. run_tests: tes gagal tetap 30, 56, 57, 59 (sama seperti sebelum diubah).
PERHATIAN DEV-4: test_56 masih mengharapkan musuh [1,3,2]. Kalau Perception di tes berhasil, muncul 1 pemeriksaan gagal tambahan ([1,2,2]), total 7 dari 6. Harapan yang benar: E2 = 2 bila berhasil, 3 bila gagal.
Cek E2 langsung (headless): berhasil -> 2 musuh, pemain duluan; gagal -> 3 musuh. User: belum tes.

## Tes manual
1. Main sampai S4, Perception BERHASIL: E2 ada 1 goblin + 1 skeleton, giliran pertama pemain.
2. Ulangi sampai Perception GAGAL: E2 ada 2 goblin + 1 skeleton.
3. Kalah di E2 lalu RETRY: jumlah musuh sama seperti sebelum kalah.

## Commit
git add scripts/main/main.gd docs/laporan/LAPORAN_T-113_DEV-1.md
git commit -m "T-113: E2 ikut hasil Perception, bereskan warning main.gd"
git push
