# LAPORAN T-006a: teks bonus Elf + layar Credits

**ID:** T-006a | **Akun:** DEV-2 | **Tanggal:** 24 Des 2026 | **Commit basis:** a3c1514
**File diubah:** `scripts/main/character_select.gd`, `scripts/main/main_menu.gd`
**File baru:** `scripts/main/credits.gd` (+ `.uid`), `scenes/ui/credits.tscn`
**Commit:** belum; pesan usulan: `[DEV-2][T-006a] teks bonus Elf dan layar Credits`
**Hasil tes user:** belum

## Perubahan
- Bonus Elf sekarang tertulis "+1 Attack" saja.
- Menu utama punya tombol CREDITS. Layarnya menampilkan atribusi SRD 5.1 dan 5.2.1; BACK dan Back Android kembali ke menu.
- Teks atribusi disalin dari `docs/SRD_ATTRIBUTION.txt` ke `credits.gd`, karena `.txt` tidak ikut APK dengan `export_presets.cfg` saat ini. Kalau docs berubah, `credits.gd` ikut diubah.

## Tes AI (Godot 4.8, Linux, 1280x720)
- Menu > CREDITS > Back: kembali ke menu.
- Teks Elf benar dan daftar trait tidak terpotong.
- Tes regresi: 36 tes, 151 pemeriksaan, Gagal: 0.
- Belum diuji di HP.

## Checklist tes user
- [ ] Menu utama: tombol CREDITS tampil, tidak terpotong
- [ ] CREDITS: dua paragraf (5.1 dan 5.2.1) terbaca
- [ ] BACK di layar dan Back Android kembali ke menu
- [ ] Back di menu utama masih menutup game
- [ ] Character select: Elf hanya "+1 Attack", RANGE 1 untuk Fighter

## Keputusan baru
Tidak ada dari user.

## Sisa / risiko
- Teks atribusi belum saya cocokkan ulang dengan halaman resmi SRD (catatan di file docs menyarankan itu sebelum playtest publik).
- DEV-5 (T-006b): build APK setelah T-006a di-push supaya Credits ikut.
