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

## Perubahan sketsa (`sketsa_label_worldmap_03.png`)
- Nama lokasi, jarak jalan, keterangan, dan nama jembatan ditambahkan.
- Sungai dibuat berkelok; saluran batu bercabang dari satu titik (tanpa ujung buntu).
- Enam penyeberangan (nama usulan): Jembatan Utara, Willow, Warden, Timur, Selatan, dan Penyeberangan Cairn.
- Jalur langsung Persimpangan - Pondok (3 mil) ditambahkan sesuai tabel jarak.
- Posisi titik lokasi tidak berubah. `sketsa_polos_worldmap_04.png` adalah cadangan tanpa tulisan.

## Referensi Ashford Keep
- **Isometrik benteng: lampirkan**, untuk bentuk saja. Aset itu masih utuh, jadi prompt meminta dinding runtuh dan panji sobek sesuai kerangka.
- **Ilustrasi landscape: jangan.** Langit senja dan komposisinya bertentangan dengan gaya perkamen.

## Perlu keputusan director
1. Saluran timur sebagai saluran batu buatan (belum tercatat disetujui) dan nama jembatan.
2. Versi bernama: teks di gambar tidak bisa diterjemahkan lewat `tr()`. Usul: game memakai versi tanpa nama.
3. Terima 1920x1080 atau tetap 2560x1440. Posisi dalam persen, jadi tata letak tidak berubah.

## Catatan
- Generator gambar bisa tetap meleset; bila perlu, perbaiki per bagian dengan edit gambar.
- Bible v3.4 belum saya ubah (pengecualian teks untuk versi B belum dicatat).
- Commit dan push dilakukan director.
