# Laporan TK-001: Penyesuaian Ukuran Portrait

- **Proyek:** Mythweaver
- **Pelaksana:** DES-1
- **Tanggal:** 27 Desember 2026
- **Acuan:** Visual Style Bible v2.1
- **Status:** Selesai, menunggu commit dan push oleh director

## Pekerjaan
- Ekstrak `portrait_char_untuk_diubah.zip`.
- Ubah ukuran 9 portrait dari 1024x1536 ke 512x768 (PNG, resampling Lanczos).
- Nama file tetap, rasio 2:3 tetap, tanpa pemotongan.
- Gambar tidak diubah selain ukurannya.

## Hasil
Arsip: `portrait_char_512x768_TK-001.zip` (9 file, sekitar 6 MB)

| File | Ukuran |
|---|---|
| portrait_cleric_human_female_01.png | 512x768 |
| portrait_cleric_human_male_01.png | 512x768 |
| portrait_cleric_tiefling_male_01.png | 512x768 |
| portrait_ranger_elf_male_01.png | 512x768 |
| portrait_ranger_half_elf_male_01.png | 512x768 |
| portrait_ranger_halfling_male_01.png | 512x768 |
| portrait_ranger_human_female_01.png | 512x768 |
| portrait_ranger_human_male_01.png | 512x768 |
| portrait_ranger_tiefling_male_01.png | 512x768 |

## Catatan terhadap Style Bible
Temuan berikut dibiarkan apa adanya sesuai keputusan DES-1.

1. `cleric_tiefling_male` kurang terbaca sebagai tiefling (tanpa tanduk), wajah dan posenya hampir sama dengan `cleric_human_male`.
2. Latar hitam pekat, sedangkan bible bagian 4 meminta hijau sangat gelap mendekati hitam.
3. Framing sampai pinggang, sedangkan bible bagian 5 meminta kepala sampai dada.
4. Di 64 px, portrait ranger cenderung gelap, terutama `half_elf_male`.

## Tindak lanjut (director)
- Commit dan push file portrait.
- Pencatatan di `docs/ASSET_LEDGER.md` (bible bagian 9) belum dikerjakan dalam tiket ini.
