# LAPORAN T-033: layar buat karakter

**ID:** T-033 | **Akun:** DEV-5 (ambil alih dari DEV-2, keputusan Director) | **Tanggal:** 24 Des 2026 | **Commit basis:** b897607
**File diubah:** `scripts/main/character_select.gd` | **Commit:** belum; pesan usulan: `[DEV-5][T-033] layar buat karakter`
**Hasil tes user:** belum

## Isi
- Race -> Class -> Ability Score -> Identity -> Summary sesuai T-032; disimpan lewat `GameManager.set_character()`.
- Carousel race/class (ketuk dan geser), Half-Elf, Dragonborn, skill, Expertise, 3 metode ability, nama, gender, potret, token.
- Pilihan bertahan saat kembali dari prologue.
- Potret terpasang: Human Male (fighter, wizard), Human Female (ranger). Race lain memakai siluet; emblem memakai inisial.

## Tes AI (Godot 4.8, Linux)
- Skrip sementara: 108 kombinasi race x class sampai Summary dan `set_character`, batas lempar ulang, nama tidak sah, konfirmasi BACK. Gagal: 0. Skrip memanggil fungsi langsung, bukan mengetuk tombol.
- Tampilan 1280x720 dirender di layar virtual dan dilihat.
- **Belum diuji:** sentuhan/geser, keyboard Android, notch, kembali dari prologue.

## Masalah di luar tiket (untuk DEV-4, T-044)
- `tests/run_tests.gd` di HEAD b897607 tanpa perubahan saya TIDAK stabil: tiga kali jalan menghasilkan 48, 44, dan 39 pemeriksaan gagal.
- Dugaan (belum dibuktikan): urutan initiative acak dari T-025b membuat musuh kadang jalan dulu, sedangkan tes mengira pemain duluan.

## Checklist tes user (HP)
- [ ] 5 langkah maju/mundur tanpa kehilangan pilihan; tombol back Android sama
- [ ] Carousel bisa digeser dan diketuk
- [ ] Keyboard tidak menutup kolom nama
- [ ] Tidak ada teks/tombol terpotong
- [ ] BEGIN ADVENTURE -> prologue -> combat; HP/AC sama dengan Summary

## Catatan
- Gender tiga potret lama ditentukan dari tampilan gambar; perlu dikonfirmasi GPT-1.
- Daftar potret sementara ada di `character_select.gd`; sebaiknya pindah ke `scripts/data/` (DEV-3).
- Teks sudah lewat `tr()`, belum ada file terjemahan.
