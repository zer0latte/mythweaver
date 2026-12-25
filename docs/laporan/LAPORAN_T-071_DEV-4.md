# LAPORAN T-071 - DEV-4 (QA)

- Tanggal: 25 Des 2026
- Tujuan: review + tes T-087, T-072, T-073, dan OA/Dash/Disengage
- Commit basis: b2a76f1
- File diubah: tests/run_tests.gd, tests/CHECKLIST_REGRESI.md, laporan ini. Kode produksi tidak diubah.
- Ringkasan: tambah tes 56-65: alur S2-S6, skill check S4, player_first di E2, retry/kalah di E3, Second Wind antar encounter, OA musuh dan pemain, Nimble Escape, Disengage, Dash, OA mematikan, 2 serangan boss.
- Tes AI (Godot 4.8 headless, Linux): run_tests.gd 65 tes, sekitar 940 pemeriksaan (jumlahnya sedikit berubah karena tes skill check mengulang sampai dapat berhasil dan gagal), Gagal: 0 (3 kali pada versi akhir); run_stat_tests.gd Gagal: 0. Merusak salinan (Disengage, player_first, Second Wind) membuat tes gagal. Ada peringatan "ObjectDB instances leaked" saat keluar, tidak memengaruhi hasil.

## Review: alur lolos, tidak ada bug yang menghalangi playtest

## Usulan tiket
| Usulan | Prioritas | Temuan | Untuk |
|---|---|---|---|
| Terjemahan naskah di combat | Rendah (sebelum ada bahasa kedua) | main.gd memakai tr(teks Inggris) untuk BOSS_00/01 dan DEFEAT_01; prologue.gd memakai tr(ID). Terjemahan berbasis ID tidak akan muncul di combat | DEV-1 |

## Perlu keputusan user
- RETRY memulihkan HP penuh, walaupun pemain masuk encounter itu dalam keadaan terluka (E2 membawa luka dari E1). Kalah lalu RETRY jadi lebih mudah. Saran QA: biarkan untuk Playtest 1.

## Belum dicakup
- Spell di combat: T-075 belum ada di kode (hanya slot), jadi belum dites.
- Autosave (flag ada, fitur T-077 belum).
- Tampilan narasi, ilustrasi, suara, musik, dan sentuhan di HP.

## Penutup
- Hasil tes user: belum
- Commit: belum (DEV-4 tidak punya akses push); pesan: "[DEV-4][T-071] tes alur adventure, OA, Dash, Disengage"
- Keputusan baru dari user: tidak ada
- Butuh dari departemen lain: PM: putuskan tiket di atas; sesudah T-075, tiket tes spell.
