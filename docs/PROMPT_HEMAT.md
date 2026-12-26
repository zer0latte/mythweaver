# PROMPT HEMAT TOKEN

## Claude (format director)
```
Akun: [akun]
Tiket: [nomor_tiket]
Task: [penjelasan task, file yang boleh diubah, kriteria selesai]
Note: kirimkan file output task, director akan lakukan cmd git commit dan push mandiri.
```
- Satu tiket = satu chat baru. Akun membaca repo sendiri; jangan tempel handoff atau isi file.
- Output: zip berisi file lengkap dengan struktur folder project + LAPORAN maks 10 baris + pesan commit.

## GPT (art): pesan pertama di chat baru, lampirkan 1 referensi
```
Style: match the attached image only (bold ink outlines, cel shading, saturated, very dark plain background,
dark medieval fantasy). Original character. Portrait 2:3, waist-up, face in upper third, no text, no watermark.
Name each file portrait_[class]_[race]_[gender]_01.png (use half_orc, half_elf). One image per message.
Character: [gender] [race] [class], [age], [hair], [expression], [outfit], [item/pose].
```
Gambar berikutnya: `Next. Character: ...` (tulis semua ciri). Ganti chat tiap 8-10 gambar.
