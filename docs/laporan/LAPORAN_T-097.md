# LAPORAN T-097: chip NPC pembantu

**ID:** T-097 | **Akun:** DEV-2 | **Tanggal:** 27 Des 2026 | **Commit basis:** b51b482
**File diubah:** `scripts/main/combat_hud.gd` | **Commit:** `d8d796f`, belum di-push
**Hasil tes user:** belum

## Perubahan
- `update_turn_chips`: side `player` biru, `ally` hijau, `enemy` merah.

## Tes AI (Godot 4.8 headless, Linux)
- `run_tests.gd`: 65 tes, Gagal: 1 (`test_56`, ditangani T-098).
- Warna chip belum dilihat langsung di combat.

## Checklist tes user
- [ ] Chip Maren/prajurit hijau
- [ ] Chip pemain tetap biru, musuh tetap merah
