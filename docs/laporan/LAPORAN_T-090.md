# LAPORAN T-090: daftarkan 2 potret

**ID:** T-090 | **Akun:** DEV-2 | **Tanggal:** 25 Des 2026 | **Commit basis:** b2a76f1
**File diubah:** `scripts/main/character_select.gd` | **Commit:** patch `[DEV-2][T-090]`, belum di-push
**Hasil tes user:** belum

## Perubahan
- Ditambahkan `ranger_half_elf_male_01` (Half-Elf, M, face_center 0.57/0.22) dan `wizard_gnome_female_01` (Gnome, F, 0.55/0.28).

## Tes AI (Godot 4.8, Linux, 1280x720)
- 16 potret termuat; semua 9 ras punya potret contoh.
- Token kedua potret berpusat di wajah (screenshot).
- `run_tests.gd`: 55 tes, Gagal: 0. `run_stat_tests.gd`: Gagal: 0.
- Belum diuji di HP.

## Checklist tes user
- [ ] Layar Race: tidak ada "?"
- [ ] Half-Elf Male dan Gnome Female: token di Summary tepat di wajah

## Sisa / risiko
- `.import` kedua potret sudah ter-commit di basis ini; catatan handoff soal itu bisa dihapus.
- T-052 menunggu T-090 dites dan di-push.
