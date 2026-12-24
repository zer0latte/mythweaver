# T-048 - Spesifikasi layout Main Menu, Char Select, Layar Narasi
DES-1, 24 Des 2026. Acuan: Style Bible v1.0, T-032, handoff v54, repo 878a436.
Rasa: petualangan fantasi medieval, lembut, calming. Semua keputusan sudah disetujui user.

## 1. Gaya bersama (kanvas 1280x720, landscape)
- Warna: latar #161B1A; panel #1F2725 (opasitas 88%); emerald #3F5E4A; antique gold #C9A867 (judul, bingkai terpilih);
  teks parchment #E8E0CC; teks sekunder #A9B0A3. Merah dan warna jenuh tidak dipakai di tiga layar ini.
- Panel sudut 12, garis gold 1-2 px. Ruang kosong lega; margin luar 32.
- Huruf: judul serif fantasi berlisensi OFL (usul Cinzel); teks serif yang mudah dibaca (usul EB Garamond). Catat di ledger.
- Teks isi minimal 22 px; tombol tinggi minimal 88 px.
- Gerak: fade antar layar 0,6 detik; kabut/partikel sangat pelan. Tanpa kilat, guncangan, atau pantulan.
- Suara: musik fade 2 detik, tidak mulai ulang saat pindah antar ketiga layar; klik tombol lembut.
- Semua teks tombol dan narasi pakai tr().

## 2. Main Menu
- Latar ilustrasi penuh: reruntuhan berkabut saat fajar, fokus di kanan; kiri diberi gradasi gelap. Tanpa teks di gambar.
- Kolom kiri (x 64, lebar 400), tanpa kotak tengah seperti sekarang:
  judul MYTHWEAVER 64 px, tagline "Weave Your Own Legend" 24 px,
  lalu tombol 360x88 berjarak 16: START ADVENTURE (utama), SETTINGS, CREDITS, EXIT GAME.
- Label versi 18 px di kanan bawah. CONTINUE tidak ditampilkan sampai save ke disk ada.
- DIPUTUSKAN: ada SETTINGS (volume Music / Narration / SFX), pilihan tersimpan.
  SETTINGS = panel di atas menu, 3 slider + BACK.

## 3. Char Select
- Susunan, ukuran, dan alur T-032 TIDAK berubah. T-048 hanya mengganti tampilan.
- Latar: ruang perkemahan/aula batu yang redup dan hangat, diburamkan agar kartu tetap terbaca.
- Header: nama langkah + 5 titik indikator. Footer: BACK kiri, NEXT kanan.
- Kartu terpilih: bingkai gold dan naik 8 px dalam 0,25 detik; kartu lain redup 60%.
- Panel detail memakai gaya panel bersama.

## 4. Layar Narasi (prolog dan cerita antar encounter)
- Ilustrasi penuh 16:9 per halaman, pergantian crossfade 1 detik, zoom sangat pelan (maks 3%).
- Panel teks bawah: x 32, y 388, 1216x300.
  - Judul bab 24 px gold. Teks 28 px, maks 3 baris (sekitar 180 karakter) per halaman, fade-in 0,8 detik.
  - Baris tombol (88): BACK (160) | AUTO (160) | titik halaman | SKIP (160) | NEXT (240).
- Tap pada ilustrasi = NEXT. Tap saat teks masih muncul = tampilkan penuh.
- AUTO: lanjut 2 detik setelah narasi selesai; tanpa suara, sekitar 6 detik per halaman.
- SKIP minta konfirmasi. BACK halaman 1 dan back Android = kembali ke Char Select.
- Halaman terakhir: NEXT menjadi BEGIN. Musik turun 10 dB saat narasi bersuara.
- Data: pages[] = {id, chapter, text, image, voice}. image/voice boleh kosong (pakai latar default, tanpa suara).
- DIPUTUSKAN: narasi berbahasa Inggris; Indonesia menyusul lewat tr().
- DIPUTUSKAN: rilis teks + musik dulu; suara menyusul setelah naskah final (rekaman sendiri atau TTS yang
  lisensinya membolehkan komersial). Selama belum ada suara, slider Narration disembunyikan.

## 5. Aset dan pembagian
| Aset | Jumlah | Catatan |
|---|---|---|
| Latar main menu | 1 | 1920x1080 |
| Latar char select | 1 | 1920x1080 |
| Ilustrasi prolog | 4 | 1920x1080, 1/3 bawah tenang untuk panel teks |
| Naskah prolog | 4 halaman | GPT-2 |
| Musik | menu + narasi | T-049 |
Pelaksana layout: DEV-2. Pembuat gambar ditentukan PM.

## Kriteria selesai
- [ ] Tidak ada teks/tombol terpotong di HP (rasio 16:9 sampai 20:9; latar di-crop, bukan ditarik)
- [ ] Teks terbaca di atas semua latar
- [ ] Alur Menu -> Char Select -> Narasi -> game dan back Android berjalan
- [ ] Musik tidak terpotong antar layar
- [ ] Tanpa aset gambar, layar tetap berfungsi dengan latar polos
