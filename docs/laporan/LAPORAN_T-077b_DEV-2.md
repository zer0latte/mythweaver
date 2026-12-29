# LAPORAN T-077b auto-save + Continue | DEV-2
File: scripts/main/prologue.gd, scripts/main/main_menu.gd (timpa file lama).

## Isi
- Auto-save tiap masuk adegan (sesudah level up / long rest) dan sebelum pindah ke combat.
- Main menu: tombol CONTINUE di atas START ADVENTURE, hanya muncul bila ada save.
- Save dihapus sesudah ending.
- Teks konfirmasi keluar di tengah adventure: "Return to main menu? Continue restarts this scene."
- combat_hud.gd tidak disentuh (sudah di T-119).

## Tes (Godot 4.8 Linux headless)
- Tes sementara: save/load semua class, Continue di tiap adegan S2 sampai tamat, HP saat muat combat tidak
  ditimpa main.gd, save terhapus sesudah ending: Gagal 0.
- run_tests: 65 tes, Gagal 0. run_stat_tests: 12 tes, Gagal 0.
- Belum dites di layar / HP.

## Tes director
- [ ] Belum pernah main: tidak ada CONTINUE.
- [ ] Tutup game di tengah cerita, buka lagi, CONTINUE: kembali ke awal adegan itu.
- [ ] Tutup game di tengah combat, CONTINUE: combat diulang dari awal, HP seperti saat masuk.
- [ ] Tamatkan adventure: CONTINUE hilang.
- [ ] Di HP: 5 tombol menu muat di layar.

## Catatan (belum diubah, perlu keputusan PM)
- Dadu bisa diulang: sesudah skill check, keluar lalu CONTINUE mengulang adegan dari awal, jadi boleh lempar lagi.
- START ADVENTURE baru menimpa save lama tanpa konfirmasi (begitu adegan pertama terbuka).
- Field "autosave" di adventure_database.gd tidak dipakai; tiket minta semua adegan.
- DEV-4: run_tests sekarang bisa menulis user://savegame.dat. Set GameManager.save_path ke file lain di tes.
