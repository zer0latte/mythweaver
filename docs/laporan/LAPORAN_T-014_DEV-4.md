# LAPORAN T-014 - DEV-4 (QA)

- Tanggal: 23 Des 2026
- Tujuan: adapter tes ke daftar `enemies` + review T-008
- Commit basis: 0923fd3
- File diubah: tests/run_tests.gd, tests/README.md, laporan ini. Kode produksi tidak diubah.
- Ringkasan: adapter sekarang memakai `m.enemies[index]`. Ditambah 4 tes multi-musuh (blokir dan pilih, ATTACK pindah target, menang setelah semua mati, giliran semua musuh hidup) dan 1 pemeriksaan di tes 02.
- Tes AI (Godot 4.8 headless, Linux): 23 tes, 95 pemeriksaan, 0 gagal, 3 kali. Pada salinan dengan jembatan `enemy_data` / `enemy_grid_position` dihapus juga 0 gagal.

## Review T-008: LOLOS, jembatan boleh dihapus
Dengan 1 musuh, saya tidak menemukan perubahan perilaku (baca diff + tes).

Temuan hanya muncul dengan 2+ musuh (dibuktikan dengan skrip headless sementara). Tidak menghalangi T-014; selesaikan di T-005:

| ID | Temuan | Saran (DEV-1) |
|---|---|---|
| R1 | Setelah musuh terpilih mati dan musuh lain masih hidup, kartu (HP 0) tetap tampil dan ring tetap digambar di tile yang sudah kosong | Saat musuh mati: tutup kartu atau pindah pilihan ke musuh hidup |
| R2 | Tombol ATTACK bisa menampilkan "Goblin Scout is defeated!" padahal masalahnya serangan sudah dipakai, atau musuh lain di luar jangkauan | Cek `player_attack_used` dulu; pilih musuh hidup sebelum memberi pesan |

Catatan untuk T-005 / T-013:
- Kalau data musuh diambil dari konstanta database, salin dengan `duplicate(true)`. Konstanta read-only, sedangkan combat mengubah `hp` dan `grid_position`.
- Pesan gabungan dengan " | " bisa jadi panjang di ticker; cek tampilannya (belum saya uji).
- Tes 02 mengharapkan 1 musuh di awal; DEV-4 memperbaruinya bersama T-005.

## Penutup
- Hasil tes user: belum
- Commit: belum; pesan: "[DEV-4][T-014] adapter tes ke daftar enemies + review T-008"
- Keputusan baru dari user: tidak ada
- Sisa kerja & risiko: B1 belum diuji otomatis; visual, suara, dan sentuhan tidak diuji di review ini.
- Butuh dari departemen lain: DEV-1: setelah commit ini di-push, hapus jembatan di main.gd, jalankan tes (harus `Gagal: 0`).
