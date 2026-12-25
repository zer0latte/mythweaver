# LAPORAN T-087: fondasi alur adventure + level 2

**ID:** T-087 | **Akun:** DEV-3 | **Tanggal:** 25 Des 2026 | **Commit basis:** f25678e
**File diubah:** `scripts/systems/game_manager.gd`
**Commit:** "[DEV-3][T-087] fondasi alur adventure dan level 2" (dikirim sebagai patch, belum di-push)
**Hasil tes user:** belum

## Isi
- `adventure_scene_id`, `player_first`, `long_rest()`, `level_up_to(level)`.
- `player_data`: `spell_slots`, `spell_slots_max` (slot spell level 1).
- Level 2: HP naik nilai tetap hit die + mod CON + bonus race. Slot: full caster 2 > 3, Paladin/Ranger 0 > 2, Warlock 1 > 2.
- Fitur class lain ditunda, termasuk Unarmored Movement Monk.
- `start_new_adventure()` dan `reset_game()` mereset id, player_first, dan level.

## Untuk DEV-1 (T-072) dan DEV-2 (T-073)
- Isi `adventure_scene_id` **sesudah** `start_new_adventure()`, karena fungsi itu mengosongkannya.
- `player_first` direset oleh E2 setelah dipakai.
- Restart combat (`update_character_data()`) mempertahankan level, tetapi HP dan slot kembali penuh.
- Pemakaian slot (mengurangi `spell_slots`) belum ada: T-075.

## Tes AI (Godot 4.8 headless)
- `run_tests.gd`: 55 tes, 900 pemeriksaan, Gagal: 0. `run_stat_tests.gd`: 12 tes, Gagal: 0.
- Skrip sementara: 12 class x Human/Dwarf untuk HP, slot, long rest, reset, dan restart. Tes tetap belum ada (DEV-4).

## Checklist tes user
- [ ] `run_tests.gd`: Gagal: 0
- [ ] `run_stat_tests.gd`: Gagal: 0
- [ ] F5: buat karakter, mainkan combat, Restart, kembali ke menu: berjalan seperti biasa.

## Catatan
Tiket menyebut "Slot level 1" untuk karakter level 2; diterapkan sebagai jumlah slot spell level 1 sesuai tabel SRD 5.1.
