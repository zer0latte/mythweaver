# LAPORAN T-039 - DEV-4 (QA)

- Tanggal: 24 Des 2026
- Tujuan: perbarui tes combat ke aturan SRD, tambah tes dadu, review T-025a
- Commit basis: cab8414
- File diubah: tests/run_tests.gd, tests/CHECKLIST_REGRESI.md, laporan ini. Kode produksi tidak diubah.
- Ringkasan: sebelum diperbarui 23 pemeriksaan gagal (angka dan teks lama). Sekarang 44 tes, 308 pemeriksaan, 0 gagal. Lemparan d20 di tes dikunci dengan seed. Baru: notasi dadu, lemparan, natural 20/1, advantage/disadvantage, critical, senjata heavy untuk Small, teks kartu HUD, damage musuh, dan GameManager = StatBuilder untuk 12 class x 9 race.
- Tes AI: Godot 4.8 headless, Linux, 6 kali berturut-turut. `run_stat_tests.gd` 0 gagal. Merusak salinan (natural 20/1, dadu critical) membuat tes gagal. Layar pilih karakter berjalan untuk semua kombinasi tanpa SCRIPT ERROR.

## Review T-025a: LOLOS
Tidak ada bug yang menghalangi, termasuk perubahan di `game_manager.gd` dan `enemy_database.gd` (file DEV-3).

| ID | Temuan | Untuk |
|---|---|---|
| C1 | Half-Elf di game hanya mendapat CHA +2; dua bonus pilihan belum bisa dipilih | T-033 |
| C2 | Layar karakter masih menampilkan DEFENSE dan catatan prototipe lama | T-040 |
| C3 | Kunci lama `attack`/`defense` (musuh dan player_data) bisa dihapus sesudah T-040; nama `CLASS_COMBAT_PROFILES` kini hanya berisi deskripsi | DEV-3 |
| C4 | SRD: serangan jarak jauh saat musuh menempel harus disadvantage, belum ada. Sesuai keputusan Director (ikut SRD), perlu tiket | PM |

## Penutup
- Hasil tes user: belum
- Commit: belum; pesan: "[DEV-4][T-039] tes combat aturan SRD + review T-025a"
- Keputusan baru dari user: tidak ada
- Sisa kerja & risiko: keseimbangan level 1 lawan 2 musuh belum diputuskan dan tidak saya ukur. Keterbacaan ticker dan suara di HP belum diuji.
- Butuh dari departemen lain: PM: tiket untuk C4.
