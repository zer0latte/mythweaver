# LAPORAN T-049: brief musik dan keputusan trek final Mythweaver

**ID:** T-049 | **Akun:** GPT-3 (pengambilalihan GPT-5) | **Tanggal:** 24 Desember 2026  
**File diubah:** `ASSET_LEDGER.md` (tiga entri musik) dan laporan ini | **Commit:** Tidak ada  
**Hasil tes user:** Belum  
**Commit basis:** Handoff v54, HEAD 85f7c17 (sesuai lampiran; belum melakukan pemeriksaan repo)

## Tujuan

Menyiapkan brief musik dan kandidat trek untuk:
1. Main Menu
2. Character Select
3. Narrative / Prologue

Arahan director dari Handoff v54: petualangan fantasi medieval, lembut, calming. Prioritas sumber: OpenGameArt dengan filter CC0, lalu Pixabay Music (hindari Content ID), lalu Incompetech (CC BY 4.0 dan wajib kredit).

## Brief musik

### A. Main Menu
- Suasana: megah tetapi damai, misterius, mengundang pemain memasuki dunia Mythweaver.
- Instrumen yang dicari: harp, flute, soft strings, ambient pad, lute.
- Tempo sasaran: lambat, sekitar 55–85 BPM.
- Durasi sasaran: 3–5 menit.
- Loop: seamless loop; hindari jeda, klik, atau perubahan volume mendadak.
- Mix: musik menjadi ambience utama, tetapi tidak melelahkan saat menu dibiarkan terbuka lama.

### B. Character Select
- Suasana: personal, nyaman, magis, reflektif.
- Instrumen yang dicari: lute, harp, recorder/flute, soft strings.
- Tempo sasaran: 60–90 BPM.
- Durasi sasaran: 2–4 menit.
- Loop: seamless loop; melodi sederhana dan tidak terlalu ramai agar pemilihan Race → Class → Ability Score → Identity → Summary tetap nyaman.
- Mix: dinamika stabil; hindari klimaks keras atau perkusi dominan.

### C. Narrative / Prologue
- Suasana: naratif, emosional, misterius, lembut.
- Instrumen yang dicari: ambient strings, soft harp, flute, choir tanpa lirik, drone lembut.
- Tempo sasaran: 50–75 BPM atau bebas tempo.
- Durasi sasaran: 3–6 menit (atau versi panjang yang dapat dipotong sesuai adegan).
- Loop: loop panjang atau playback berkelanjutan; musik harus mendukung narator, bukan bersaing dengannya.
- Mix: sediakan headroom dan turunkan level musik ketika dialog/narasi aktif.

## Keputusan final musik (disetujui director)

Ketiga trek di bawah ditetapkan sebagai pilihan musik utama Mythweaver setelah pemeriksaan halaman trek dan ringkasan lisensi Pixabay pada 24 Desember 2026.

### A. Main Menu — Medieval Ambient
- **Kreator:** DeusLower
- **Durasi:** 3:31
- **Halaman trek:** https://pixabay.com/music/ambient-medieval-ambient-236809/
- **Lisensi:** Pixabay Content License — gratis digunakan; atribusi tidak diwajibkan.
- **Metadata halaman:** Ambient / Electronic / Adventure / Folk; mood Dreamy, Bright, Relaxing, Peaceful; movement Floating, Elegant, Slow.
- **Status:** Selected — Pending Download & Integration Test.

### B. Character Select — Fantasy Medieval Melody
- **Kreator:** Forgotten-Hero-Records
- **Durasi:** 3:24
- **Halaman trek:** https://pixabay.com/music/modern-classical-fantasy-medieval-melody-420207/
- **Lisensi:** Pixabay Content License — gratis digunakan; atribusi tidak diwajibkan.
- **Metadata halaman:** Modern Classical; mood Dreamy, Bright, Relaxing, Peaceful, Romantic; movement Floating, Elegant, Medium.
- **Catatan asal:** Halaman Pixabay memberi label AI generated. Ini adalah metadata kreator/pengunggah, bukan hasil generasi oleh tim Mythweaver.
- **Status:** Selected — Pending Download & Integration Test.

### C. Narrative / Prologue — Medieval Quiet Shore
- **Kreator:** Forgotten-Hero-Records
- **Durasi:** 3:34
- **Halaman trek:** https://pixabay.com/music/fantasy-dreamy-childrens-medieval-quiet-shore-463719/
- **Lisensi:** Pixabay Content License — gratis digunakan; atribusi tidak diwajibkan.
- **Metadata halaman:** Fantasy & Dreamy Childrens / Celtic; mood Bright, Hopeful; movement Medium, Smooth.
- **Catatan asal:** Halaman Pixabay memberi label AI generated. Ini adalah metadata kreator/pengunggah, bukan hasil generasi oleh tim Mythweaver.
- **Status:** Selected — Pending Download & Integration Test.

### Verifikasi lisensi Pixabay

Halaman resmi Pixabay Content License Summary menyatakan bahwa konten dapat digunakan secara gratis, tanpa kewajiban atribusi, dan dapat dimodifikasi atau diadaptasi, dengan tunduk pada *Prohibited Uses*. Ringkasan tersebut juga menjelaskan bahwa konten tidak boleh dijual atau didistribusikan kembali secara mandiri (*standalone*) dalam bentuk yang secara substansial sama seperti di situs. Konten tidak boleh digunakan secara menyesatkan atau melanggar hak pihak ketiga. Ringkasan bukan teks hukum yang mengikat; lisensi lengkap tetap menjadi acuan.

- Ringkasan lisensi: https://pixabay.com/service/license-summary/
- Ketentuan layanan: https://pixabay.com/service/terms/
- Ketiga halaman trek secara eksplisit menyatakan “Free for use under the Pixabay Content License”.

**Catatan Content ID:** halaman trek yang diperiksa tidak menampilkan label “Content ID Registered”. Ketiadaan label tersebut bukan jaminan mutlak bebas klaim. Simpan bukti halaman dan file saat mengunduh, lalu lakukan pemeriksaan audio/Content ID sebelum rilis.

## Rekomendasi operasional

Pilihan kreatif sudah ditetapkan; tidak ada lagi shortlist alternatif untuk keputusan director. Langkah berikutnya adalah mengunduh ketiga MP3 dari halaman resmi, menyimpan bukti lisensi, lalu melakukan uji dengar dan loop. Status “Selected” tidak berarti aset sudah masuk ke build atau lolos pengujian teknis.

## Rencana loop dan integrasi (untuk tiket pemasangan DEV-5)

- Minta file audio sumber asli dan simpan salinan bukti lisensi/halaman.
- Dengarkan trek penuh; tandai titik awal/akhir yang musikal dan tidak memotong frase.
- Uji loop dengan memutar minimal 3 kali berturut-turut menggunakan crossfade hanya bila diperlukan dan diizinkan.
- Periksa klik/pop, jeda, perubahan loudness, clipping, dan transisi tonal.
- Main Menu dan Character Select: gunakan loop tanpa gap; jangan membuat fade-out panjang yang menghasilkan hening pada setiap putaran.
- Narrative: playback berkelanjutan atau loop panjang; siapkan ducking/manual volume rendah saat narasi aktif.
- Uji di Android landscape dan PC; cek ukuran file, format, loudness, serta perpindahan antar layar.
- Simpan aset di jalur audio yang disepakati pemilik file; referensikan melalui ID/data, bukan nama file yang ditanam langsung di script.
- Jangan mengubah `sfx.gd` pada tiket ini. File tersebut berisi SFX gameplay yang dibuat melalui kode; musik latar merupakan aset trek terpisah.

## Pembaruan Asset Ledger

Tiga entri final telah ditambahkan ke `ASSET_LEDGER.md`. Ketiganya dicatat sebagai pilihan yang disetujui, tetapi jalur file masih `pending_download` karena file audio belum diunduh atau dimasukkan ke proyek. Nilai “Komersial OK?” mengacu pada izin umum Pixabay Content License dengan tetap tunduk pada *Prohibited Uses* dan lisensi lengkap.

| ID aset | Jenis | Jalur file | Sumber/alat | Tanggal | Prompt / seed | Lisensi atau ToS (paket) | Komersial OK? | Atribusi wajib | Catatan |
|---|---|---|---|---|---|---|---|---|---|
| music_menu_medieval_ambient | Musik menu | pending_download | Pixabay — DeusLower — https://pixabay.com/music/ambient-medieval-ambient-236809/ | 2026-12-24 | Trek katalog; bukan generasi tim Mythweaver | Pixabay Content License — https://pixabay.com/service/license-summary/ | Ya, tunduk pada Prohibited Uses/lisensi lengkap | Tidak | Selected; 3:31; Content ID perlu dicek ulang; uji loop belum dilakukan |
| music_charselect_fantasy_medieval_melody | Musik character select | pending_download | Pixabay — Forgotten-Hero-Records — https://pixabay.com/music/modern-classical-fantasy-medieval-melody-420207/ | 2026-12-24 | Trek katalog; halaman memberi label AI generated oleh pengunggah | Pixabay Content License — https://pixabay.com/service/license-summary/ | Ya, tunduk pada Prohibited Uses/lisensi lengkap | Tidak | Selected; 3:24; simpan bukti halaman; Content ID dan loop belum diuji |
| music_narrative_medieval_quiet_shore | Musik narrative/prologue | pending_download | Pixabay — Forgotten-Hero-Records — https://pixabay.com/music/fantasy-dreamy-childrens-medieval-quiet-shore-463719/ | 2026-12-24 | Trek katalog; halaman memberi label AI generated oleh pengunggah | Pixabay Content License — https://pixabay.com/service/license-summary/ | Ya, tunduk pada Prohibited Uses/lisensi lengkap | Tidak | Selected; 3:34; simpan bukti halaman; Content ID dan loop belum diuji |

## Hasil tes

- Pembacaan lampiran: selesai.
- Pemeriksaan halaman ketiga trek terpilih dan Pixabay Content License Summary: selesai pada 2026-12-24.
- Penggunaan komersial: diizinkan secara umum oleh Pixabay Content License, dengan tunduk pada Prohibited Uses dan lisensi lengkap.
- Pemutaran penuh dan evaluasi musikal: belum.
- Download dan pemeriksaan metadata file/audio: belum.
- Uji seamless loop: belum.
- Integrasi ke Godot, Android, atau PC: belum.
- Persetujuan pilihan trek oleh director: sudah; persetujuan teknis setelah uji audio masih tertunda.

## Keputusan baru

Director menyetujui tiga trek final: Medieval Ambient untuk Main Menu, Fantasy Medieval Melody untuk Character Select, dan Medieval Quiet Shore untuk Narrative / Prologue. Semua menggunakan Pixabay Content License. Entri final sudah ditambahkan ke Asset Ledger dengan status Selected — Pending Download & Integration Test.

## Sisa / risiko

1. OpenGameArt tidak dapat diverifikasi pada sesi ini karena akses halaman diblokir.
2. Status bebas Content ID Pixabay belum dapat dijamin; label yang tidak terlihat bukan bukti mutlak.
3. Trek belum didengar atau diunduh; deskripsi metadata bukan pengganti penilaian audio.
4. Loop seamless belum diuji; beberapa trek sangat panjang atau mungkin memerlukan pemotongan.
5. Trek Medieval Quiet Shore diberi label AI modified/generated oleh halaman Pixabay.
6. Lisensi perlu diperiksa kembali saat pengunduhan dan sebelum rilis komersial; simpan bukti versi halaman dan file.
7. File audio belum diunduh; jalur file dalam ledger masih `pending_download`.
8. Label AI generated pada dua trek Forgotten-Hero-Records berasal dari halaman Pixabay; periksa metadata dan simpan bukti saat pengunduhan.
9. Asset Ledger diperbarui dengan tiga entri final; belum ada integrasi atau perubahan kode.

**Status tiket:** Keputusan musik final dan pembaruan Asset Ledger selesai. Menunggu download, uji dengar, pemeriksaan Content ID, uji seamless loop, dan integrasi DEV-5.
