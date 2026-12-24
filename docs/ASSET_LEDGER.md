# Mythweaver - Asset Ledger (letakkan di res://docs/ASSET_LEDGER.md)

Catat SETIAP aset art/audio yang masuk ke game. Tujuan: bisa membuktikan asal-usul dan lisensi, mengganti aset tanpa mengubah kode,
dan menjaga konsistensi gaya saat berpindah alat (paket gratis -> berbayar). Rujuk aset di kode/data lewat ID, bukan nama file tertanam.

## Style lock (isi sekali, jangan sering diubah)
- Alat/model utama: ChatGPT ImageGen; model/versi spesifik tidak diketahui (konfirmasi user).
- Awalan prompt (gaya, pencahayaan, sudut, latar):
  > Semi-realistic painterly dark medieval fantasy illustration, cinematic atmospheric lighting, sophisticated fantasy RPG concept art, detailed hand-painted textures, natural anatomy, realistic material rendering, muted emerald green and earthy color palette, subtle antique gold accents, atmospheric depth, cohesive visual identity, refined painterly brushwork.
- Kunci visual dari master reference: anatomi semi-realistis; sapuan painterly terlihat tetapi terkendali; material alami dengan tekstur aus (baja, kulit, kain, batu); pencahayaan sinematik terarah dengan highlight tertahan; kabut/depth atmosferik; color grading muted dan earthy. Hijau emerald/forest dan aksen antique gold menjadi bahasa warna pendukung, bukan berarti semua objek harus hijau atau emas. Pertahankan focal point jelas dan detail latar tidak mengalahkan subjek.
- Komposisi/sudut: sesuaikan dengan kategori aset dan kebutuhan gameplay (potret karakter, landscape naratif, atau top-down/near-top-down untuk battle map); jangan memaksakan sudut gambar master ke semua aset.
- Resolusi: token 512x512 (potret bulat, ditatah di game), potret kartu 512x768, battle map 1920x1080 (sesuaikan). Lampiran master reference yang diperiksa berukuran 1672x941 px dalam format WEBP; resolusi file PNG pada path target belum diverifikasi.
- Larangan: nama karakter IP, nama seniman hidup, logo/merek; pixel art, anime/manga, kartun/chibi, teknologi/pakaian modern tanpa brief, warna neon/oversaturated, render plastik/glossy, bloom berlebihan, watermark, tanda tangan, teks acak, elemen UI.
- Catatan penerapan: master reference mengunci bahasa rendering, material, pencahayaan, dan color grading; jangan menyalin karakter/subjek/komposisi fighter secara otomatis ke aset lain.

## Aturan lisensi (cek per alat sebelum dipakai)
- Paket gratis sering membatasi pemakaian komersial dan/atau menjadikan hasil publik. Catat jenis paket + tautan ToS + tanggal cek.
- Aset non-AI (CC0/CC-BY): catat sumber, penulis, tautan, lisensi, dan teks atribusi yang wajib ditampilkan di Credits.
- Hasil murni AI umumnya tidak mendapat hak cipta: jangan mengandalkannya sebagai aset eksklusif.
- Untuk master_style: user mengonfirmasi ChatGPT ImageGen pada paket Free. OpenAI Terms of Use (efektif 1 Januari 2026) menyatakan, sejauh diizinkan hukum yang berlaku, pengguna memiliki Output; Terms juga memperingatkan bahwa output mungkin tidak unik dan pengguna lain dapat memperoleh output serupa. OpenAI Help Center menyatakan output ChatGPT dapat digunakan untuk tujuan komersial, termasuk pada paket gratis, dengan tunduk pada Terms dan Content Policy. Ini bukan jaminan bahwa output memperoleh perlindungan hak cipta atau eksklusivitas menurut hukum setempat.
- Tautan resmi yang diperiksa pada 2026-12-23:
  - Terms of Use: https://openai.com/policies/terms-of-use/
  - FAQ penggunaan output secara komersial: https://help.openai.com/en/articles/6783457-what-is-chatgpt
  - FAQ paket Free: https://help.openai.com/en/articles/9275245-chatgpt-free-tier-faq
  - Images in ChatGPT: https://help.openai.com/en/articles/11084440-images-in-chatgpt
- Komersial: **Ya, tunduk pada Terms of Use, Content Policy, dan hukum yang berlaku**. Tetap lakukan pemeriksaan hukum/IP sebelum rilis; jangan mengklaim eksklusivitas.
- Atribusi OpenAI: tidak wajib menurut panduan merek OpenAI untuk publikasi output gambar/teks; atribusi opsional. Jika dipilih, gunakan frasa yang disarankan OpenAI, misalnya “Image created with ChatGPT”. Tautan: https://openai.com/brand/

## Tabel aset
| ID aset | Jenis | Jalur file | Sumber/alat | Tanggal | Prompt / seed | Lisensi atau ToS (paket) | Komersial OK? | Atribusi wajib | Catatan |
|---|---|---|---|---|---|---|---|---|---|
| token_human_01 | potret token | res://art/tokens/human_01.png | (alat) | 2026-12-21 | (prompt, seed) | (paket gratis, tautan ToS) | (ya/tidak/cek) | - | contoh baris |
| master_style | master style reference | assets/art/references/master_style.png | ChatGPT ImageGen (model tidak diketahui), paket Free | 2026-12-23 | Prompt permintaan generasi dari GPT-1 (persis; teks lengkap ada pada catatan di bawah tabel). Prompt internal/teks final yang diteruskan ke model pembuat gambar dan seed tidak tersedia. | OpenAI Terms of Use (efektif 2026-01-01): https://openai.com/policies/terms-of-use/ ; FAQ output komersial: https://help.openai.com/en/articles/6783457-what-is-chatgpt ; paket Free: https://help.openai.com/en/articles/9275245-chatgpt-free-tier-faq (tautan diperiksa 2026-12-23) | Ya, tunduk pada Terms, Content Policy, dan hukum yang berlaku; bukan jaminan hak cipta/eksklusivitas | Tidak wajib menurut panduan merek OpenAI; opsional | Kandidat A / Human Fighter dipilih menurut handoff. Lampiran yang diperiksa adalah WEBP 1672x941 px, bukan PNG; pastikan file PNG pada path target benar-benar tersedia/hasil konversi yang disetujui. Tanggal dan paket dikonfirmasi user. Model spesifik, prompt internal generator, seed, dan proses pascaproses tidak diketahui. |
| enemy_goblin_token_g02 | token musuh | assets/art/enemies/goblin_token.png | ChatGPT ImageGen (model tidak diketahui) | 2026-12-24 | lihat ASSET_LEDGER_T-028.md | OpenAI Terms of Use (paket Free) — https://openai.com/policies/terms-of-use/ | cek sebelum rilis | Tidak | T-028 |
| enemy_skeleton_token_s02 | token musuh | assets/art/enemies/skeleton_token.png | ChatGPT ImageGen (model tidak diketahui) | 2026-12-24 | lihat ASSET_LEDGER_T-028.md | OpenAI Terms of Use (paket Free) — https://openai.com/policies/terms-of-use/ | cek sebelum rilis | Tidak | T-028; prompt asli tidak tersimpan |
| character_fighter_human_v01 | potret | assets/art/characters/portrait_fighter_human_male_v01.png | ChatGPT ImageGen (model tidak diketahui) | 2026-12-24 | lihat ASSET_LEDGER_T-038.md | OpenAI Terms of Use (paket Free) — https://openai.com/policies/terms-of-use/ | cek sebelum rilis | Tidak | T-038 |
| character_ranger_human_v01 | potret | assets/art/characters/portrait_ranger_human_female_v01.png | ChatGPT ImageGen (model tidak diketahui) | 2026-12-24 | lihat ASSET_LEDGER_T-038.md | OpenAI Terms of Use (paket Free) — https://openai.com/policies/terms-of-use/ | cek sebelum rilis | Tidak | T-038; crop dari triptych |
| character_wizard_human_v01 | potret | assets/art/characters/portrait_wizard_human_male_v01.png | ChatGPT ImageGen (model tidak diketahui) | 2026-12-24 | lihat ASSET_LEDGER_T-038.md | OpenAI Terms of Use (paket Free) — https://openai.com/policies/terms-of-use/ | cek sebelum rilis | Tidak | T-038; crop dari triptych |
| character_bard_human_female_v01 | potret | assets/art/characters/portrait_bard_human_female_v01.png | ChatGPT ImageGen (model tidak diketahui) | 2026-12-24 | belum dicatat (GPT-4) | OpenAI Terms of Use (paket Free) — https://openai.com/policies/terms-of-use/ | cek sebelum rilis | Tidak | prompt, alat, dan paket perlu dikonfirmasi |
| music_menu_medieval_ambient | Musik menu | pending_download | Pixabay — DeusLower — https://pixabay.com/music/ambient-medieval-ambient-236809/ | 2026-12-24 | Trek katalog; bukan generasi tim Mythweaver | Pixabay Content License — https://pixabay.com/service/license-summary/ | Ya, tunduk pada Prohibited Uses/lisensi lengkap | Tidak | Selected; 3:31; Content ID perlu dicek ulang; uji loop belum dilakukan |
| music_charselect_fantasy_medieval_melody | Musik character select | pending_download | Pixabay — Forgotten-Hero-Records — https://pixabay.com/music/modern-classical-fantasy-medieval-melody-420207/ | 2026-12-24 | Trek katalog; halaman memberi label AI generated oleh pengunggah | Pixabay Content License — https://pixabay.com/service/license-summary/ | Ya, tunduk pada Prohibited Uses/lisensi lengkap | Tidak | Selected; 3:24; simpan bukti halaman; Content ID dan loop belum diuji |
| music_narrative_medieval_quiet_shore | Musik narrative/prologue | pending_download | Pixabay — Forgotten-Hero-Records — https://pixabay.com/music/fantasy-dreamy-childrens-medieval-quiet-shore-463719/ | 2026-12-24 | Trek katalog; halaman memberi label AI generated oleh pengunggah | Pixabay Content License — https://pixabay.com/service/license-summary/ | Ya, tunduk pada Prohibited Uses/lisensi lengkap | Tidak | Selected; 3:34; simpan bukti halaman; Content ID dan loop belum diuji |

## Catatan prompt persis (konfirmasi user, 23-12-2026)

```text
Saya akun GPT-1 (art) di proyek game Mythweaver, tiket T-003B.
Baca brief DES-1, Style Bible, dan Asset Ledger terlampir.
Buat kandidat master reference sesuai brief: 4 kandidat, satu gambar per kandidat.
Art direction: semi-realistic painterly dark medieval fantasy.
Desain harus orisinal: jangan meniru karakter, game, atau gaya seniman tertentu.
Jangan menulis kode dan jangan mengubah layout UI.
Setelah saya memilih satu, akhiri dengan:
1. baris Asset Ledger (nama file, alat, tanggal, prompt, catatan lisensi/ToS),
2. LAPORAN T-003B (ringkasan, hasil pilihan, sisa dan risiko).
Balas dalam bahasa Indonesia santai.
```
