# LAPORAN T-133 UI main menu + character select | DEV-2
File: scripts/main/main_menu.gd, character_select.gd, prologue.gd (timpa file lama). main.gd tidak diubah.

## Isi
- Tema fantasi bersama (main_menu.gd): Alegreya + Cinzel, tombol dan panel berbingkai emas, hover untuk PC.
- Main menu: judul Cinzel, tombol utama (Continue / Start) merah tua berpermata.
- Character select: garis pemisah header/footer, panel detail berbingkai, pilihan aktif berpendar emas,
  jarak bawah supaya tombol tidak menempel tepi.
- "Hard": lencana di kartu class Rogue dan Monk, juga di tab Info.
- Narasi ke combat: cuplikan layar narasi meredup ke hitam lalu combat muncul (0,3 dtk). Scene combat tetap
  dimuat seketika, jadi SKIP dan tes tidak tertahan.

## Tes (Godot 4.8 Linux)
- run_tests: 81 tes, Gagal 0. run_stat_tests: 12 tes, Gagal 0.
- Screenshot 1280x720 terlampir; layout juga dicek di 1600x720 (HP layar lebar).
- Belum dites di HP asli. Layar How to Play dan Settings ikut tema tapi belum di-screenshot.

## Tes director
- [ ] Di HP dan PC: tombol terbaca dan mudah ditekan.
- [ ] How to Play dan Settings tampil rapi.
- [ ] Rogue dan Monk berlabel Hard.
- [ ] Masuk combat: fade halus, tidak ada kedip.
