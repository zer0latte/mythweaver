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

---

# Gabungan ledger (T-064, 25 Des 2026)

Di atas: ledger utama, tidak diubah. Di bawah: indeks file, hal yang belum beres, lalu isi ledger lain disalin apa adanya (kolom kosong tetap kosong).

## Indeks file aset di repo

"Disebut di" = nama file muncul di ledger itu. Ini belum berarti datanya lengkap.

| File | Disebut di |
|---|---|
| `assets/art/characters/portrait_bard_human_female_t059_v01.png` | LEDGER_T-059_BATCH3_BARD.md |
| `assets/art/characters/portrait_bard_human_female_v01.png` | ASSET_LEDGER.md (tabel utama) |
| `assets/art/characters/portrait_cleric_elf_female_t059_v2.1.png` | **TIDAK TERCATAT** |
| `assets/art/characters/portrait_fighter_human_male_v01.png` | ASSET_LEDGER.md (tabel utama) |
| `assets/art/characters/portrait_fighter_human_male_v02_uji.png` | LEDGER_T-059_BATCH3.md |
| `assets/art/characters/portrait_ranger_human_female_t059_v01.png` | LEDGER_T-059_BATCH2.md |
| `assets/art/characters/portrait_ranger_human_female_v01.png` | ASSET_LEDGER.md (tabel utama) |
| `assets/art/characters/portrait_rogue_elf_male_t059_v2.1.png` | **TIDAK TERCATAT** |
| `assets/art/characters/portrait_wizard_elf_female_t059_v01.png` | LEDGER_LAPORAN_T-059_BATCH1.md |
| `assets/art/characters/portrait_wizard_human_male_t059_v2.1.png` | **TIDAK TERCATAT** |
| `assets/art/characters/portrait_wizard_human_male_v01.png` | ASSET_LEDGER.md (tabel utama) |
| `assets/art/enemies/enemy_goblin_scout_t059_v01.png` | LEDGER_T-059_BATCH1_GOBLIN.md |
| `assets/art/enemies/enemy_skeleton_warrior_t059_v01.png` | LEDGER_T-059_BATCH2.md |
| `assets/art/enemies/goblin_token.png` | ASSET_LEDGER.md (tabel utama), ASSET_LEDGER_T-028.md |
| `assets/art/enemies/skeleton_token.png` | ASSET_LEDGER.md (tabel utama), ASSET_LEDGER_T-028.md |
| `assets/art/environments/hallroom/Candlelit Gothic Hall with Golden Banners.png` | **TIDAK TERCATAT** |
| `assets/art/environments/ruins/Golden Dawn Over Ruined Kingdom.png` | **TIDAK TERCATAT** |
| `assets/art/environments/ruins/Ruined Fortress Beneath a Golden Sky.png` | **TIDAK TERCATAT** |
| `assets/art/references/master_style.png` | ASSET_LEDGER.md (tabel utama), ASSET_LEDGER_T-003C_FINAL.md |
| `assets/art/ui/cracks/pngtree-soil-crack-drought-transparent-vector-png-image_6601100.png` | **TIDAK TERCATAT** |
| `assets/audio/music/deuslower-fantasy-medieval-epic-music-239599.mp3` | **TIDAK TERCATAT** |
| `assets/audio/music/deuslower-medieval-ambient-236809.mp3` | **TIDAK TERCATAT** |
| `assets/audio/music/forgotten-hero-records-fantasy-medieval-melody-420207.mp3` | **TIDAK TERCATAT** |
| `assets/audio/music/forgotten-hero-records-medieval-quiet-shore-463719.mp3` | **TIDAK TERCATAT** |
| `assets/audio/music/nickpanek-tense-medieval-score-for-video-games-217791.mp3` | **TIDAK TERCATAT** |

## Belum beres (perlu pemilik ledger)

1. File bertanda **TIDAK TERCATAT** di indeks belum punya nama file yang cocok di ledger mana pun.
2. Nama file yang disebut ledger tetapi tidak ada di `assets/` (termasuk contoh dan referensi): `Sky.webp`, `environment_char_select_stone_hall_v02.png`, `environment_main_menu_ruins_dawn_v02.png`, `environment_main_menu_ruins_dawn_v03.webp`, `human_01.png`, `portrait_fighter_human_male_v02_uji.webp`, `portrait_fighter_human_v01.png`, `portrait_ranger_human_v01.png`, `portrait_wizard_human_male_t059_v01.png`, `portrait_wizard_human_v01.png`.
3. `goblin_token.png` identik (checksum) dengan `enemy_goblin_scout_t059_v01.png`, dan `skeleton_token.png` identik dengan `enemy_skeleton_warrior_t059_v01.png`. Catatan T-028 menggambarkan gambar lama.
4. Baris musik masih `pending_download` atau path belum ditetapkan, padahal ada MP3 di `assets/audio/music/` dengan nomor trek yang sama dengan tautan Pixabay di ledger.
5. Baris `token_human_01` di tabel utama adalah contoh templat, bukan aset.
6. Bagian "Style lock" di ledger utama masih gaya painterly lama; handoff menunjuk Visual Style Bible v2.1.

Tidak disalin karena semua barisnya sudah ada di ledger utama: `ASSET_LEDGER_T-003C_FINAL.md`.

---

## Sumber: `ASSET_LEDGER_ENTRIES_T-057_GPT-3.md`

``````markdown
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
``````

---

## Sumber: `ASSET_LEDGER_T-028.md`

``````markdown
# Asset Ledger — T-028 Enemy Token Portraits

Tanggal pencatatan: 2026-12-24  
Style lock: `ASSET_LEDGER_T-003C_FINAL.md` — ChatGPT ImageGen; semi-realistic painterly dark medieval fantasy; muted emerald/earthy grading; material aus; cinematic directional lighting; highlight tertahan.

| ID aset | Nama file / jalur | Alat | Tanggal | Prompt | Lisensi / ToS dan catatan |
|---|---|---|---|---|---|
| enemy_goblin_token_g02 | `assets/art/enemies/goblin_token.png` | ChatGPT ImageGen (model/versi spesifik tidak diketahui; paket Free sesuai konfirmasi ledger style lock) | 2026-12-24 | “A brooding fantasy bust portrait depicts a menacing goblin-like humanoid against a deep green-black backdrop, rendered in highly detailed, realistic digital painting style. Its scarred green skin, glaring amber eyes, hooked red-tipped nose, snarling yellow teeth, wide pointed ears, battered bandana, and patched scavenged armor are sharply defined by cinematic lighting and rich, gritty textures.” | OpenAI Terms of Use: https://openai.com/policies/terms-of-use/ ; FAQ output komersial: https://help.openai.com/en/articles/6783457-what-is-chatgpt ; FAQ Free: https://help.openai.com/en/articles/9275245-chatgpt-free-tier-faq . Tautan terakhir dicatat diperiksa 2026-12-23 pada ledger style lock; belum dicek ulang pada tanggal aset. Komersial: diperbolehkan tunduk pada Terms, Content Policy, dan hukum yang berlaku; bukan jaminan hak cipta atau eksklusivitas. Atribusi OpenAI tidak wajib menurut panduan merek (atribusi opsional). Kandidat G-02 dipilih user. Sumber 1254×1254 RGB, di-resize ke 512×512 PNG dengan Lanczos; tidak ada retouching kreatif.
| enemy_skeleton_token_s02 | `assets/art/enemies/skeleton_token.png` | ChatGPT ImageGen (model/versi spesifik tidak diketahui; paket Free sesuai konfirmasi ledger style lock) | 2026-12-24 | Prompt asli generator tidak tersimpan pada metadata kandidat yang tersedia. Deskripsi prompt untuk pencatatan: “Semi-realistic painterly dark medieval fantasy illustration, cinematic atmospheric lighting, sophisticated fantasy RPG concept art, detailed hand-painted textures, realistic material rendering, muted emerald green and earthy color palette, subtle antique gold accents, atmospheric depth, refined painterly brushwork. Centered head-and-shoulders portrait of an original skeletal warrior with a cracked aged ivory skull, deep dark eye sockets, weathered dark steel shoulder armor with restrained spikes, a worn forest-green/charcoal scarf, plain deep green-black background, clear silhouette, designed for a 512×512 circular-cropped enemy token.” | OpenAI Terms of Use: https://openai.com/policies/terms-of-use/ ; FAQ output komersial: https://help.openai.com/en/articles/6783457-what-is-chatgpt ; FAQ Free: https://help.openai.com/en/articles/9275245-chatgpt-free-tier-faq . Tautan terakhir dicatat diperiksa 2026-12-23 pada ledger style lock; belum dicek ulang pada tanggal aset. Komersial: diperbolehkan tunduk pada Terms, Content Policy, dan hukum yang berlaku; bukan jaminan hak cipta atau eksklusivitas. Atribusi OpenAI tidak wajib menurut panduan merek (atribusi opsional). Kandidat S-02 dipilih user; file kandidat sudah 512×512 PNG dan disalin tanpa perubahan kreatif. Prompt di kolom ini adalah rekonstruksi deskriptif, bukan prompt asli yang terverifikasi.

## Catatan teknis
- Kedua file final: PNG RGB, 512×512.
- QA visual awal: tampilan 64×64 diperiksa; Goblin mudah dikenali lewat kulit hijau, telinga lebar dan taring; Skeleton lewat tengkorak ivory dan rongga mata gelap.
- QA circular crop: komposisi persegi dan subjek terpusat, tetapi elemen bahu/armor dekat tepi dapat terpotong pada crop bulat. Periksa lagi di UI game pada ukuran aktual.
- Nama file final dipakai sesuai permintaan; belum disalin ke repository proyek karena folder repo tidak diberikan.
``````

---

## Sumber: `ASSET_LEDGER_T-038.md`

``````markdown
# Asset Ledger --- T-038 Human Character Portraits

Tanggal pencatatan: 2026-12-24\
Style lock: `ASSET_LEDGER_T-003C_FINAL.md` --- ChatGPT ImageGen;
semi-realistic painterly dark medieval fantasy; muted emerald/earthy
grading; material alami dan aus; cinematic directional lighting;
highlight tertahan.

  ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  ID aset                       Jenis      Jalur file                                               Alat/model   Tanggal      Prompt / proses                  Lisensi / ToS                                                       Catatan
  ----------------------------- ---------- -------------------------------------------------------- ------------ ------------ -------------------------------- ------------------------------------------------------------------- -------------
  character_fighter_human_v01   Potret     `assets/art/characters/portrait_fighter_human_v01.png`   ChatGPT      2026-12-24   "A cinematic, moody fantasy      OpenAI Terms of Use: https://openai.com/policies/terms-of-use/ ;    Hasil
                                karakter                                                            ImageGen;                 portrait shows a lone            FAQ output komersial:                                               individual;
                                Human                                                               model                     European-looking warrior in his  https://help.openai.com/en/articles/6783457-what-is-chatgpt ; FAQ   di-resize
                                Fighter                                                             spesifik                  late 20s or early 30s, wearing   Free:                                                               Lanczos ke
                                                                                                    tidak                     battered leather-and-steel       https://help.openai.com/en/articles/9275245-chatgpt-free-tier-faq . 512×768 PNG
                                                                                                    diketahui;                armor, a dark green cloak        Tautan/tanggal pemeriksaan diwarisi dari ledger style lock          RGB. Tidak
                                                                                                    paket Free                fastened with an ornate bronze   (2026-12-23); belum dicek ulang pada tanggal aset. Komersial tunduk ada
                                                                                                    sesuai                    medallion, and a sheathed sword  pada Terms, Content Policy, dan hukum; bukan jaminan hak            retouching
                                                                                                    konfirmasi                rising over his shoulder. With   cipta/eksklusivitas. Atribusi tidak wajib menurut panduan merek,    kreatif.
                                                                                                    style lock                tousled brown hair, a faint      opsional.                                                           
                                                                                                                              cheek scar, intense dark eyes,                                                                       
                                                                                                                              and a stern off-camera gaze, he                                                                      
                                                                                                                              stands against a foggy,                                                                              
                                                                                                                              moss-covered ruin of broken                                                                          
                                                                                                                              towers and archways, rendered in                                                                     
                                                                                                                              muted earth tones with dramatic                                                                      
                                                                                                                              soft lighting, painterly detail,                                                                     
                                                                                                                              and a gritty,                                                                                        
                                                                                                                              shallow-depth-of-field                                                                               
                                                                                                                              atmosphere."                                                                                         

  character_ranger_human_v01    Potret     `assets/art/characters/portrait_ranger_human_v01.png`    ChatGPT      2026-12-24   Sumber dihasilkan dengan prompt  OpenAI Terms of Use: https://openai.com/policies/terms-of-use/ ;    Bukan
                                karakter                                                            ImageGen;                 triptych: "A cinematic triptych  FAQ output komersial:                                               generasi
                                Human                                                               model                     presents three tightly framed    https://help.openai.com/en/articles/6783457-what-is-chatgpt ; FAQ   individual:
                                Ranger                                                              spesifik                  fantasy RPG portraits against a  Free:                                                               panel tengah
                                                                                                    tidak                     dark green-black backdrop: a     https://help.openai.com/en/articles/9275245-chatgpt-free-tier-faq . dari satu
                                                                                                    diketahui;                weathered young warrior in       Pemeriksaan terakhir diwarisi dari ledger style lock (2026-12-23);  triptych.
                                                                                                    paket Free                scarred armor and a green cloak, belum dicek ulang pada tanggal aset. Komersial tunduk pada Terms,   Crop panel;
                                                                                                    sesuai                    a stern braided ranger beneath   Content Policy, dan hukum; bukan jaminan hak cipta/eksklusivitas.   tidak ada
                                                                                                    konfirmasi                an embroidered hood with bow and Atribusi tidak wajib, opsional.                                     retouching
                                                                                                    style lock                quiver, and an imposing elder                                                                        kreatif.
                                                                                                                              wizard in ornate robes gripping                                                                      
                                                                                                                              a mystical staff. Rendered in                                                                        
                                                                                                                              gritty, realistic painterly                                                                          
                                                                                                                              detail with dramatic                                                                                 
                                                                                                                              chiaroscuro, muted earthy                                                                            
                                                                                                                              colors, matching star-like                                                                           
                                                                                                                              medallions, and thin panel                                                                           
                                                                                                                              dividers, the composition                                                                            
                                                                                                                              contains no text or interface                                                                        
                                                                                                                              elements." Panel tengah Ranger                                                                       
                                                                                                                              dipisahkan dengan crop; divider                                                                      
                                                                                                                              dibuang; resize Lanczos 512×768.                                                                     

  character_wizard_human_v01    Potret     `assets/art/characters/portrait_wizard_human_v01.png`    ChatGPT      2026-12-24   Prompt triptych sama dengan      OpenAI Terms of Use: https://openai.com/policies/terms-of-use/ ;    Bukan
                                karakter                                                            ImageGen;                 Ranger (lihat baris              FAQ output komersial:                                               generasi
                                Human                                                               model                     `character_ranger_human_v01`).   https://help.openai.com/en/articles/6783457-what-is-chatgpt ; FAQ   individual:
                                Wizard                                                              spesifik                  Panel kanan Wizard dipisahkan    Free:                                                               panel kanan
                                                                                                    tidak                     dengan crop; divider dibuang;    https://help.openai.com/en/articles/9275245-chatgpt-free-tier-faq . dari satu
                                                                                                    diketahui;                resize Lanczos 512×768.          Pemeriksaan terakhir diwarisi dari ledger style lock (2026-12-23);  triptych.
                                                                                                    paket Free                                                 belum dicek ulang pada tanggal aset. Komersial tunduk pada Terms,   Crop panel;
                                                                                                    sesuai                                                     Content Policy, dan hukum; bukan jaminan hak cipta/eksklusivitas.   tidak ada
                                                                                                    konfirmasi                                                 Atribusi tidak wajib, opsional.                                     retouching
                                                                                                    style lock                                                                                                                     kreatif.
  ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

## Spesifikasi dan QA awal

-   Ketiga PNG berukuran 512×768, RGB, tanpa teks, logo, watermark, atau
    UI.
-   Fighter: potret individual, armor baja/kulit dan mantle hijau; latar
    reruntuhan berkabut.
-   Ranger: hood/cloak hijau, braid, quiver dan busur; panel dipisahkan
    dari triptych.
-   Wizard: jubah biru-abu, janggut, staff kristal; panel dipisahkan
    dari triptych.
-   Konsistensi visual sesuai style lock; ketiga file siap ditinjau
    sebagai kandidat, belum dianggap master karakter final.
-   QA yang masih perlu dilakukan: cek anatomi/detail tangan dan
    perlengkapan, readability pada ukuran UI aktual, crop/frame UI,
    serta uji Android. Wizard staff dekat tepi kanan; pastikan tidak
    terpotong oleh frame UI.
-   File belum dipasang ke repository Godot karena folder repository
    tidak diberikan.
``````

---

## Sumber: `ASSET_LEDGER_T-049_UPDATED.md`

``````markdown
# Mythweaver - Asset Ledger (letakkan di res://docs/ASSET_LEDGER.md)

Catat SETIAP aset art/audio yang masuk ke game. Tujuan: bisa membuktikan asal-usul dan lisensi, mengganti aset tanpa mengubah kode,
dan menjaga konsistensi gaya saat berpindah alat (paket gratis -> berbayar). Rujuk aset di kode/data lewat ID, bukan nama file tertanam.

## Style lock (isi sekali, jangan sering diubah)
- Alat/model utama: (isi)
- Awalan prompt (gaya, pencahayaan, sudut, latar): (isi)
- Resolusi: token 512x512 (potret bulat, ditatah di game), potret kartu 512x768, battle map 1920x1080 (sesuaikan)
- Larangan: nama karakter IP, nama seniman hidup, logo/merek

## Aturan lisensi (cek per alat sebelum dipakai)
- Paket gratis sering membatasi pemakaian komersial dan/atau menjadikan hasil publik. Catat jenis paket + tautan ToS + tanggal cek.
- Aset non-AI (CC0/CC-BY): catat sumber, penulis, tautan, lisensi, dan teks atribusi yang wajib ditampilkan di Credits.
- Hasil murni AI umumnya tidak mendapat hak cipta: jangan mengandalkannya sebagai aset eksklusif.

## Tabel aset
| ID aset | Jenis | Jalur file | Sumber/alat | Tanggal | Prompt / seed | Lisensi atau ToS (paket) | Komersial OK? | Atribusi wajib | Catatan |
|---|---|---|---|---|---|---|---|---|---|
| token_human_01 | potret token | res://art/tokens/human_01.png | (alat) | 2026-12-21 | (prompt, seed) | (paket gratis, tautan ToS) | (ya/tidak/cek) | - | contoh baris |
| music_menu_medieval_ambient | Musik menu | pending_download | Pixabay — DeusLower — https://pixabay.com/music/ambient-medieval-ambient-236809/ | 2026-12-24 | Trek katalog; bukan generasi tim Mythweaver | Pixabay Content License — https://pixabay.com/service/license-summary/ | Ya, tunduk pada Prohibited Uses/lisensi lengkap | Tidak | Selected; 3:31; Content ID perlu dicek ulang; uji loop belum dilakukan |
| music_charselect_fantasy_medieval_melody | Musik character select | pending_download | Pixabay — Forgotten-Hero-Records — https://pixabay.com/music/modern-classical-fantasy-medieval-melody-420207/ | 2026-12-24 | Trek katalog; halaman memberi label AI generated oleh pengunggah | Pixabay Content License — https://pixabay.com/service/license-summary/ | Ya, tunduk pada Prohibited Uses/lisensi lengkap | Tidak | Selected; 3:24; simpan bukti halaman; Content ID dan loop belum diuji |
| music_narrative_medieval_quiet_shore | Musik narrative/prologue | pending_download | Pixabay — Forgotten-Hero-Records — https://pixabay.com/music/fantasy-dreamy-childrens-medieval-quiet-shore-463719/ | 2026-12-24 | Trek katalog; halaman memberi label AI generated oleh pengunggah | Pixabay Content License — https://pixabay.com/service/license-summary/ | Ya, tunduk pada Prohibited Uses/lisensi lengkap | Tidak | Selected; 3:34; simpan bukti halaman; Content ID dan loop belum diuji |
``````

---

## Sumber: `ASSET_LEDGER_T-062_GPT-4.md`

``````markdown
# Mythweaver - Asset Ledger

## Style lock
- Art direction for this asset: fantasy illustration with firm, clean ink lines; cel shading with clearly bounded shadows; saturated colors and high contrast; dark plain/quiet background.
- Main menu composition requirement: landscape 16:9, focal scene on the right, calm dark negative space on the left for menu controls, no text/UI or large character.
- Reference sources: Mythweaver Visual Style Bible v2.0; T-048 Main Menu specification; supplied master style reference image.
- License note: ChatGPT ImageGen output. Terms and commercial-use conditions should be reviewed before commercial release; output may not be unique and no exclusivity is claimed.

## Tabel aset
| ID aset | Jenis | Jalur file | Sumber/alat | Tanggal | Prompt / seed | Lisensi atau ToS (paket) | Komersial OK? | Atribusi wajib | Catatan |
|---|---|---|---|---|---|---|---|---|---|
| MW-ENV-MENU-062-V02 | Latar Main Menu / environment | `assets/art/environments/environment_main_menu_ruins_dawn_v02.png` | ChatGPT ImageGen (model/versi spesifik tidak diketahui) | 2026-12-25 | Prompt: “Cinematic 16:9 fantasy RPG backdrop at dusk: leave the left half as deep black-green negative space, while the right reveals an ivy-covered ruined fortress of arches, pillars, steps, rubble, misty cliffs, and a distant cathedral-like citadel glowing in warm gold beneath a near-horizon sun. Use crisp cel-shaded inkwork with painterly atmosphere, strong rim light, silhouetted towers and foliage, a torn dark-green banner bearing a golden branching crest, and layered fog—no people, text, or interface elements.” Seed tidak tersedia. | OpenAI Terms of Use: https://openai.com/policies/terms-of-use/ (paket pengguna tidak diketahui pada sesi ini; cek ulang sebelum rilis) | Perlu verifikasi terhadap Terms, Content Policy, dan hukum berlaku sebelum rilis komersial | Tidak diketahui / verifikasi panduan merek OpenAI; atribusi opsional jika sesuai | Draft revisi T-062. Gambar keluaran landscape 16:9; komposisi sisi kiri sengaja dibuat gelap dan tenang. Tidak ada teks/UI/karakter. Belum disetujui director dan belum diimpor/diuji di Godot. |
``````

---

## Sumber: `ASSET_LEDGER_T-062b_GPT-4.md`

``````markdown
# Mythweaver - Asset Ledger

## Style lock
- Referensi utama: Mythweaver Visual Style Bible v2.1 (approved, 25 Desember 2026).
- Rendering: graphic-novel style dark medieval fantasy; firm clean dark ink outlines; cel shading with crisp shadow edges; saturated colors and high contrast, no neon; forest green and antique-gold accents; believable materials and readable shapes.
- Environment rule: full-frame scene with details on all sides; behind UI keep actual stone/foliage/fog details, darker and lower contrast. Focal point remains clear.
- Asset category requirements: Main Menu environment, landscape 16:9; no text, logos, UI, or large character.
- Reference files: `Mythweaver_Visual_Style_Bible_v2.1.md`; supplied approved main-menu reference image `Ruined Fortress Beneath a Golden Sky.webp`.
- License / commercial-use: ChatGPT ImageGen output. Verify current applicable OpenAI Terms and local law before commercial release; do not assume output uniqueness or exclusive copyright.

## Tabel aset
| ID aset | Jenis | Jalur file | Sumber/alat | Tanggal | Prompt / seed | Lisensi atau ToS (paket) | Komersial OK? | Atribusi wajib | Catatan |
|---|---|---|---|---|---|---|---|---|
| MW-ENV-MENU-062B-V03 | Environment / Main Menu background | `assets/art/environments/environment_main_menu_ruins_dawn_v03.webp` | ChatGPT ImageGen (model/versi spesifik tidak tersedia) | 2026-12-25 | Prompt: “A wide, cinematic fantasy vista in comic-book style reveals a ruined stone kingdom at sunrise, defined by bold ink outlines, cel-shaded colors, drifting mist, and a palette of muted greens, grays, and warm ochres. Golden light illuminates the ivy-covered gothic arch, banner, stairway, and distant citadel on the right, while shadowy walls, broken arches, tangled vegetation, rocky debris, and fog deepen the left side; no people or text.” Seed tidak tersedia. | OpenAI Terms of Use: https://openai.com/policies/terms-of-use/ ; paket/model spesifik tidak tersedia pada metadata sesi, verifikasi ulang | Verifikasi Terms, Content Policy, dan hukum yang berlaku sebelum rilis komersial | Tidak diketahui; cek panduan merek OpenAI. Atribusi opsional jika diinginkan | Revisi T-062b berdasarkan Bible v2.1. Sisi kiri berisi reruntuhan, batu, tanaman, dan kabut; dibuat lebih gelap/lebih rendah kontras. Focal point fajar dan gerbang tetap di kanan. Generated output berformat landscape 16:9. Belum disetujui Director, belum diimpor atau diuji di Godot. |
``````

---

## Sumber: `ASSET_LEDGER_T-063_GPT-4.md`

``````markdown
# Mythweaver — Asset Ledger Entry

## Style lock & references
- **Visual Style Bible:** Mythweaver Visual Style Bible v2.1 (approved, 25 December 2026).
- **Rendering:** Graphic-novel dark medieval fantasy; firm, clean dark ink outlines; cel shading with crisp shadow edges; saturated natural colors and high contrast (no neon); forest green and antique-gold accents; believable worn stone, wood, and metal materials.
- **Environment rules:** Scene fills the frame edge-to-edge with environmental detail. Calm composition; no bright focal highlights directly behind UI. No text, labels, buttons, logos, or UI embedded in the artwork.
- **Ticket reference:** T-048 Character Select screen / background requirements.
- **Visual reference:** Approved Main Menu background T-062b; supplied `Mythweaver_Visual_Style_Bible_v2.1.md`.
- **Director approval:** Char Select stone hall design approved by Director in conversation on 25 December 2026.

## Asset ledger table
| Asset ID | Category | Filename / intended repository path | Generator / model | Generation date | Exact prompt | Reference image(s) | License / ToS checked (date) | Commercial-use status | Attribution required | Edits / post-processing | Notes / status |
|---|---|---|---|---|---|---|---|---|---|---|
| MW-ENV-CHARSELECT-063-V02 | Environment — Character Select Background | `assets/art/environments/environment_char_select_stone_hall_v02.png` | ChatGPT ImageGen; exact model/version not exposed in session metadata | 2026-12-25 | “A cinematic, highly detailed fantasy medieval great hall is rendered in a stylized inked and cel-shaded comic style, combining gothic stone arches, vaulted ceilings, green-and-gold tree banners, candlelit chandeliers, torch sconces, cool window light, and deep atmospheric shadows, with no people present. The expansive chamber features a carpeted tiled floor, stairs to a raised dais, scrolls and vessels on wooden furnishings, crates and barrels, a silhouetted armored statue, and a blazing brazier, creating a richly layered game-background scene in dark stone tones accented by warm firelight and deep green heraldry.” | Mythweaver Visual Style Bible v2.1; approved Main Menu background T-062b; T-048 Char Select context. | Not independently verified; verify current OpenAI Terms and relevant policy before commercial release (review date pending). | Pending terms and legal verification; do not mark as cleared for commercial release yet. | Not determined; check applicable OpenAI brand/attribution guidance. | No post-processing documented; generated draft accepted by Director. | **Director-approved design.** Generated landscape image, intended for Char Select backdrop. Repository import and device/crop testing not performed in this task. |

## Verification checklist
- [x] Asset ID and intended use recorded
- [x] Exact prompt recorded
- [x] Bible v2.1 reference recorded
- [x] Director approval recorded
- [ ] Repository import/path confirmed
- [ ] Android landscape and PC crop/readability test
- [ ] Current Terms / commercial-use verification
``````

---

## Sumber: `LEDGER_LAPORAN_T-059_BATCH1.md`

``````markdown
# Mythweaver --- T-059, Batch 1

## Asset Ledger

  -----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  ID aset                                  Jenis      Filename target                             Resolusi   Alat         Tanggal      Prompt persis                                                                                                                                                                                                                                                                                                                                                       Lisensi / ToS                               Komersial             Atribusi   Catatan
  ---------------------------------------- ---------- ------------------------------------------- ---------- ------------ ------------ ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ------------------------------------------- --------------------- ---------- ---------------------------------------------
  `character_wizard_elf_female_t059_v01`   Potret     `portrait_wizard_elf_female_t059_v01.png`   512x768    ChatGPT      2026-12-25   `A comic-inspired fantasy portrait shows a confident elven mage in a deep green hooded cloak, her braided, wind-tossed brown hair framing pointed ears and a stern, noble expression. Rich cel-shading, gold filigree, a star-emblazoned brooch, and a twisted staff crowned with a glowing emerald crystal stand out against the nearly black green background.`   OpenAI Terms of Use:                        Tunduk pada Terms,    Tidak      Referensi:
                                           karakter                                               PNG        ImageGen                                                                                                                                                                                                                                                                                                                                                                                      https://openai.com/policies/terms-of-use/   Content Policy, dan   wajib      `portrait_fighter_human_male_v02_uji.webp`.
                                                                                                             (model                                                                                                                                                                                                                                                                                                                                                                                        --- cek ulang sebelum rilis                 hukum yang berlaku;   menurut    Prompt aktual belum menyertakan awalan baku
                                                                                                             spesifik                                                                                                                                                                                                                                                                                                                                                                                                                                  bukan jaminan hak     panduan    Style Bible v2.0 secara verbatim; hasil
                                                                                                             tidak                                                                                                                                                                                                                                                                                                                                                                                                                                     cipta/eksklusivitas   merek      kandidat, bukan final style-lock.
                                                                                                             diketahui)                                                                                                                                                                                                                                                                                                                                                                                                                                                      OpenAI;    
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             opsional   

  -----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

## Laporan batch

-   **Hasil:** Satu kandidat potret Elf Female Wizard disiapkan sebagai
    PNG 512x768. Wajah, telinga elf, jubah mage, tongkat kristal, dan
    latar gelap terbaca.
-   **Keterbacaan 64 px:** Siluet wajah/telinga dan blok jubah hijau
    diperkirakan tetap terbaca; filigree, brooch, dan ornamen tongkat
    berisiko hilang.
-   **Risiko/koreksi:** Prompt aktual belum memasukkan awalan prompt
    Style Bible v2.0 bagian 10 secara verbatim. Perlu regenerasi sesuai
    prefix sebelum dianggap memenuhi brief produksi.
-   **Goblin token:** Belum dibuat. Dua generasi pada giliran ini
    terpakai untuk dua kandidat potret Elf; satu kandidat tidak dipakai.
    Goblin menunggu giliran berikutnya agar batas maksimal dua gambar
    per permintaan tetap dipatuhi.
-   **Status:** Menunggu persetujuan director; belum ada aset yang
    diintegrasikan ke proyek.
``````

---

## Sumber: `LEDGER_T-059_BATCH1_GOBLIN.md`

``````markdown
# ASSET LEDGER --- T-059 Batch 1 (Goblin)

  -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  Field                               Nilai
  ----------------------------------- -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  Asset ID                            `enemy_goblin_scout_t059_v01`

  Filename                            `enemy_goblin_scout_t059_v01.png`

  Kategori                            Enemy token / Goblin

  Kegunaan                            Token musuh; crop bulat

  Resolusi keluaran                   512 × 512 PNG

  Generator                           ChatGPT ImageGen (model/versi spesifik tidak tersedia)

  Tanggal                             2026-12-25

  Referensi                           Mythweaver Visual Style Bible v2.0; potret Fighter acuan untuk bahasa visual saja

  Prompt persis                       `A close-up, game-style fantasy portrait depicts a snarling goblin against a plain deep green-black background, rendered with crisp comic outlines, cel-shaded contrast, and dramatic rim lighting. His olive skin, amber eyes, jagged teeth, pointed ears, tattered red-brown headscarf, ragged dark cowl, and worn leather armor are richly textured with scars, wrinkles, grime, metal rivets, and earthy tones, creating a fierce three-quarter character bust with no visible text.`

  Lisensi / ToS                       OpenAI Terms of Use: https://openai.com/policies/terms-of-use/ --- wajib cek ulang sebelum rilis

  Penggunaan komersial                Tunduk pada Terms, Content Policy, dan hukum yang berlaku; bukan jaminan eksklusivitas atau hak cipta

  Atribusi                            Tidak ada atribusi wajib menurut panduan merek OpenAI; opsional

  Post-processing                     Resize ke 512 × 512 PNG; tidak ada elemen teks/logo/watermark yang ditambahkan
  -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

**Catatan kepatuhan prompt:** Prompt aktual di atas tidak diawali prefix
bagian 10 secara verbatim. Visualnya diarahkan ke tinta tegas/cel
shading dan palet natural, tetapi untuk audit prompt yang ketat, catat
sebagai deviasi; jangan menganggap prefix baku telah dipakai persis.
``````

---

## Sumber: `LEDGER_T-059_BATCH2.md`

``````markdown
# ASSET LEDGER --- T-059 Batch 2

  ----------------------------------------------------------------------------------------------------------------------------------------------
  Asset ID                                  Filename                                      Kategori /        Resolusi Generator      Tanggal
                                                                                          kegunaan                                  
  ----------------------------------------- --------------------------------------------- ----------- -------------- -------------- ------------
  `enemy_skeleton_warrior_t059_v01`         `enemy_skeleton_warrior_t059_v01.png`         Enemy          512×512 PNG ChatGPT        2026-12-25
                                                                                          token; crop                ImageGen       
                                                                                          bulat                      (model/versi   
                                                                                                                     spesifik tidak 
                                                                                                                     tersedia)      

  `portrait_ranger_human_female_t059_v01`   `portrait_ranger_human_female_t059_v01.png`   UI             512×768 PNG ChatGPT        2026-12-25
                                                                                          character                  ImageGen       
                                                                                          portrait                   (model/versi   
                                                                                                                     spesifik tidak 
                                                                                                                     tersedia)      
  ----------------------------------------------------------------------------------------------------------------------------------------------

## Prompt --- Skeleton

``` text
Graphic-novel style dark medieval fantasy illustration, firm dark ink outlines, cel shading with crisp shadow edges, rich saturated yet natural colors, forest green and antique gold accents, mild heroic proportions, believable anatomy, worn practical materials, strong directional lighting, clean readable shapes. Subject: a single undead skeleton warrior, cracked ivory skull, hollow dark eye sockets, aged bronze circlet, battered leather-and-metal shoulder armor, tattered forest-green cloak, antique-gold sun medallion, exposed ribcage, stern grim expression. Composition: centered shoulders-up enemy token, square 1:1, ample breathing room on every side for a circular crop, plain near-black green background. Intended use: enemy token. No text or watermark. Negative prompt: pixel art, anime, manga, chibi, soft painterly blending, photorealism, 3D render, neon colors, excessive bloom, modern clothing, futuristic technology, watermark, logo, signature, text, UI elements.
```

## Prompt --- Human Female Ranger

``` text
Graphic-novel style dark medieval fantasy illustration, firm dark ink outlines, cel shading with crisp shadow edges, rich saturated yet natural colors, forest green and antique gold accents, mild heroic proportions, believable anatomy, worn practical materials, strong directional lighting, clean readable shapes. For portraits: head-to-chest, three-quarter view, plain near-black green background, vertical 2:3. Subject: one human female ranger, young adult, alert confident expression, natural human ears, freckled face, long brown hair in a practical braid, forest-green hooded cloak with restrained antique-gold trim, worn brown leather ranger gear, quiver of feathered arrows visible over one shoulder, curved wooden bow visible beside her, small leaf-shaped bronze clasp. Composition: single-subject character portrait with comfortable margin around head and shoulders. Intended use: UI character portrait. No text or watermark. Negative prompt: pixel art, anime, manga, chibi, soft painterly blending, photorealism, 3D render, neon colors, excessive bloom, modern clothing, futuristic technology, watermark, logo, signature, text, UI elements.
```

## Provenance, terms, and processing

  ---------------------------------------------------------------------------------------------------------------
  Field                   Skeleton                                    Human Female Ranger
  ----------------------- ------------------------------------------- -------------------------------------------
  Style reference         `Mythweaver_Visual_Style_Bible_v2.0.md`,    `Mythweaver_Visual_Style_Bible_v2.0.md`,
                          section 10                                  section 10

  Visual reference        Approved Fighter portrait, style only       Approved Fighter portrait, style only

  License / ToS           OpenAI Terms of Use:                        OpenAI Terms of Use:
                          https://openai.com/policies/terms-of-use/   https://openai.com/policies/terms-of-use/
                          --- recheck before release                  --- recheck before release

  Commercial use          Subject to current Terms, policies, and     Subject to current Terms, policies, and
                          applicable law; no guarantee of copyright   applicable law; no guarantee of copyright
                          or exclusivity                              or exclusivity

  Attribution             No mandatory OpenAI brand attribution       No mandatory OpenAI brand attribution
                          identified; optional                        identified; optional

  Post-processing         Generated square image resized to 512×512   Single ranger extracted from a composite
                          PNG                                         generation by cropping to the ranger-only
                                                                      region, then resized to 512×768 PNG

  Notes                   Centered skull and upper torso; designed    Final file contains only the ranger;
                          with margin for circular crop               composite source excluded from deliverable
  ---------------------------------------------------------------------------------------------------------------

**Prompt record note:** The prompts above are the complete production
prompt specifications recorded for this batch, including the verbatim
Style Bible v2.0 prefix and negative prompt. ImageGen does not expose a
separate internal expanded prompt string, so hidden prompt
transformations cannot be independently audited.
``````

---

## Sumber: `LEDGER_T-059_BATCH3.md`

``````markdown
# ASSET LEDGER --- T-059 Batch 3

  ------------------------------------------------------------------------------------------------------------------------------------------
  Asset ID                                Filename                                    Kategori /        Resolusi Generator      Tanggal
                                                                                      kegunaan                                  
  --------------------------------------- ------------------------------------------- ----------- -------------- -------------- ------------
  `portrait_wizard_human_male_t059_v01`   `portrait_wizard_human_male_t059_v01.png`   UI             512×768 PNG ChatGPT        2026-12-25
                                                                                      character                  ImageGen       
                                                                                      portrait                   (model/versi   
                                                                                                                 spesifik tidak 
                                                                                                                 tersedia)      

  `portrait_bard_human_female_t059_v01`   Belum dibuat                                UI             512×768 PNG ---            ---
                                                                                      character           target                
                                                                                      portrait                                  
  ------------------------------------------------------------------------------------------------------------------------------------------

## Style prefix --- Bible v2.1, section 10

``` text
Graphic-novel style dark medieval fantasy illustration, firm clean dark ink outlines, cel shading with crisp shadow edges, saturated colors, high contrast, forest green and antique gold accents, mild heroic proportions, believable anatomy, worn practical materials, strong directional lighting, clean readable shapes.
```

## Negative prompt --- Bible v2.1, section 10

``` text
pixel art, anime, manga, chibi, soft painterly blending, photorealism, 3D render, neon colors, excessive bloom, modern clothing, futuristic technology, watermark, logo, signature, text, UI elements
```

## Prompt persis --- Human Male Wizard

``` text
A dramatic, cel-shaded fantasy portrait depicts a stern, clean-shaven human mage in a deep forest-green robe and cloak, tousled dark brown hair, intense hazel eyes, and a confident three-quarter gaze. A twisted wooden staff topped with a glowing amber crystal stands beside him; an antique-gold star medallion and worn leather details mark his class. Head-to-chest, three-quarter view, plain near-black green background, vertical 2:3. One subject, no text, logo, or watermark.
```

## Human Female Bard

Belum ada prompt final atau aset yang dicatat karena generasi yang
tersedia berulang kali menghasilkan variasi karakter Wizard, bukan Bard.
Tidak ada file Wizard yang dialihkan namanya menjadi Bard.

## Provenance dan terms

-   Style reference: `portrait_fighter_human_male_v02_uji.png`
    (rendering saja; bukan wajah/identitas).
-   Style Bible: `Mythweaver_Visual_Style_Bible_v2.1.md`, section 10.
-   License / terms: OpenAI Terms of Use ---
    https://openai.com/policies/terms-of-use/ ; perlu verifikasi ulang
    sebelum rilis.
-   Commercial use: tunduk pada Terms, kebijakan, dan hukum yang
    berlaku; bukan jaminan eksklusivitas/hak cipta.
-   Attribution: tidak ada atribusi wajib yang dicatat; opsional.
-   Post-processing: wizard di-resize menjadi 512×768 PNG.
-   Project files: tidak diubah.
``````

---

## Sumber: `LEDGER_T-059_BATCH3_BARD.md`

``````markdown
# ASSET LEDGER --- T-059 Batch 3 (Human Female Bard)

  ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  Field                               Nilai
  ----------------------------------- ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  Asset ID                            `portrait_bard_human_female_t059_v01`

  Filename                            `portrait_bard_human_female_t059_v01.png`

  Kategori / kegunaan                 UI character portrait

  Resolusi                            512 × 768 PNG

  Generator                           ChatGPT ImageGen (model/versi spesifik tidak tersedia)

  Tanggal                             2026-12-25

  Style Bible                         Mythweaver Visual Style Bible v2.1, section 10

  Prompt persis                       `Graphic-novel style dark medieval fantasy illustration, firm clean dark ink outlines, cel shading with crisp shadow edges, saturated colors, high contrast, forest green and antique gold accents, mild heroic proportions, believable anatomy, worn practical materials, strong directional lighting, clean readable shapes. A close-up, poster-like fantasy RPG portrait shows a young adult human female bard with natural human ears, tousled chestnut hair, green-hazel eyes, and a cool, self-assured smirk. She wears a leafy forest-green cape with antique-gold trim, a laced cream blouse, a worn brown leather corset, practical bracers, and subtle bronze jewelry. She holds a richly carved wooden lute prominently beside her, making her bard identity immediately readable. Head-to-chest, three-quarter view, one subject, comfortable margin around head and shoulders, plain near-black green background, vertical 2:3 composition. No text, logo, or watermark. Negative prompt: pixel art, anime, manga, chibi, soft painterly blending, photorealism, 3D render, neon colors, excessive bloom, modern clothing, futuristic technology, watermark, logo, signature, text, UI elements`

  License / ToS                       OpenAI Terms of Use: https://openai.com/policies/terms-of-use/ --- cek ulang sebelum rilis

  Penggunaan komersial                Tunduk pada Terms, kebijakan, dan hukum yang berlaku; bukan jaminan eksklusivitas atau hak cipta

  Atribusi                            Tidak ada atribusi wajib yang dicatat; opsional

  Post-processing                     Resize dari hasil generasi 1024×1536 menjadi 512×768 PNG

  Catatan                             Satu subjek; lute dan ornamen musik dipakai untuk keterbacaan class Bard; tanpa teks/logo/watermark.
  ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
``````


---

# Rename aset T-083 (25 Des 2026)

Nama file berubah; baris lama di atas memakai nama lama. Peta lama -> baru ada di docs/ASET.md bagian 5.
Nama asli musik (penulis Pixabay) tercatat di peta tersebut.

## Entri 25 Des 2026 (ALT-1, ChatGPT; paket dan versi model belum dicatat; prompt = usulan PM, teks final belum dikonfirmasi)
| File | Tiket | Catatan |
|---|---|---|
| assets/art/characters/portrait_ranger_half_elf_male_01.png | T-088 | QC visual PM: lolos |
| assets/art/characters/portrait_wizard_gnome_female_01.png | T-088 | QC visual PM: lolos; belum ada di laporan ALT-1 |
| assets/art/ui/cracks/ui_crack_corner_01.png | T-089 | menggantikan gambar Pngtree; laporan belum ada |

---

# Entri ALT-1, ilustrasi Ashford + token (25 Des 2026)

Jalur = tujuan; keberadaan di repo belum dicek. Melengkapi T-082 dan T-092.

| File | Alat | Tanggal | Prompt | Lisensi/ToS | Komersial | Atribusi | QC PM-2 |
|---|---|---|---|---|---|---|---|
| assets/art/environments/ashford_keep/illustration_ashford_03_courtyard.png | ChatGPT (ALT-1), model belum dicatat | 2026-12-25 | Rencana: Scene 03 (A) | OpenAI Terms of Use (paket belum dicatat) | cek sebelum rilis | Tidak wajib | lolos |
| assets/art/environments/ashford_keep/illustration_ashford_04_campfire.png | ChatGPT (ALT-1), model belum dicatat | 2026-12-25 | BELUM DIKETAHUI (hasil berbeda dari rencana) | OpenAI Terms of Use (paket belum dicatat) | cek sebelum rilis | Tidak wajib | revisi disarankan |
| assets/art/environments/ashford_keep/illustration_ashford_05_lantern_lit.png | ChatGPT (ALT-1), model belum dicatat | 2026-12-25 | BELUM DIKETAHUI | OpenAI Terms of Use (paket belum dicatat) | cek sebelum rilis | Tidak wajib | lolos bersyarat |
| assets/art/environments/ashford_keep/illustration_ashford_06_ending.png | ChatGPT (ALT-1), model belum dicatat | 2026-12-25 | Rencana: Scene relit (B) | OpenAI Terms of Use (paket belum dicatat) | cek sebelum rilis | Tidak wajib | lolos |
| assets/art/characters/npcs/token_human_keep_soldier_01.png | ChatGPT (ALT-1), model belum dicatat | 2026-12-25 | Rencana: token (C) | OpenAI Terms of Use (paket belum dicatat) | cek sebelum rilis | Tidak wajib | lolos |

Prompt rencana (teks final belum dikonfirmasi). Bagian umum untuk A dan B:
`Match the attached image's art style and world: bold ink outlines, cel shading, saturated high-contrast dark medieval fantasy, weathered stone keep, green banners with a gold tree. Landscape 16:9. No text, no watermark, no UI. Original design.`
- A: `Scene (03): silent inner courtyard of the ruined keep at dusk, broken arch in shadow, a faint glint of an arrow tip hidden behind it, no visible characters.`
- B: `Scene (04): the great lantern on top of the keep tower relit, warm golden light spilling over the valley and the village below, night sky, hopeful mood.`
- C: `Same art style as attached. Square 1:1 bust of a human keep soldier, simple iron helmet, green tabard with a gold tree, calm determined face, centered, very dark plain background, no text. Original character.`

## Font (29 Des 2026)
| File | Sumber | Lisensi | Komersial | Atribusi |
|---|---|---|---|---|
| assets/fonts/Cinzel.ttf | github.com/google/fonts (ofl/cinzel) | SIL OFL 1.1, teks di Cinzel_OFL.txt | boleh | sertakan teks lisensi; cantumkan di Credits |
| assets/fonts/Cinzel-Bold.ttf | instans wght 700 dari Cinzel.ttf (fontTools) | SIL OFL 1.1, Cinzel_OFL.txt | boleh | sertakan teks lisensi; cantumkan di Credits |
| assets/fonts/Alegreya-Bold.ttf | instans wght 700 dari github.com/google/fonts (ofl/alegreya) | SIL OFL 1.1, Alegreya_OFL.txt | boleh | sertakan teks lisensi; cantumkan di Credits |
| assets/art/characters/races/race_*.webp (9) | potret ras buatan director, diperkecil ke 600x750 | generator dan lisensi: director isi | belum dicek | catat prompt dan generator |
| assets/art/items/item_*.webp (3) | referensi buatan director, diperkecil ke 512 | generator dan lisensi: director isi | belum dicek | catat prompt |
| assets/art/characters/portrait_monk_gnome_male_01.png | buatan director, diperkecil ke 512x768 | generator dan lisensi: director isi | belum dicek | catat prompt |

| assets/art/characters/portrait_{barbarian,bard,druid,fighter}_*.png (40 baru, T-147) | akun GPT director | generator dan lisensi: director isi | belum dicek | catat prompt |
