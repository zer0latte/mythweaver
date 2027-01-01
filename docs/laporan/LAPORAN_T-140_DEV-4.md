# LAPORAN T-140 (DEV-4): bot fitur level 2, balance Rogue dan Monk

Basis: commit cb5ee2f (sesudah T-134 dan T-137). Tabel E2 diukur di ec54b41, E3 diukur ulang di cb5ee2f. Godot 4.8 stable Linux, headless.

## Hasil tes
- run_tests: 81 tes / 1821 pemeriksaan, Gagal 0.
- run_stat_tests: 12 tes / 5704 pemeriksaan, Gagal 0.

## Yang diubah (hanya tests/)
- run_balance.gd: bot memakai Reckless Attack, Action Surge, Preserve Life, Wild Shape, Font of Magic, Flurry, Patient Defense, Ki Dash, Cunning Dash/Disengage, dan Hide. Divine Smite otomatis dari game. Peluang kena memperhitungkan advantage. Argumen baru `duluan` dan `e3`.
- README.md: argumen baru.

## Peluang menang (300 combat per kotak, kira-kira +/-6 poin)
| Kotak | Rogue | Rogue + 1 potion | Monk | Monk + 1 potion |
|---|---|---|---|---|
| E2 Perception berhasil | 27 | 38 | 44 | 49 |
| E2 Perception gagal | 24 | 24 | 44 | 44 |
| E3 | 30 | 29 | 49 | 55 |

Macet: 0. SCRIPT ERROR: 0.

## Bacaan
- Rogue jauh di bawah 55% di semua kotak; 1 potion awal tidak cukup.
- Monk E3 ada di sekitar batas 55%: tanpa potion 49 (sebelumnya 54 di ec54b41, selisih masih dalam acak), dengan potion 55. E2 masih di bawah.
- Usul: Rogue perlu perubahan angka atau encounter, bukan cuma potion. Keputusan PM/director.

## Batasan
- Opsi potion cenderung optimistis: tiap kotak disimulasikan terpisah dengan 1 potion utuh, padahal di game 1 potion awal hanya bisa diminum sekali sepanjang E1-E3. E1 tidak disimulasikan.
- HP penuh di awal tiap kotak. Ras Human, standard array. Bot sederhana, bukan playtest.
- E2 level 1, fitur level 2 hanya berpengaruh di E3.
- Cunning Disengage tidak pernah terpakai di run Rogue.
- Class lain hanya uji jalan 20 combat (E2 berhasil dan E3); tabel 12 class tidak diukur ulang.
