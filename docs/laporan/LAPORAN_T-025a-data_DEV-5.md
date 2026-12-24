# LAPORAN T-025a-data: angka SRD musuh

**ID:** T-025a-data | **Akun:** DEV-5 (cadangan DEV-3) | **Tanggal:** 24 Des 2026 | **Commit basis:** 1f2f4f4
**File diubah:** `scripts/data/enemy_database.gd` | **Commit:** belum; pesan usulan: `[DEV-5][T-025a-data] attack_bonus, damage, dex_mod musuh`
**Hasil tes user:** belum

## Isi
| id | attack_bonus | damage | dex_mod | Acuan |
|---|---|---|---|---|
| goblin_scout | 4 | 1d6+2 | 2 | SRD 5.1 Goblin, Scimitar |
| goblin_archer | 4 | 1d6+2 | 2 | SRD 5.1 Goblin, Shortbow |
| skeleton_warrior | 4 | 1d6+2 | 2 | SRD 5.1 Skeleton, Shortsword |
| skeleton_archer | 4 | 1d6+2 | 2 | SRD 5.1 Skeleton, Shortbow |
| goblin_boss | 4 | 1d6+2 | 2 | SRD 5.2.1 Goblin Boss |

Kunci lama tidak diubah. `damage` berupa string "NdX+M" (notasi T-027).

## Verifikasi
Pembanding: dataset 5e-bits/5e-database (2014 dan 2024), **bukan PDF resmi**.
- Perbandingan otomatis: 5 musuh, nilai lama sama, masing-masing bertambah 3 kunci.
- `tests/run_tests.gd` (Godot 4.8 headless): Gagal: 0.

## Checklist tes user
- [ ] Tes otomatis: `Gagal: 0`
- [ ] F5: combat berjalan seperti sebelumnya

## Untuk DEV-1 (T-025a)
- `damage` perlu diurai oleh `dice.gd`.
- `attack` / `defense` masih ada; hapus saat combat sudah pindah.

## Keputusan yang perlu diambil (PM/user)
- HP/AC musuh belum SRD: Goblin SRD 5.1 HP 7, AC 15 (game: 12, 13). Skeleton sudah sama (13, 13). Tidak diubah.
- Goblin Boss: `attack` lama 6, SRD +4.
- Belum dimodelkan untuk Goblin Boss: Multiattack (2 serangan), +1d4 saat advantage, Redirect Attack.
