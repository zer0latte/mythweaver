# LAPORAN T-096: token pemain dari potret

**ID:** T-096 | **Akun:** DEV-1 | **Tanggal:** 27 Des 2026 | **Commit basis:** 3e8a09d
**File diubah:** `scripts/main/main.gd`, laporan ini (`character_select.gd` hanya dibaca)
**Hasil tes user:** belum
**Commit:** "[DEV-1][T-096] token pemain dari potret" (branch `dev1/t-096`, belum masuk main)

## Isi
- Token pemain dipotong dari potret terpilih (`portrait_id` + `face_center`), lebar potongan sama dengan layar pilih.
- Ring biru. Tanpa potret: token lama.
- Mipmap dibuat saat load (potret diimpor tanpa mipmap).

## Tes AI (Godot 4.8, Linux)
- `run_tests.gd` dan `run_stat_tests.gd`: Gagal: 0.
- Screenshot: Fighter Human, Cleric Dragonborn, Wizard Gnome, dan tanpa potret.
- Potongan 28 potret dicek lewat lembar kontak: wajah tidak terpotong.

## Catatan
- 29 file `.png.import` potret belum ada di repo (muncul saat import). Tidak di-commit di tiket ini.
