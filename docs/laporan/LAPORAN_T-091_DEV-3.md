# LAPORAN T-091: data NPC pembantu

**ID:** T-091 | **Akun:** DEV-3 | **Tanggal:** 25 Des 2026 | **Commit basis:** d1ef032
**File:** `scripts/data/ally_database.gd` (baru), `scripts/data/adventure_database.gd`
**Commit:** "[DEV-3][T-091] data NPC pembantu" (dikirim sebagai patch, belum di-push)
**Hasil tes user:** belum

## Isi
- `ALLY_DATABASE`: `warden_maren` dan `keep_soldier`, angka sesuai tiket.
- E2: `allies ["keep_soldier"]`, `lines ["ALLY_SOLDIER"]`.
- E3: `allies ["warden_maren"]`, `ALLY_MAREN` sesudah `BOSS_01`.

## Tes AI (Godot 4.8 headless)
- `run_tests.gd`: 65 tes, 936 pemeriksaan, Gagal: 0. `run_stat_tests.gd`: 12 tes, Gagal: 0.
- Skrip sementara: data ally dan baris dialog terbaca.

## Checklist tes user
- [ ] `run_tests.gd` dan `run_stat_tests.gd`: Gagal: 0
- [ ] E2 dan E3: dialog ally tampil sebelum combat, lalu combat jalan.

## Sisa / risiko
- Ally **belum muncul di peta**: `main.gd` belum membaca `allies`. Sampai itu dikerjakan, dialognya menjanjikan bantuan yang belum ada.
- Posisi awal ally diatur di `main.gd`, bukan di database.
- `ALLY_SOLDIER` dan `ALLY_MAREN` belum ada di `docs/ALUR_ADVENTURE_TUTORIAL.md`.
