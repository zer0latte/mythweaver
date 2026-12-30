# LAPORAN T-128 animasi narasi | DEV-2
File: scripts/main/prologue.gd (timpa file lama).

## Isi
- Ilustrasi: crossfade 0,25 dtk saat gambar berganti; gambar pertama muncul dari latar.
- Bubble dan papan nama: fade 0,18 dtk saat adegan / pembicara berganti (baris beruntun dari pembicara sama
  tidak berkedip). Tombol pilihan juga fade.
- Semua tombol dan ikon narasi mengecil ke 94% saat ditekan (0,08 dtk).
- Input tidak pernah ditahan animasi. SKIP langsung, tanpa animasi.

## Tes (Godot 4.8 Linux headless)
- run_tests dan run_stat_tests: Gagal 0.
- Tes sementara (tidak di-commit): fade berjalan lalu selesai penuh, tap cepat beruntun, SKIP dari beberapa
  adegan, efek tekan: Gagal 0.
- Kehalusan animasi belum dilihat di layar / HP.

## Tes director
- [ ] Ganti ilustrasi terasa halus, tidak ada kedip.
- [ ] Tap cepat beruntun tetap langsung jalan.
- [ ] SKIP langsung sampai pilihan / combat.
- [ ] Tombol AUTO, 2x, SKIP terasa tertekan.

## Di luar tiket
- Perpindahan narasi <-> combat (ganti scene) belum diberi fade.
