# LAPORAN T-111: kartu pilih adventure

**ID:** T-111 | **Akun:** DEV-2 | **Tanggal:** 27 Des 2026 | **Commit basis:** c4fece6
**File diubah:** `scripts/main/main_menu.gd` (commit dan push oleh director)
**Hasil tes user:** belum

## Perubahan
- Judul besar; baris tag, kesulitan, level dengan warna berbeda; ringkasan rata kiri dan bisa turun baris.
- `difficulty` dan `levels` dibaca dengan `.get()`.
- Tinggi kartu mengikuti isi; kartu coming soon tetap redup.

## Tes AI (Godot 4.8, Linux, 1280x720)
- Data sekarang belum punya `difficulty`/`levels`; keduanya dicek dengan data contoh.
- Kartu coming soon tetap nonaktif; NEXT aktif sesudah memilih.
- `run_tests.gd`: gagal di test_01/40/41/42/44 (sudah tercatat di HANDOFF, ditangani T-110).
- Belum diuji di HP.

## Checklist tes user
- [ ] Judul, tag, dan ringkasan terbaca di HP
- [ ] Kesulitan dan level muncul sesudah data T-105 masuk
- [ ] Kartu coming soon redup; geser daftar tetap jalan
