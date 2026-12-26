# LAPORAN T-099: daftarkan 12 potret + fallback

**ID:** T-099 | **Akun:** DEV-2 | **Tanggal:** 27 Des 2026 | **Commit basis:** b51b482
**File diubah:** `scripts/main/character_select.gd` | **Commit:** `1381f84`, belum di-push
**Hasil tes user:** belum

## Perubahan
- 12 potret didaftarkan dengan `face_center` dari tiket.
- Layar Identity memakai potret class + ras + gender; kalau tidak ada, potret ras + gender dari class lain.
- Potret terpilih ikut diperbarui saat class atau ras diganti.

## Tes AI (Godot 4.8, Linux, 1280x720)
- 12 file ada; crop token mengenai wajah.
- Fallback Human Barbarian male: 2 potret ditawarkan.
- `run_tests.gd`: 65 tes, Gagal: 1 (`test_56`, ditangani T-098). Tidak bertambah.
- Belum diuji di HP.

## Checklist tes user
- [ ] Token di wajah untuk potret baru
- [ ] Fallback tampil (misal Human Barbarian)
- [ ] Ganti class/ras: potret di Summary ikut sesuai

## Catatan untuk PM
- Muka `fighter_half_orc_male` terlihat feminin.
- 17 potret di folder belum terdaftar (di luar tiket).
- File `.import` potret belum ada di repo.
- T-096 (DEV-1) menunggu T-099 di-push.
