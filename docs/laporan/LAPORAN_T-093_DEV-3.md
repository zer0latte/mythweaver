# LAPORAN T-093: scene menyalakan lentera

**ID:** T-093 | **Akun:** DEV-3 | **Tanggal:** 25 Des 2026 | **Commit basis:** 178b9e5
**File diubah:** `scripts/data/adventure_database.gd`
**Commit:** "[DEV-3][T-093] scene menyalakan lentera" (dikirim sebagai patch, belum di-push)
**Hasil tes user:** belum

## Isi
- Scene baru **`S5B`** (narration, `LIGHT_01`): E3 -> S5B -> S6. ID lama tidak berubah.
- `END_01` diganti sesuai tiket.
- `prologue.gd` tidak disentuh.

## Tes AI (Godot 4.8 headless)
- `run_stat_tests.gd`: 12 tes, Gagal: 0.
- `run_tests.gd`: 65 tes, **Gagal: 1** (`test_56_alur_s2_sampai_s6`): daftar urutan scene di tes belum memuat S5B.
- Di salinan uji, dengan perbaikan di bawah: Gagal: 0. **Kriteria "Gagal 0" baru terpenuhi setelah tes diperbarui.**

## Untuk DEV-4
`tests/run_tests.gd` sekitar baris 1139:
```gdscript
	check(visited == ["S2", "S3", "E1", "S4", "E2", "S5", "E3", "S5B", "S6"], "urutan scene %s" % [visited])
```

## Untuk DEV-2 (T-094)
- ID scene lentera: `S5B` -> `illustration_ashford_05_lantern_lit`.
- Sampai T-094 masuk, S5B tampil tanpa gambar.
- `ILLUSTRATIONS["S6"]` masih `04_ending`, padahal file yang ada `06_ending`.

## Sisa
`docs/ALUR_ADVENTURE_TUTORIAL.md` belum memuat S5B, `LIGHT_01`, dan teks baru `END_01`.
