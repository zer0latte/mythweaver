# PROMPT HEMAT TOKEN

## Claude (DEV)
```
[KODE] tiket [ID]. git pull. Baca docs/HANDOFF.md + bagian [ID] di docs/TIKET_PAKET_H.md, lalu hanya file di tiket
(cari fungsi terkait, jangan baca seluruh file). Jawab ringkas: patch, checklist tes, LAPORAN maks 10 baris.
```
- Satu tiket = satu chat baru. Jangan tempel handoff atau isi file kalau akun bisa membaca repo.
- Error: tempel 20 baris terakhir saja, atau screenshot yang dipotong.

## GPT (art): pesan pertama di chat baru, lampirkan 1 referensi
```
Style: match the attached image only (bold ink outlines, cel shading, saturated, very dark plain background,
dark medieval fantasy). Original character. Portrait 2:3, waist-up, face in upper third, no text, no watermark.
Name each file portrait_[class]_[race]_[gender]_01.png (use half_orc, half_elf). One image per message.
Character: [gender] [race] [class], [age], [hair], [expression], [outfit], [item/pose].
```
Gambar berikutnya cukup: `Next. Character: ...` (tulis semua ciri, jangan "recreate: change to ...").
- Ganti chat tiap 8-10 gambar. Tidak perlu minta 512x768; pengecilan dikerjakan saat impor.
