# LAPORAN T-141 - DEV-1 (pilih bekal: Potion of Healing atau Healing Berries)

- Tanggal: 1 Jan 2027
- Basis: commit 65e828a. Godot 4.8 stable Linux, headless.
- File diubah: main.gd, combat_hud.gd, character_select.gd, game_manager.gd, item_database.gd
- Commit: belum (director). Pesan: "[DEV-1][T-141] pilih bekal potion atau healing berries, bonus action di combat"

## Hasil tes
- run_stat_tests: 12 / 5704, Gagal 0.
- run_tests TANPA patch: 81 / 1821, Gagal 2 (keduanya di test_73_potion_di_combat).
- run_tests DENGAN test_73_T-141.patch: 81 / 1821, Gagal 0.
- Penyebab: test_73 masih menganggap potion ada di menu Action dan memakai Action (aturan T-124). T-141 memindahkannya ke Bonus Action. tests/ di luar file tiket ini, jadi patch diserahkan terpisah (owner DEV-4).
- Cek tambahan (script sementara, di luar repo): 92 pemeriksaan, Gagal 0 (semua class x 2 pilihan, save/load, retry E1-E3, tombol combat).

## Yang berubah
- Layar Summary: pilih Potion of Healing x1 (2d4+2) atau Healing Berries x3 (2 HP per buah). Bawaan: Potion.
- Bekal masuk inventory saat adventure dimulai. Potion hadiah Persuasion tetap ditambahkan.
- Combat: POTION dan BERRY ada di menu Bonus Action, 1 buah per bonus action. Ditolak saat HP penuh, dalam wujud serigala, atau bonus action terpakai.
- Save dan retry memakai aturan inventory yang sudah ada. Save lama tetap bisa dimuat (tanpa bekal tambahan).

## Perlu keputusan director
- "Keduanya bonus action" gue artikan 1 berry per bonus action (bukan 3 sekaligus).
- Total pulih berry 6 HP, potion rata-rata 7 HP, dan berry butuh 3 giliran. Potion cenderung lebih kuat.

## Catatan untuk owner lain
- DEV-2: how_to_play.gd masih menulis "drink a potion" di bagian Action; seharusnya pindah ke Bonus Action.
- DEV-4: run_balance.gd masih memperlakukan potion sebagai pengganti serangan, dan belum memakai berry. Angka balance dengan potion perlu diukur ulang setelah bot diperbarui.
- Belum dicoba di perangkat Android.
