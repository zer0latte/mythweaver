# LAPORAN T-020 - DEV-4 (QA)

- Tanggal: 24 Des 2026
- Tujuan: tes Second Wind + review T-004a dan T-004b
- Commit basis: e283473
- File diubah: tests/run_tests.gd, tests/CHECKLIST_REGRESI.md, laporan ini. Kode produksi tidak diubah.
- Ringkasan: 7 tes baru (kontrak dan kelas, pemakaian, batas HP, rentang dadu, penolakan, tombol HUD, restart). Total 36 tes, 151 pemeriksaan, 0 gagal (Godot 4.8 headless, Linux, 5 kali). Mengubah dadu jadi 1d8 atau mematikan batas 1x pada salinan membuat tes gagal.

## Review: LOLOS
Tidak ada bug yang menghalangi. Sesuai kontrak dan aturan: bonus action, 1d10 + level, maks max_hp, 1x per combat, tidak memakai Action atau gerak, hanya Fighter/Warrior.

Catatan kecil (tidak perlu tiket sendiri):
- `name` dan `reason` sudah di-`tr()` di main.gd, lalu di-`tr()` lagi di combat_hud.gd. Belum berdampak; rapikan saat ada terjemahan.
- Awalan "ENEMY: " masih dikirim main.gd lalu dibuang HUD (`trim_prefix`). Lebih bersih kalau tidak dikirim (DEV-1 + DEV-2).

## Perlu keputusan user
- Second Wind nonaktif saat HP penuh (pilihan DEV-1, tidak ada di kontrak). Saran QA: setujui, supaya jatah tidak terbuang. Tes 30 dan 34 mengunci perilaku ini.

## Penutup
- Hasil tes user: belum
- Commit: belum; pesan: "[DEV-4][T-020] tes Second Wind + review"
- Keputusan baru dari user: tidak ada
- Sisa kerja & risiko: angka hijau, keterbacaan tombol, dan sentuhan di HP belum diuji.
- Butuh dari departemen lain: DEV-5: belum ada suara penyembuhan; APK tanpa tests/ (T-006).
