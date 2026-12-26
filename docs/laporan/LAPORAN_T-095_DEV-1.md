# LAPORAN T-095: tambah goblin di E2 dan E3

**ID:** T-095 | **Akun:** DEV-1 | **Tanggal:** 26 Des 2026 | **Commit basis:** commit T-092
**File diubah:** `scripts/data/adventure_database.gd` (hanya daftar `enemies`, izin user), `scripts/main/main.gd` (posisi spawn), laporan ini
**Hasil tes user:** belum
**Commit:** "[DEV-1][T-095] tambah goblin di E2 dan E3" (branch `dev1/t-092-t-095`)

## Isi
- E2: +1 `goblin_scout` di (12,7).
- E3: +1 `goblin_archer` di (14,3). Token memakai goblin scout karena `token_goblin_archer_01.png` belum ada.

## Tes AI (Godot 4.8 headless, Linux)
- `run_tests.gd`: **Gagal: 1** (`test_56`): jumlah musuh E1-E3 sekarang [1, 3, 2], tes masih mengharapkan [1, 2, 1].
- Salinan sementara tes dengan angka baru: Gagal: 0.
- `run_stat_tests.gd`: Gagal: 0.
- Balance (menang/kalah) belum dites.

## Untuk PM / departemen lain
- DEV-4: ubah angka di `test_56` menjadi [1, 3, 2].
- PM: handoff v67 memberi T-095 ke DEV-3 dan menunda goblin E2; user meminta DEV-1 mengerjakan keduanya.
- Saat token archer masuk: daftarkan kunci `goblin_archer` di `ENEMY_TOKENS` (tidak otomatis terpakai).
- `goblin_archer` belum masuk `NIMBLE_ESCAPE_IDS`.
