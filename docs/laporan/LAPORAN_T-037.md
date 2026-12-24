# LAPORAN T-037: token Goblin dan Skeleton

**ID:** T-037 | **Akun:** DEV-1 | **Tanggal:** 24 Des 2026 | **Commit basis:** cab8414
**File diubah:** `scripts/main/main.gd`, `assets/art/enemies/*.png.import` | **Commit:** belum | **Hasil tes user:** belum

## Perubahan
- Token musuh memakai gambar T-028, dipotong bulat lewat kode (file gambar tidak diubah), difokuskan ke kepala, dengan bayangan dan cincin merah.
- Gambar dipilih dari nama id (`goblin_*` / `skeleton_*`), bukan jarak serang.
- Mipmap diaktifkan pada kedua gambar agar tajam saat dikecilkan.
- Gambar placeholder lama musuh dihapus. Token pemain tidak diubah.

## Tes AI (Godot 4.8 headless, Linux)
- `run_stat_tests.gd`: 5.704 pemeriksaan, Gagal: 0.
- `run_tests.gd`: masih gagal sejak T-025a (menunggu T-039). Dengan seed dadu tetap, daftar kegagalan sebelum dan sesudah T-037 sama persis (21).
- Screenshot desktop (xvfb, software renderer): kedua token tampil bulat. Belum diuji di HP.

## Checklist tes user
- [ ] Buka project di editor, tunggu import selesai, tidak ada error
- [ ] F5: Goblin dan Skeleton tampil sebagai potret bulat
- [ ] Zoom in dan out: tidak pecah atau berbintik
- [ ] Cincin kuning (terpilih) dan merah (konfirmasi serang) masih terlihat jelas
- [ ] HP: token terbaca dan tap akurat (selesai tiket bila tampil bulat di HP)

## Catatan
- `LAPORAN_T-028` tidak ada di repo; acuan yang dipakai `docs/ASSET_LEDGER_T-028.md`.

## Sisa / risiko
- GPT-1: entri T-028 perlu digabung ke `docs/ASSET_LEDGER.md`. Ledger mencatat prompt Skeleton hanya rekonstruksi.
- GPT-1: latar gambar gelap; di peta gelap, pemisah token dengan latar hanya cincin merah.
- Goblin Archer / Goblin Boss dan Skeleton Warrior nanti memakai gambar yang sama sampai ada art sendiri.
- DEV-5: `assets/art/references/master_style.png` ikut masuk APK (tidak ada di `exclude_filter`).
