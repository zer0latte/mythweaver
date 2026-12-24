# LAPORAN T-050 - DEV-4 (QA)

- Tanggal: 25 Des 2026
- Tujuan: review dan tes T-046a, T-046b, T-047
- Commit basis: bcdb513
- File diubah: tests/run_tests.gd, tests/CHECKLIST_REGRESI.md, laporan ini. Kode produksi tidak diubah.
- Ringkasan: tambah tes 53-55 (urutan dan teks chip, chip aktif, musuh mati, tap chip = fokus kamera tanpa mengubah perintah, lebih dari 5 unit).
- Tes AI (Godot 4.8 headless, Linux): run_tests.gd 55 tes, 900 pemeriksaan, Gagal: 0 (4 kali). run_stat_tests.gd 12 tes, Gagal: 0 (dijalankan sebelum tambahan tes combat).

## Review: LOLOS
Tidak ada bug yang menghalangi.
- T-046a: dex_mod tersimpan dan dihitung ulang dari abilities. Dihitung di dua tempat (berlebih, tidak salah).
- T-046b: expertise dibuang saat ganti race; lewat baca kode, melepas skill race juga membuang expertise-nya.
- T-047 (termasuk perubahan di main.gd): sesuai. Di 1280x720, kolom chip (sampai 8 unit) berakhir di y=287 dan kartu pemain mulai di y=583; menurut tinggi kartu musuh (121) masih ada ruang.

## Catatan kecil
- Dua musuh berjenis sama akan punya inisial chip yang sama. Perlu nomor sebelum encounter dengan musuh kembar (DEV-2).
- Lebar chip 72 px, di bawah saran sentuh 48 dp (sudah dicatat DEV-2); nilai di HP.

## Penutup
- Hasil tes user: belum
- Commit: belum; pesan: "[DEV-4][T-050] tes chip turn order + review T-046/T-047"
- Keputusan baru dari user: tidak ada
- Sisa kerja & risiko: tampilan, ukuran sentuh, dan rasio layar selain 16:9 belum diuji.
- Butuh dari departemen lain: tidak ada yang menghalangi.
