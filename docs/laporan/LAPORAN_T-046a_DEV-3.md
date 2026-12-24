# LAPORAN T-046a: dex_mod di player_data

**ID:** T-046a | **Akun:** DEV-3 | **Tanggal:** 24 Des 2026 | **Commit basis:** 878a436
**File diubah:** `scripts/systems/game_manager.gd` | **Commit:** belum | **Hasil tes user:** belum

## Perubahan
1. `update_character_data()`: `"dex_mod": stats["modifiers"]["dex"]` di `player_data`.
2. `get_player_data()`: `dex_mod` dihitung ulang dari `abilities.dex` terbaru (dibutuhkan tes T-044).

`main.gd` sudah membaca `dex_mod`, jadi initiative kini memakai DEX pilihan pemain tanpa perubahan di sana.

## Tes AI (Godot 4.8 headless)
- `run_tests.gd`: 50 tes, 882 pemeriksaan, Gagal: 0.
- `run_stat_tests.gd`: 12 tes, Gagal: 0.
- `run_known_bugs.gd`: bagian `dex_mod` LOLOS; Gagal: 1 (expertise, T-046b milik DEV-2).

## Checklist tes user
- [ ] `run_tests.gd`: Gagal: 0
- [ ] `run_known_bugs.gd`: Gagal: 1 (hanya expertise, bila T-046b belum masuk)
- [ ] Commit, saran pesan: `[DEV-3][T-046a] dex_mod di player_data`

## Untuk DEV-2 / DEV-4
Setelah T-046b, pindahkan kedua cek dari `run_known_bugs.gd` ke `run_tests.gd`.
