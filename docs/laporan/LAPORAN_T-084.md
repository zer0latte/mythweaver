# LAPORAN T-084: 7 potret baru + latar

**ID:** T-084 | **Akun:** DEV-2 | **Tanggal:** 25 Des 2026 | **Commit basis:** 1b372a8
**File diubah:** `scripts/main/character_select.gd`, `scripts/main/main_menu.gd`
**Commit:** patch `[DEV-2][T-084]`, belum di-push | **Hasil tes user:** belum

## Perubahan
- 7 potret ditambahkan dengan face_center usulan PM; "id" = nama file tanpa `portrait_`. Id 7 potret lama tidak diubah.
- Layar Race: kalau gender contoh belum punya potret, dipakai gender lain.
- Latar: `background_menu_01` di main menu (gelap 45%), `background_charselect_01` di buat karakter (gelap 72%).

## Tes AI (Godot 4.8, Linux, 1280x720)
- Tujuh ras punya potret contoh; hanya Gnome dan Half-Elf "?".
- Ketujuh token berpusat di wajah (cek screenshot); angka PM dipakai tanpa diubah.
- Main menu, Race, Class, Identity: teks terbaca di screenshot.
- `run_tests.gd`: 55 tes, Gagal: 0. `run_stat_tests.gd`: Gagal: 0.
- Belum diuji di HP.

## Checklist tes user
- [ ] Main menu: latar tampil, tombol dan judul terbaca
- [ ] Race: hanya Gnome dan Half-Elf yang "?"
- [ ] Half-Orc dan Tiefling tampil potret
- [ ] Identity + Summary untuk 7 potret baru: token di wajah
- [ ] Teks di buat karakter terbaca di layar HP (kecerahan sedang)

## Keputusan baru
Tidak ada dari user.

## Sisa / risiko
- Identity: gender yang belum punya potret tetap kotak kosong berlabel (mis. Half-Orc Female).
- Gnome dan Half-Elf menunggu T-088.
- Layar narasi, credits, dan combat tetap memakai latar lama (di luar tiket).
