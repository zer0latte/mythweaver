# LAPORAN T-115 - DEV-4 (QA)

- Tanggal: 28 Des 2026
- Commit basis: 48e1524
- File diubah: tests/run_tests.gd, laporan ini. Kode produksi tidak diubah.
- test_57: naskah S4 sekarang 2 baris. Tes melanjutkan baris pertama dulu, memastikan belum melempar, baru melempar. Cabang hasil 2 baris.
- Tiga tes usang lain yang juga gagal di commit basis (HANDOFF v73 hanya mencatat test_57):
  - test_30: class lain kini boleh punya bonus action spell; yang dicek hanya tidak punya Second Wind.
  - test_56: urutan scene baru (S2A..S5C), batas langkah 200, jumlah musuh E2 ikut hasil Perception (2 atau 3), cek HP level 2 pindah ke S5 -> S5A.
  - test_59: E3 langsung combat; naskah boss sudah di S5A.
- Tes AI (Godot 4.8 headless, Linux): sebelum 65 tes, Gagal: 6 (pemeriksaan gagal). Sesudah: Gagal: 0 (8 kali). run_stat_tests.gd 12 tes, Gagal: 0.
- Catatan: import di Linux memunculkan file .import yang belum ada di repo untuk 12 portrait_ranger_* (di luar tests/, tidak disertakan).
- Hasil tes user: belum
- Commit: belum (director); pesan: "[DEV-4][T-115] tes ikut alur S2-S6 terbaru"
