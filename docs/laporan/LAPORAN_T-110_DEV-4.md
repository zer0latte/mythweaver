# LAPORAN T-110 - DEV-4 (QA)

- Tanggal: 27 Des 2026
- Commit basis: f4dd60c
- File diubah: tests/run_tests.gd, laporan ini. Kode produksi tidak diubah.
- Ringkasan: test_01/40/41/42/44 mengikuti senjata dan AC baru (T-101 + quarterstaff Druid). test_41 kini memastikan Halfling/Gnome tanpa disadvantage; mekanik disadvantage di combat diuji dengan menyalakannya langsung. test_44 memeriksa senjata, damage, ATK, dan AC 12 class x 9 race terhadap tiket.
- Tes AI (Godot 4.8 headless, Linux): run_tests.gd 65 tes, Gagal: 0 (3 kali; sebelumnya 45 gagal). run_stat_tests.gd 12 tes, Gagal: 0.
- Belum dicakup: RETRY memulihkan kondisi masuk combat (T-112) dan cabang E2 (T-105); usul masuk T-109. T-104 akan mengubah serangan cantrip dan jarak, jadi test_44 perlu disesuaikan lagi.
- Hasil tes user: belum
- Commit: belum (director); pesan: "[DEV-4][T-110] tes ikut senjata dan AC baru"
