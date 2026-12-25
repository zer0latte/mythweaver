# LAPORAN T-061 + T-060: potret baru dan credits tim

**ID:** T-061, T-060 | **Akun:** DEV-2 | **Tanggal:** 25 Des 2026 | **Commit basis:** b1a6dcc
**Commit:** dua patch, belum di-push | **Hasil tes user:** belum

## Perubahan
- **T-061** (`character_select.gd`): 4 potret lama diganti 7 potret gaya baru.
  - Human: fighter M (v02_uji), wizard M, ranger F, bard F.
  - Elf: wizard F, cleric F, rogue M.
  - Posisi wajah token disetel per potret.
- **T-060** (`credits.gd`): blok "DEVELOPMENT TEAM", Director: Shir0latte, di atas atribusi SRD.

## Tes AI (Godot 4.8, Linux, 1280x720)
- Ketujuh file termuat; token berpusat di wajah (cek gambar).
- Layar Identity (Elf) dan Credits dicek lewat screenshot.
- `run_tests.gd`: 55 tes, Gagal: 0. `run_stat_tests.gd`: Gagal: 0.
- Belum diuji di HP.

## Checklist tes user
- [ ] Human dan Elf: potret M/F tampil, panah mengganti pilihan
- [ ] Token di Summary menampilkan wajah
- [ ] Ras lain tetap siluet
- [ ] CREDITS: nama Director dan dua paragraf SRD terbaca; BACK jalan

## Keputusan baru
Tidak ada dari user.

## Sisa / risiko
- Baris peran AI di credits adalah susunan DEV-2; mohon disetujui director.
- Kredit musik belum dicantumkan (di luar tiket). Cek ledger audio: lisensi CC BY wajib kredit.
- Fighter memakai file berakhiran `_uji`.
- 3 potret berukuran 1024x1536 (2,5-2,9 MB per file): bisa dikecilkan ke 512x768 (pemilik art).
- Potret lama masih ada di repo dan ikut APK; bisa dihapus lewat tiket art.
- `ASSET_LEDGER.md` belum memuat potret baru (T-064).
