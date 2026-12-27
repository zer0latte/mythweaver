# LAPORAN T-100: potret terbaca otomatis

**ID:** T-100 | **Akun:** DEV-2 | **Tanggal:** 27 Des 2026 | **Commit basis:** 835c14b
**File diubah:** `scripts/main/character_select.gd` (commit dan push oleh director)
**Hasil tes user:** belum

## Perubahan
- Daftar manual diganti pembacaan nama file `portrait_<class>_<ras>_<gender>_NN.png`.
- `face_center` standar (0.54, 0.21) + 15 pengecualian.
- portrait_id lama dipertahankan; potret lain memakai nama file.
- `CharacterSelect.PORTRAITS` tetap ada, jadi `main.gd` tidak perlu diubah.

## Tes AI (Godot 4.8, Linux)
- 46 potret terbaca; semua crop token dicek lewat screenshot.
- `run_tests.gd`: 65 tes, Gagal: 0.
- Build Android/Windows belum diuji.

## Checklist tes user
- [ ] Potret baru muncul di layar Identity (misal Cleric Gnome)
- [ ] Wajah pas di token (Summary dan combat)
- [ ] Panah ganti potret jalan bila ada lebih dari satu

## Catatan
- Potret baru cukup ditaruh di `assets/art/characters/` dengan pola nama itu; commit juga file `.import`-nya.
- Urutan daftar sekarang menurut nama file, jadi potret contoh di layar Race bisa berbeda.
