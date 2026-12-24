# LAPORAN T-018: musuh baru + atribusi SRD 5.2.1

**ID:** T-018 | **Akun:** DEV-3 | **Tanggal:** 24 Des 2026 | **Commit basis:** fc5e87a
**File diubah:** `scripts/data/enemy_database.gd`, `docs/SRD_ATTRIBUTION.txt`
**Commit:** belum | **Hasil tes user:** belum

## Isi
| Kunci | HP | Attack | Defense | AC | Range | Movement | Sumber |
|---|---|---|---|---|---|---|---|
| goblin_archer | 12 | 4 | 1 | 13 | 4 | 3 | SRD 5.1 Goblin |
| skeleton_warrior | 13 | 4 | 1 | 13 | 1 | 3 | SRD 5.1 Skeleton |
| goblin_boss | 21 | 6 | 2 | 17 | 1 | 3 | SRD 5.2.1 Goblin Boss (HP, AC) |

Angka mengikuti tabel "Data T-018" (adaptasi game). Belum disambungkan ke combat. Entri lama tidak diubah.

Atribusi SRD 5.2.1 ditambahkan di bawah atribusi 5.1, teksnya dicocokkan dengan halaman Legal Information pada PDF resmi (https://media.dndbeyond.com/compendium-images/srd/5.2/SRD_CC_v5.2.1.pdf).

## Tes AI (Godot 4.8 headless, Linux)
- `tests/run_tests.gd`: 29 tes, 117 pemeriksaan, Gagal: 0.
- Lima entri database termuat dan terbaca.

## Checklist tes user
- [ ] Tes otomatis: `Gagal: 0`
- [ ] F5: combat berjalan seperti biasa
- [ ] Commit, saran pesan: `[DEV-3][T-018] tambah 3 musuh dan atribusi SRD 5.2.1`

## Keputusan baru
Tidak ada.

## Sisa / risiko
- T-006: layar Credits perlu menampilkan kedua paragraf atribusi (5.1 dan 5.2.1).
- Komentar di atas `enemy_database.gd` masih menyebut "BELUM disambungkan ke combat", padahal sejak T-017 Goblin sudah diambil dari database. Tidak diubah (di luar tiket).
- "Catatan untuk developer" di `SRD_ATTRIBUTION.txt` masih hanya menyebut 5.1. Tidak diubah.
