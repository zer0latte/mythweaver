# LAPORAN T-109 (DEV-4): tes alur, senjata, keseimbangan E2/E3

Basis: commit 99629d4. Godot 4.8 stable Linux, headless.

## Hasil
- `run_tests.gd`: 72 tes, 1772 pemeriksaan, Gagal 0 (sama di 3 run).
- `run_stat_tests.gd`: 12 tes, 5704 pemeriksaan, Gagal 0.

## Yang diubah (hanya tests/)
- Tes baru 66-72: Continue di tiap titik simpan, save hilang sesudah ending, Persuasion berhasil/gagal, kalah + RETRY di E1-E3, senjata tiap class, cantrip serang tiap class, menu -> buat karakter -> prolog.
- Perception berhasil/gagal (test_57) dan alur S2-ending (test_56) sudah ada sebelumnya.
- Tes sekarang memakai `savegame_test.dat`. Sebelumnya memakai save asli, jadi menjalankan tes bisa menimpa atau menghapus save pemain.
- `run_balance.gd` baru; README ditambah cara pakainya.

## Kenapa jumlah pemeriksaan berubah (1680-1688)
`test_57_skill_check_s4` mengulang lemparan sampai berhasil DAN gagal sama-sama muncul, dengan 4 pemeriksaan per ulangan. Jumlah ulangan acak, jadi totalnya 1680 + 4 x (ulangan - 2), dan bisa juga di atas 1688. Sudah diperbaiki: diperiksa sekali sesudah loop.

## Peluang menang per class (%, 100 combat per kotak)
| Class | E2 Perception berhasil | E2 Perception gagal | E3 |
|---|---|---|---|
| Barbarian | 41 | 27 | 38 |
| Bard | 53 | 20 | 44 |
| Cleric | 62 | 9 | 57 |
| Druid | 30 | 12 | 51 |
| Fighter | 68 | 43 | 50 |
| Monk | 27 | 9 | 16 |
| Paladin | 40 | 34 | 58 |
| Ranger | 67 | 16 | 64 |
| Rogue | 16 | 11 | 13 |
| Sorcerer | 75 | 9 | 94 |
| Warlock | 63 | 12 | 72 |
| Wizard | 71 | 12 | 87 |

Cara baca:
- Pemain digantikan bot sederhana, ras Human, skor standard array. Pemain asli yang jago bisa lebih tinggi; pakai terutama untuk membandingkan class.
- Ketelitian kira-kira +/-10 poin.
- E2 disimulasikan dengan HP penuh dan Second Wind utuh. Di game tidak ada istirahat antara E1 dan E2, jadi peluang E2 asli kemungkinan LEBIH RENDAH.

## Penilaian (asumsi target "menantang tapi bisa menang" = 50-80%)
- E2 Perception gagal: semua class di bawah target (9-43%). Terlalu berat.
- Rogue dan Monk: di bawah target di semua kotak.
- Barbarian: di bawah target di semua kotak.
- Sorcerer (94) dan Wizard (87): E3 terlalu mudah, padahal Sorcerer 9 di E2 gagal.

## Temuan di luar tests/ (tidak diperbaiki)
1. Potion of Healing tidak bisa dipakai. `use_potion()` ada di game_manager.gd, tapi main.gd tidak punya tombol/perintahnya, jadi hadiah Persuasion tidak berguna. (DEV-1 / DEV-2)
2. Hasil dadu bisa diulang lewat Continue. Save dibuat saat scene S3P dan S4 dibuka, sebelum melempar: keluar lalu Continue = lempar ulang. (DEV-2)
3. Sneak Attack, Rage, dan Martial Arts tidak ditemukan di main.gd. Kemungkinan besar ini sebab Rogue, Barbarian, dan Monk lemah. (DEV-1 / DEV-3)

## Usulan
- Kerjakan nomor 1 dan 3 dulu, lalu jalankan ulang `run_balance.gd`.
- E2 gagal: coba kurangi satu Goblin Scout atau jauhkan posisinya.

## Belum dicakup
Tampilan, suara, sentuhan, dan tombol Back di HP (pakai CHECKLIST_REGRESI.md). Ras selain Human tidak disimulasikan.
