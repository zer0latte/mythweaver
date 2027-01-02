# LAPORAN T-146 (DEV-4): potion dan Goodberry sebagai Bonus Action di bot balance

Basis: commit b516c67. Godot 4.8 stable Linux, headless.

## Hasil tes
- run_tests: 81 tes / 1821 pemeriksaan, Gagal 0.
- run_stat_tests: 12 tes / 5704 pemeriksaan, Gagal 0.

## Yang diubah (hanya tests/)
- run_balance.gd: potion jadi Bonus Action (diminum saat HP <= 50% bila Bonus Action belum terpakai); argumen baru `berry` (10 x 1 HP, dimakan di akhir giliran bila Bonus Action kosong).
- README.md: argumen `berry`.

## Peluang menang, bekal potion (%, 200 combat per kotak, kira-kira +/-7 poin)
| Class | E2 Perception berhasil | E3 |
|---|---|---|
| Barbarian | 80 | 83 |
| Bard | 60 | 59 |
| Cleric | 82 | 65 |
| Druid | 60 | 67 |
| Fighter | 72 | 77 |
| Monk | 60 | 58 |
| Paladin | 67 | 85 |
| Ranger | 84 | 86 |
| Rogue | 44 (di bawah 55) | 45 (di bawah 55) |
| Sorcerer | 94 | 95 |
| Warlock | 81 | 71 |
| Wizard | 93 | 92 |

Macet: 0. SCRIPT ERROR: 0.

## Bacaan
- Di bawah 55%: hanya Rogue.
- Lolos tipis (dalam rentang acak): Monk, Bard.
- Sorcerer dan Wizard menang 92-95%: mungkin terlalu mudah.

## Batasan
- Tiap kotak disimulasikan terpisah dengan 1 potion utuh; di game 1 potion untuk E1-E3, jadi angka cenderung optimistis. E1 tidak disimulasikan.
- HP penuh di awal tiap kotak. Ras Human, standard array. Bot sederhana, bukan playtest.
- Bekal berry hanya diuji jalan (8 combat), belum diukur.
- Perbandingan dengan tabel lama tidak murni: kode game dan aturan minum bot sama-sama berubah.
