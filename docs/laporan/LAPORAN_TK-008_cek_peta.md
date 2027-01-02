# Laporan: cek world map GPT-0 dan revisi panduan

- **Proyek:** Mythweaver
- **Pelaksana:** DES-1
- **Tanggal:** 3 Januari 2027
- **Disetujui director:** luas wilayah dan jarak

## Hasil cek `background_worldmap_01.png`
**Belum layak dipakai sebagai peta lokasi.** Gaya perkamen, warna, batas cahaya, dan tanpa teks sudah baik.

| No | Temuan |
|---|---|
| 1 | Posisi bergeser (perkiraan visual): Keep 38,31 (target 34,43); Willowford 8,42 (20,52); Batas Cahaya 70,48 (62,55); Pondok 78,63 (68,65); Kuil 90,39 (78,50, masuk bingkai luar) |
| 2 | Ada kumpulan rumah tambahan (rumah bermenara kapel dan rumah tepi sungai) yang terbaca sebagai desa lain |
| 3 | Tidak terlihat jembatan atau ford di persilangan |
| 4 | Aliran sungai/saluran tidak sesuai sketsa |
| 5 | Jalan keluar barat laut dan barat, serta jalur Perbukitan - Batas Cahaya, tidak ada |
| 6 | Keep tidak sama dengan aset isometrik (tanpa lentera di puncak menara) |
| 7 | Ukuran 1920x1080, diminta 2560x1440 |

## Perubahan sketsa (`sketsa_label_worldmap_05.png`)
- Saluran batu buatan dari sungai membentuk parit (moat) mengelilingi Ashford Keep, lalu keluar ke selatan.
- Keep diletakkan di gundukan rendah, bukan bukit tinggi, supaya parit berisi air masuk akal.
- Keep hanya punya satu gerbang (jembatan angkat, sisi selatan). Jalan ke Perbukitan memutar lewat barat parit.
- Tujuh penyeberangan; tambahan: Jembatan Barat Keep.
- Nama lokasi, jarak, dan keterangan tetap. Posisi titik lokasi tidak berubah.

## Keputusan director
1. Saluran buatan sebagai parit keep: **disetujui**.
2. Game memakai versi tanpa teks; nama ditimpa teks terjemahan: **disetujui**.
3. Ukuran: director menanyakan 2560x1440 atau cukup 1920x1080. **Usul:** world map 2560x1440, peta desa 1920x1080.
   - 1920x1080 cukup bila peta tidak bisa di-zoom.
   - Dengan zoom, 2560x1440 memberi detail sekitar 1,33x lebih banyak per sisi. Zoom di atas itu tetap mulai buram di layar 1080p ke atas.
   - Memori tekstur tanpa kompresi sekitar 14,7 MB berbanding 8,3 MB.
   - Harus dihasilkan asli; memperbesar gambar 1920x1080 tidak menambah detail. API OpenAI mendukung ukuran kustom ini pada model tertentu; ChatGPT bisa saja tetap memberi ukuran lain, jadi cek hasilnya.

## Referensi Ashford Keep
Lampirkan isometrik benteng untuk bentuk saja (dinding dibuat runtuh, panji sobek). Ilustrasi landscape tidak dilampirkan.

## Catatan
- Nama jembatan masih usulan.
- Bible v3.4 belum diubah.
- Commit dan push dilakukan director.
