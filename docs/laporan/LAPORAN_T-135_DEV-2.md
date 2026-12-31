# LAPORAN T-135 layar penutup, shake gempa, simbol gender | DEV-2
File baru: scenes/ui/epilogue.tscn, scripts/main/epilogue.gd (+ .uid).
Diubah: scripts/main/prologue.gd, character_select.gd, scripts/systems/game_manager.gd.

## Isi
- Sesudah S6: teks penutup -> Save Your Hero (Yes/No) -> Choose Adventure / Main Menu. Auto-save tetap dihapus.
- Hero disimpan di user://heroes.dat (bisa lebih dari satu; file rusak tidak ditimpa).
- Gempa (QUAKE_01): ilustrasi bergetar 0,6 dtk. Baris lain: tambah di LINE_SHAKE (prologue.gd). SKIP tanpa getar.
- Identity: simbol Mars/Venus berbingkai di pojok potret. Panah hanya ganti potret; gender dipilih lewat
  simbol atau tap potret.

## Tes (Godot 4.8 Linux)
- run_tests: 81 tes, Gagal 0. run_stat_tests: 12 tes, Gagal 0.
- Tes sementara (tidak di-commit): getar mulai dan berhenti, alur penutup Yes dan No, hero tersimpan sekali,
  Choose Adventure terbuka, panah tidak memilih gender: Gagal 0.
- Screenshot 1280x720. Belum dites di HP.

## Perlu keputusan director
- Teks penutup ditulis DEV-2 (tiket tidak menyertakan teks). Ganti di CLOSING_TEXT bila perlu.
- Belum ada layar untuk memakai hero tersimpan (perlu tiket lanjutan).
- Menutup game di layar penutup: hero belum tersimpan dan Continue sudah tidak ada.

## Tes director
- [ ] Tamatkan adventure: tiga layar penutup, Yes lalu Choose Adventure.
- [ ] Getar gempa terasa pas (tidak terlalu kuat).
- [ ] Identity: simbol mudah ditekan di HP, panah tidak mengganti gender.
