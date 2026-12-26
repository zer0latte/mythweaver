# LAPORAN T-093: scene menyalakan lentera (revisi naskah)

**ID:** T-093 | **Akun:** DEV-3 | **Tanggal:** 26 Des 2026 | **Commit basis:** a976299
**File diubah:** `scripts/data/adventure_database.gd`, `tests/run_tests.gd` (hanya urutan scene, diizinkan), laporan ini
**Hasil tes user:** belum
**Commit:** "[DEV-3][T-093] naskah api unggun dan lentera, urutan tes S5B" (belum di-push)

## Isi
- S5B dan E3 -> S5B sudah ada sejak 88af937.
- S5 memakai `CAMP_01` s.d. `CAMP_04`.
- Teks baru/diubah: `CAMP_01`-`CAMP_04`, `ALLY_MAREN`, `LIGHT_01`. `END_01` sudah sesuai.
- Daftar `enemies` tidak diubah.
- Tes urutan scene memuat S5B.

## Tes AI (Godot 4.8 headless, Linux)
- `run_tests.gd`: 65 tes, 938 pemeriksaan, Gagal: 0.

## Sisa/risiko
- `SPEAKER_PORTRAITS` di `prologue.gd` belum punya "Soldier": `CAMP_03` tampil tanpa potret (DEV-2).
- `docs/ALUR_ADVENTURE_TUTORIAL.md` belum disesuaikan dengan naskah baru.
