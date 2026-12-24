# LAPORAN T-004b: tombol BONUS ACTION dari data

**ID:** T-004b | **Akun:** DEV-2 | **Tanggal:** 24 Des 2026 | **Commit basis:** a0e6f36
**File diubah:** `scripts/main/combat_hud.gd` | **Commit:** belum; pesan usulan: `[DEV-2][T-004b] tombol BONUS ACTION dari data`
**Hasil tes user:** belum

## Perubahan
- Tombol BONUS ACTION dibuat dari `bonus_actions`; menekannya mengirim `ability:<id>`.
- Aksi nonaktif berwarna abu-abu, alasannya tertulis di tombol (terlihat tanpa hover).
- Daftar kosong: tetap "No bonus actions available."
- Judul kartu musuh tanpa awalan "ENEMY:" supaya satu baris.

## Tes AI (Godot 4.8, Linux, 1280x720)
- Fighter: nonaktif saat HP penuh; HP 3 -> 12 setelah dipakai; sesudahnya "Already used this combat".
- Wizard: tidak ada tombol, pesan kosong tampil.
- Lima nama musuh: judul satu baris.
- Tes regresi: 29 tes, 117 pemeriksaan, Gagal: 0.
- Belum diuji di HP.

## Checklist tes user
- [ ] HP penuh: Second Wind abu-abu ("HP is full")
- [ ] Setelah terluka: ditekan, HP naik, angka hijau muncul, submenu tertutup
- [ ] Sesudahnya masih bisa menyerang dan bergerak
- [ ] Tidak bisa dipakai dua kali; RESTART membuatnya tersedia lagi
- [ ] Wizard: tidak ada Second Wind
- [ ] Ketuk kartu Skeleton Archer: judul satu baris
- [ ] HP: tombol mudah ditekan, panel tidak terpotong

## Keputusan baru
Tidak ada dari user.

## Sisa / risiko
- "Second Wind nonaktif saat HP penuh" (pilihan DEV-1 di T-004a) masih menunggu persetujuan user.
- DEV-4 (T-020): tes dan review Second Wind.
