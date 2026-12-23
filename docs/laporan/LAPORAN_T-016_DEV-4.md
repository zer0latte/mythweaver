# LAPORAN T-016 - DEV-4 (QA)

- Tanggal: 23 Des 2026
- Tujuan: perbarui tes untuk 2 musuh, tambah tes B1, review T-005
- Commit basis: 4e1bd50
- File diubah: tests/run_tests.gd, tests/README.md, tests/CHECKLIST_REGRESI.md, laporan ini. Kode produksi tidak diubah.
- Ringkasan: 29 tes, 0 gagal (Godot 4.8 headless, Linux, 5 kali). Sebelum diperbarui: 7 gagal, sesuai laporan DEV-1 (combat kini mulai dengan 2 musuh). Tes dasar memakai Goblin saja; tes 02, restart, dan T-005 memakai musuh asli. Baru: aturan LoS, B1 pemain dan Archer, Archer diam bila bisa menembak, R1, R2.

## Review T-005: LOLOS
Tidak ada bug yang menghalangi.
- LoS dibandingkan dengan cara hitung terpisah pada 17.890 pasangan tile (jarak <= 6): 0 beda. Celah diagonal antara dua batu tidak ada di peta, jadi tidak teruji.
- 1.157 posisi acak saat Archer belum bisa menembak: selalu ada jalur ke tile tembak, dan jalurnya tidak pernah melewati tile pemain.
- B1, R1, R2 terbukti diperbaiki oleh tes.

| ID | Prioritas | Temuan | Saran (DEV-1) |
|---|---|---|---|
| P1 | Sedang, cek di HP | `find_firing_path` menjalankan BFS per tile kandidat. Di mesin tes: rata-rata sekitar 50 ms, terburuk 140 ms. Di HP low-end kemungkinan terasa tersendat | Satu kali BFS dari Archer, lalu pilih tile tembak dari hasilnya |
| U1 | Utang teknis | Data Goblin masih tertulis di main.gd, padahal `goblin_scout` sudah ada di enemy_database.gd (dua sumber angka) | Ambil Goblin dari database |

## Penutup
- Hasil tes user: belum
- Commit: belum; pesan: "[DEV-4][T-016] tes B1 + 2 musuh, review T-005"
- Keputusan baru dari user: tidak ada
- Sisa kerja & risiko: suara panah, tampilan token, judul kartu Archer (dua baris, DEV-2), sentuhan, dan performa HP harus dites manual. Back di layar menu (T-011) tidak termasuk review ini. Keseimbangan (panah 1 damage ke Fighter) keputusan desain.
- Butuh dari departemen lain: DEV-1: P1 setelah diuji di HP, U1 kapan saja.
