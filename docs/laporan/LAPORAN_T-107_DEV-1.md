# LAPORAN T-107 map E2 (tahap 1) | DEV-1
File: scripts/main/main.gd (menimpa file lama). E1 dan E3 belum, menunggu tes E2.
Isi: map_fortress_ruins_01 tampil pas grid 18x12; rintangan E2 di const MAPS ("#" = rintangan); garis grid tipis; nama map di HUD "Fortress Ruins".
Spawn E2: pemain (3,6), Bram (3,7), goblin (11,4), archer (15,4), goblin kedua (12,8).
Keputusan DEV-1: tangga gerbang atas dan bawah bisa diinjak; gerobak (4,6) bisa diinjak (kalau tidak, area awal terkurung); batu kecil penghalang juga menghalangi garis pandang.
Combat tanpa adventure, E1, E3: tampilan dan rintangan lama.
Tes (Godot 4.8 Linux): stat Gagal 0; run_tests 6 pemeriksaan gagal di test_30/56/57/59, sama dengan sebelum T-107.
Cek otomatis: semua kotak bebas terjangkau dari spawn pemain; screenshot E2 dan simulasi 4 ronde tanpa SCRIPT ERROR. User: belum tes.

## Tes manual (E2)
1. Gambar pas dengan garis grid, juga saat zoom dan geser.
2. Tidak bisa jalan menembus tembok, sumur, batu, tenda; kotak yang terlihat lantai bisa diinjak.
3. Archer tidak bisa menembak menembus tembok.
4. Tidak ada token yang muncul di atas rintangan.
5. Kotak biru dan ring token masih terbaca di HP.
Kalau ada kotak yang salah, kirim koordinat (x,y) atau screenshot.

## Commit (sesudah tes OK)
git add scripts/main/main.gd docs/laporan/LAPORAN_T-107_DEV-1.md
git commit -m "T-107: map E2 bergambar dan rintangannya"
git push
