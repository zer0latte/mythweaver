# LAPORAN T-052: main menu + Choose Adventure

**ID:** T-052 | **Akun:** DEV-2 | **Tanggal:** 26 Des 2026 | **Commit basis:** 1f4c445
**File diubah:** `scripts/main/main_menu.gd` | **Commit:** `e3cfc6a`, belum di-push
**Hasil tes user:** belum

## Perubahan
- Main menu kolom kiri sesuai T-048: START ADVENTURE, SETTINGS, CREDITS, EXIT GAME.
- Choose Adventure dibuat di dalam `main_menu.gd`; kartu dari `AdventureData.ADVENTURES`.
- SETTINGS: hanya slider Music. Narration disembunyikan (belum ada suara), SFX belum punya pengaturan volume.

## Tes AI (Godot 4.8, Linux, 1280x720)
- Kartu coming soon nonaktif; NEXT aktif sesudah memilih; NEXT membuka buat karakter.
- Back menutup Choose Adventure ke menu; slider Music tampil.
- `run_tests.gd`: 65 tes, **Gagal: 1** (`test_56_alur_s2_sampai_s6`, jumlah musuh E1-E3 [1, 3, 2]). Gagal juga tanpa perubahan T-052.
- Belum diuji di HP; tombol Back Android asli belum diuji.

## Checklist tes user
- [ ] New Game (START ADVENTURE) -> Choose Adventure -> buat karakter -> prolog
- [ ] Kartu "Coming Soon" tidak bisa dipilih
- [ ] Back Android: Choose Adventure/Settings -> menu; di menu -> keluar
- [ ] Slider mengubah volume musik dan tersimpan sesudah game dibuka ulang

## Sisa / risiko
- Kriteria "tes Gagal 0" belum terpenuhi karena test_56; kemungkinan tes belum diperbarui sesudah T-095 (tambah goblin).
- Back di langkah pertama buat karakter tetap ke main menu, bukan ke Choose Adventure (tidak diubah).
