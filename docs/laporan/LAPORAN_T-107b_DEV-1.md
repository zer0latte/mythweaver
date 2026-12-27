# LAPORAN T-107b map E1 + E3 | DEV-1
File: scripts/main/main.gd (menimpa file lama). T-116 (dadu) belum, menunggu tes map.
Isi: E1 map_ashford_road_01 ("Ashford Road"), E3 map_ashford_tower_01 ("Ashford Tower"), rintangan di const MAPS.
Spawn E1: pemain (8,11), goblin (9,4). E3: pemain (3,6), Maren (3,7), boss (11,5), archer (13,3).
Keputusan DEV-1: E1 hanya jalan dan halaman tanah yang bisa diinjak (rumah, semak, tembok = rintangan); E3 mimbar atas bisa dinaiki lewat tangga tengah, tangga samping kanan ditutup; tangga kayu bawah bisa diinjak.
Tes (Godot 4.8 Linux): stat Gagal 0; run_tests Gagal 1 (test_02 jarak archer, T-117).
Cek otomatis: semua kotak bebas terjangkau dari spawn pemain; simulasi 3 ronde E1 dan E3 tanpa SCRIPT ERROR. User: belum tes.

## Tes manual (E1 dan E3)
1. Gambar pas dengan garis grid.
2. Rintangan cocok dengan gambar; yang terlihat lantai bisa diinjak.
3. Tidak ada token di atas rintangan.
4. E1 gelap: cek di HP apakah token dan kotak biru masih jelas.
Kalau ada kotak yang salah, kirim koordinat (x,y) atau screenshot.

## Commit (sesudah tes OK)
git pull
git add scripts/main/main.gd docs/laporan/LAPORAN_T-107b_DEV-1.md
git commit -m "T-107b: map E1 dan E3 bergambar"
git push
