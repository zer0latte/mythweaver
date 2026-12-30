# LAPORAN T-127 (DEV-4): bot keseimbangan, tes T-124/T-125

Basis: commit a645c4a (sesudah T-126). Godot 4.8 stable Linux, headless.

## Hasil tes
- `run_tests.gd`: 81 tes, 1821 pemeriksaan, Gagal 0 (sama di 4 run).
- `run_stat_tests.gd`: 12 tes, 5704 pemeriksaan, Gagal 0.

## Yang diubah (hanya tests/)
- `run_balance.gd`: bot memakai Rage, Unarmed Strike, dan potion; memperhitungkan Sneak Attack, Rage, dan Martial Arts saat memilih sasaran. Argumen baru `potion`, `target`, `gagal`.
- `run_tests.gd`: tes 73-77 (T-124), 78-80 (T-125), 81 (Rage tersimpan, T-126, tambahan kecil di luar permintaan tiket).
- `README.md`: cara pakai argumen baru.

## Peluang menang (%, 100 combat per kotak; * = di bawah 55)
| Class | E2 berhasil | E3 | E2 berhasil + potion | E3 + potion | Tanda |
|---|---|---|---|---|---|
| Barbarian | 71 | 67 | 85 | 80 | |
| Bard | 38* | 55 | 45* | 52* | DI BAWAH 55 |
| Cleric | 62 | 67 | 60 | 61 | |
| Druid | 36* | 46* | 38* | 48* | DI BAWAH 55 |
| Fighter | 62 | 58 | 65 | 58 | |
| Monk | 30* | 24* | 40* | 33* | DI BAWAH 55 |
| Paladin | 44* | 54* | 54* | 49* | DI BAWAH 55 |
| Ranger | 75 | 70 | 64 | 59 | |
| Rogue | 15* | 13* | 22* | 18* | DI BAWAH 55 |
| Sorcerer | 84 | 82 | 78 | 86 | |
| Warlock | 72 | 67 | 62 | 66 | |
| Wizard | 75 | 89 | 78 | 88 | |

## Cara baca
- Ketelitian kira-kira +/-10 poin. Bard dan Paladin (angka dekat 55) belum pasti; jalankan ulang dengan 400 combat sebelum mengubah angka class.
- Turunnya angka saat bawa potion (misalnya Ranger 75 ke 64) bisa berasal dari acak, atau dari aturan bot yang minum (Action) saat HP <= 33% alih-alih menyerang. Belum dipisahkan.
- Bot sederhana, ras Human, standard array. HP penuh di awal E2, padahal di game tidak ada istirahat sesudah E1, jadi angka E2 asli kemungkinan lebih rendah.
- E2 Perception gagal tidak diukur ulang (tidak dinilai).

## Catatan
- Rogue tetap paling lemah walau Sneak Attack sudah ada dan bot mencarinya. Perlu dilihat PM; Monk juga masih jauh di bawah.
- Sesuai LAPORAN T-126: Rage yang dipakai di tengah combat kembali bila game ditutup lalu Continue (sama seperti Second Wind).
