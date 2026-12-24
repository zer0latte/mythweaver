# ASSET LEDGER ENTRIES — T-057 (GPT-3)

Tanggal pencatatan: 25 Desember 2026  
Proyek: Mythweaver — *Weave Your Own Legend*  
Status: **Pilihan director; menunggu integrasi oleh GPT-1 ke `docs/ASSET_LEDGER.md`.**

> Catatan kepemilikan: GPT-3 menyiapkan entri ledger. Sesuai Handoff v56, GPT-1 adalah pemegang `ASSET_LEDGER.md`; file ledger utama tidak diubah langsung oleh GPT-3.

## Entri aset

| Field | AUD-COMBAT-001 | AUD-BOSS-001 |
|---|---|---|
| ID | `AUD-COMBAT-001` | `AUD-BOSS-001` |
| Kategori | Musik combat biasa | Musik combat boss |
| Judul | Tense Medieval Score for Video Games | Fantasy Medieval Epic Music |
| Kreator | NickPanek | DeusLower |
| Sumber | [Pixabay — halaman trek](https://pixabay.com/music/main-title-tense-medieval-score-for-video-games-217791/) | [Pixabay — halaman trek](https://pixabay.com/music/main-title-fantasy-medieval-epic-music-239599/) |
| Durasi tertera | 2:05 | 3:10 |
| Format sumber | MP3 | MP3 |
| Tool / asal aset | Pixabay (musik dari kreator komunitas; halaman menandai AI generated) | Pixabay (musik dari kreator komunitas) |
| Tanggal dipilih/dicatat | 2026-12-25 | 2026-12-25 |
| Prompt generasi | N/A — memilih trek yang sudah tersedia, bukan membuat musik dengan prompt | N/A — memilih trek yang sudah tersedia, bukan membuat musik dengan prompt |
| Lisensi | Pixabay Content License | Pixabay Content License |
| Tautan lisensi | https://pixabay.com/service/license-summary/ | https://pixabay.com/service/license-summary/ |
| Penggunaan komersial | Dapat digunakan dalam karya/game sesuai ketentuan lisensi lengkap; bukan untuk distribusi mandiri | Dapat digunakan dalam karya/game sesuai ketentuan lisensi lengkap; bukan untuk distribusi mandiri |
| Atribusi | Tidak diwajibkan oleh ringkasan lisensi Pixabay; kredit tetap dianjurkan | Tidak diwajibkan oleh ringkasan lisensi Pixabay; kredit tetap dianjurkan |
| Path aset proyek | Belum ditetapkan — tunggu arahan/integrasi DEV-5 | Belum ditetapkan — tunggu arahan/integrasi DEV-5 |
| Status loop | Belum diuji; durasi trek tidak membuktikan loop seamless | Belum diuji; durasi trek tidak membuktikan loop seamless |
| Catatan risiko | Halaman trek menandai AI generated. Periksa ulang status Content ID/claim saat pengunduhan dan sebelum rilis. | Periksa ulang status Content ID/claim saat pengunduhan dan sebelum rilis. |

## Catatan lisensi dan distribusi

- Ringkasan lisensi Pixabay menyatakan konten dapat digunakan gratis, tanpa kewajiban atribusi, serta dapat dimodifikasi atau diadaptasi.
- Lisensi melarang menjual atau mendistribusikan konten secara *standalone* (dalam bentuk yang pada dasarnya sama seperti di situs).
- Penggunaan di dalam game sebagai bagian dari karya kreatif berbeda dari membagikan file MP3 mentah secara terpisah, tetapi cara distribusi build dan repository tetap perlu diperiksa terhadap lisensi lengkap.
- Handoff v56 mencatat bahwa repository Mythweaver sedang PUBLIC dan MP3 asli di repo menjadi risiko lisensi yang masih menunggu keputusan. Jangan menambahkan atau mempertahankan file MP3 mentah di repository publik sebelum PM/director memutuskan cara penyimpanan/distribusi yang aman.

Lisensi resmi: https://pixabay.com/service/license-summary/

## Catatan integrasi

- `AUD-COMBAT-001` dipakai untuk encounter combat biasa.
- `AUD-BOSS-001` dipakai untuk encounter boss.
- DEV-5 (T-058) menangani implementasi teknis dan pengujian loop saat combat.
- GPT-1 diminta menggabungkan dua entri ini ke `docs/ASSET_LEDGER.md`.
