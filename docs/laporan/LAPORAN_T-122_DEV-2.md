# LAPORAN T-122 HUD combat tahap 2 | DEV-2
File: scripts/main/combat_hud.gd, scripts/main/credits.gd (timpa file lama). main.gd tidak diubah.

## Isi
- Chip giliran: token unit + angka initiative, cincin biru/hijau/merah; chip aktif berbingkai dan berpendar emas.
  Unit tanpa gambar tetap memakai inisial.
- Kartu pemain dan musuh: potret bulat, bingkai emas, garis dalam, permata sudut (senada bubble narasi).
  Nama tetap satu baris; statistik dipecah di "AC" supaya tidak terpotong acak.
- Credits: blok FONTS (Cinzel, Alegreya, SIL OFL 1.1).

## Tes (Godot 4.8 Linux)
- run_tests: 65 tes, Gagal 0. run_stat_tests: 12 tes, Gagal 0.
  Jumlah pemeriksaan run_tests berubah antar run (1680-1688), juga tanpa perubahan ini.
- Screenshot 1280x720: E2 (Wizard), E3 (Fighter), Credits. Kartu diisi lewat state tes.
- Belum dites di HP.

## Data dari main.gd
Tidak wajib. Gambar dicari HUD dari nama unit + ENEMY_TOKENS / ALLY_TOKENS (hanya dibaca).
Kalau nama unit nanti diterjemahkan atau diberi nomor, lebih aman main.gd mengirim id token di
turn_order dan state musuh.

## Tes director
- [ ] Chip: wajah sesuai unit, bingkai emas pindah mengikuti giliran, tap chip tetap memusatkan kamera.
- [ ] Tap pemain dan musuh: potret kartu sesuai.
- [ ] Di HP: angka initiative dan statistik kartu terbaca.
- [ ] Credits: scroll sampai bagian FONTS.
