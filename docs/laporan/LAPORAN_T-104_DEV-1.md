# LAPORAN T-104 (DEV-1)

Basis: commit 2922ebd. File berubah: scripts/main/main.gd saja. File bersifat kumulatif, commit berurutan 1 sampai 6.

| # | File | Isi |
|---|------|-----|
| 1 | T104_1_main.gd | Wizard/Sorcerer/Warlock menyerang pakai senjata; cantrip pindah ke SPELLS |
| 2 | T104_2_main.gd | Jarak senjata dan spell = feet / 5 |
| 3 | T104_3_main.gd | Disadvantage ranged: musuh menempel, atau di luar jarak normal sampai long range |
| 4 | T104_4_main.gd | Spell bonus action (Healing Word) pindah ke BONUS ACTION |
| 5 | T104_5_main.gd | Heal ke NPC (tap NPC / token sendiri untuk ganti sasaran); Bless untuk diri + NPC, maks 3 |
| 6 | T104_6_main.gd | Token goblin_archer dan skeleton_archer |

## Hasil tes (versi akhir)
- run_stat_tests: 12 tes, 0 gagal.
- run_tests: 46 gagal. 45 sudah gagal sebelum T-104 (basis 2922ebd). 1 baru, muncul mulai butir 4:
  `test_30_second_wind_kontrak_dan_kelas: Cleric tidak punya`. Tes mengharapkan Cleric tanpa bonus action,
  padahal sekarang ada Healing Word sesuai tiket. Perlu diperbarui pemilik tests/ (DEV-4).
- Tes sementara: serangan senjata per kelas, jarak, disadvantage, menu bonus, heal NPC, Bless. Token dicek lewat screenshot E2/E3.
- Belum dites: ganti sasaran heal dengan tap di layar; feel di Android.

## Catatan untuk director
- Long range (butir 3) mengikuti SRD, tidak tertulis di tiket. Di peta 18x12 hampir tidak pernah terpakai.
- Balance: jarak pemain sekarang 16 tile (crossbow/shortbow) dan 30 tile (longbow), praktis seluruh peta.
  Jarak musuh/NPC masih angka lama di data (DEV-3).
- NPC tumbang (HP 0) tidak bisa di-heal, mengikuti aturan T-092.
- Bless otomatis memilih diri + NPC yang dalam jangkauan.
