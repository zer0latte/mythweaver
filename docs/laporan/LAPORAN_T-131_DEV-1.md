# LAPORAN T-131 - DEV-1 (efek fitur level 2 + tambahan director)

- Tanggal: 1 Jan 2027
- Basis: commit 7e128ff. Godot 4.8 stable Linux, headless.
- File diubah: scripts/main/main.gd, scripts/main/combat_hud.gd
- Hasil tes: run_tests 81 tes / 1821 pemeriksaan, Gagal 0; run_stat_tests 12 / 5704, Gagal 0.
- Cek tambahan (script sementara, di luar repo): 269 pemeriksaan, Gagal 0.
- Commit: belum (director). Pesan: "[DEV-1][T-131] fitur level 2 class, ally saling lewat, bayangan tujuan, jejak kaki"

## Fitur level 2 (angka dibaca dari ability_database.gd)
- Barbarian: Reckless Attack. Gratis; serangan melee advantage, musuh juga advantage sampai giliran berikutnya.
- Fighter: Action Surge, sesudah Action terpakai, 1x per combat.
- Monk: Ki (Flurry, Defense, Ki Dash, Ki Escape) dan Unarmored Movement +2 tile.
- Rogue: Cunning Action (Dash, Disengage, Hide). Hide hanya bila tidak ada musuh yang bisa melihat.
- Paladin: Divine Smite (otomatis saat serangan melee kena, bisa AUTO OFF) dan Fighting Style Defense +1 AC.
- Ranger: Fighting Style Archery +2.
- Cleric: Turn Undead dan Preserve Life.
- Druid: Wild Shape (serigala, HP terpisah).
- Sorcerer: Font of Magic (2 sorcery point jadi 1 slot).
- Warlock: Agonizing Blast dan Repelling Blast.
- Bard: Jack of All Trades (+1 initiative).
- Wizard: tidak ada perubahan.

## Tambahan director
- Ally, pemain, dan NPC bisa saling lewat, tidak bisa berhenti di petak yang sama. Musuh tidak berubah.
- Bayangan token semi-transparan di petak tujuan saat fase movement.
- Jejak kaki (pemain biru, ally hijau, musuh merah), hilang saat fase berganti.
- Jarak gerak Bram dan Maren: 3 -> 6 tile (30 ft).

## Perubahan HUD
- Menu Action berhalaman bila lebih dari 5 tombol; menu Bonus Action bila lebih dari 4.
- Tombol CENTER disembunyikan selama panel berisi 4 tombol atau lebih, supaya tidak menimpa panel.

## Perlu keputusan director / PM
- "Fix batas jarak movement" gue artikan 3 -> 6 tile.
- Pilihan yang gue tetapkan otomatis: Defense (Paladin), Archery (Ranger), Agonizing + Repelling Blast (Warlock), serigala sebagai satu-satunya bentuk Wild Shape, Divine Smite default ON.
- T-134 memuat jejak kaki dan bayangan token. Keduanya sudah ada di sini, jadi bisa dicoret (cek dulu apakah bayangannya sesuai maksud).

## Catatan untuk owner lain
- DEV-3: ally_database.gd masih movement 3 (ditimpa di main.gd lewat ALLY_MOVEMENT). level_up_to belum menambah movement Monk (ditangani di main.gd).
- DEV-3: angka serigala (HP 11, AC 13, +4, 2d4+2, 8 tile) belum ada di database, masih konstanta di main.gd.
- DEV-3: resource per short rest reset tiap combat (belum disimpan). Perlu disimpan kalau combat level 2 bertambah.
- DEV-4: run_balance.gd belum memakai fitur aktif yang baru.

## Keterbatasan
- Level 2 di adventure sekarang hanya terjadi di E3, dan E3 tidak punya undead, jadi Turn Undead belum terpakai dalam permainan.
- Belum dikerjakan: Danger Sense, Song of Rest, Natural Recovery, bonus cantrip, Disciple of Life, Bardic Inspiration, Jack of All Trades untuk skill check.
- Belum dicoba di perangkat Android.

## run_balance.gd (100 combat per kotak, persen menang)
Format: sebelum -> sesudah (bot bawaan) / sesudah (bot pakai fitur baru)

| Class | E2 Perception berhasil | E2 Perception gagal | E3 |
|---|---|---|---|
| Barbarian | 68 -> 77 / 78 | 69 -> 71 / 67 | 60 -> 77 / 79 |
| Bard | 45 -> 56 / 54 | 27 -> 43 / 46 | 58 -> 60 / 58 |
| Cleric | 59 -> 83 / 77 | 8 -> 40 / 37 | 55 -> 51 / 50 |
| Druid | 34 -> 58 / 60 | 10 -> 43 / 45 | 44 -> 53 / 60 |
| Fighter | 61 -> 57 / 67 | 42 -> 64 / 54 | 49 -> 65 / 66 |
| Monk | 29 -> 46 / 46 | 27 -> 37 / 36 | 20 -> 44 / 47 |
| Paladin | 50 -> 51 / 55 | 41 -> 51 / 52 | 48 -> 75 / 70 |
| Ranger | 71 -> 78 / 82 | 10 -> 36 / 32 | 73 -> 81 / 78 |
| Rogue | 23 -> 32 / 25 | 11 -> 22 / 21 | 17 -> 31 / 18 |
| Sorcerer | 82 -> 92 / 93 | 11 -> 52 / 62 | 88 -> 88 / 91 |
| Warlock | 62 -> 79 / 81 | 8 -> 34 / 37 | 72 -> 75 / 73 |
| Wizard | 78 -> 90 / 96 | 12 -> 50 / 44 | 89 -> 86 / 93 |

Macet (lewat batas giliran): 0
Kotak dinilai (E2 berhasil + E3) di bawah 55%, sebelum: 10 dari 24
Kotak dinilai (E2 berhasil + E3) di bawah 55%, sesudah: 7 dari 24
Kotak dinilai (E2 berhasil + E3) di bawah 55%, bot fitur: 6 dari 24

Bacaan angka:
- Tiap kotak 100 combat, jadi selisih sekitar 10 poin masih bisa kebetulan.
- E2 memakai karakter level 1. Kenaikan besar di E2 kemungkinan besar dari Bram yang sekarang bergerak 6 tile dan bisa lewat; efek masing-masing perubahan tidak diukur terpisah.
- Rogue dan Monk masih jauh di bawah 55%. Perlu tiket balance.
- Rogue E3 bot fitur (18%) diulang dengan 300 combat: 27%. Hide jarang tersedia (32 kali di 600 combat).
