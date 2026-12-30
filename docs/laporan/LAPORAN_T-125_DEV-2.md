# LAPORAN T-125 dadu tidak bisa diulang | DEV-2
File: scripts/main/prologue.gd, scripts/systems/game_manager.gd (timpa file lama).

## Isi
- Hasil skill check (Persuasion S3P, Perception S4) disimpan tepat saat dadu dilempar, sebelum animasi selesai.
- Continue langsung membuka cabang hasilnya: notif hasil tampil, tanpa pilihan / tombol CHECK, tanpa animasi dadu.
- Potion dan player_first tidak diberikan dua kali. Hasil dibersihkan saat pindah adegan atau mulai adventure baru.
- Save lama tetap bisa dimuat (scene_check opsional, SAVE_VERSION tetap 1).

## Tes (Godot 4.8 Linux headless)
- run_tests: 72 tes, Gagal 0. run_stat_tests: 12 tes, Gagal 0.
- Tes sementara (tidak di-commit): S3P dan S4, berhasil dan gagal, keluar saat dadu masih berputar lalu
  Continue 2x, plus muat save lama: Gagal 0.
- Belum dites di HP.

## Tes director
- [ ] S3P: pilih Persuasion, tutup game saat dadu berputar, CONTINUE: hasil sama, tidak ada pilihan lagi.
- [ ] S4: sesudah Perception, keluar lalu CONTINUE: hasil sama, tombol CHECK tidak muncul.

## Catatan
- Save yang dibuat di S3P/S4 sebelum update ini belum menyimpan hasil, jadi masih bisa melempar sekali.
- START ADVENTURE baru tetap memberi lemparan baru (mulai dari awal, save lama tertimpa).
- DEV-4: tes untuk ini belum ada di tests/.
