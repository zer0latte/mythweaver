# MYTHWEAVER — VISUAL STYLE BIBLE: MAP

## Version 3.3 · 2 January 2027

**Status:** Draft, menunggu persetujuan director
**Berlaku untuk:** world map dan peta desa (menu/hub)

## 1. Ruang lingkup
- Dokumen tambahan khusus peta. Potret, musuh, item, ilustrasi narasi, dan UI tetap mengikuti v3.2.
- Untuk peta world/desa, v3.3 menggantikan aturan gaya, warna, dan cahaya di v3.2.
- **Tidak berlaku untuk map combat 18x12** (tetap top-down datar, lantai polos, v3.2 bagian 7).

## 2. Arah gaya
- Peta perkamen medieval generik, digambar tangan dengan tinta cokelat-hitam.
- Bangunan, pohon, dan bukit bergambar, dilihat dari atas secara miring; utara di atas.
- Garis tinta tegas, sapuan warna datar gaya cel, perkamen tetap terlihat di antara lokasi.
- Tanpa waktu dan cuaca: tidak ada langit, cakrawala, senja, malam, kabut, atau bayangan matahari.
- Pengecualian dari v3.2: warna redup, bukan "saturated, high contrast".

## 3. Warna
| Fungsi | Hex |
|---|---|
| Perkamen | `#F0DDB8` (dasar), `#DECAA0` (bayangan tepi) |
| Tinta | `#14100E` |
| Hutan dan padang | `#3F5232`, `#6E7F49` |
| Tanah, kayu, jalan | `#6B4228`, `#9A6A3F` |
| Batu | `#585660`, `#8C877F` |
| Cahaya lentera | `#C9A867` |
| Air dan wilayah di luar cahaya | `#4A6491` (diredupkan) |

Tanpa neon dan tanpa merah (v3.2 bagian 3).

## 4. Komposisi dan keterbacaan
- PNG 1920x1080 (minimal 1536x864), 16:9, perkamen memenuhi frame.
- Tiap lokasi punya siluet berbeda dan ruang kosong di sekitarnya untuk marker.
- Jarak antar titik marker sekitar 115 px atau lebih pada 1920x1080; uji di HP.
- Tanpa teks, huruf, angka, kompas, pin, atau titik. Nama dibuat di game dengan `tr()`.
- Cahaya lentera: sapuan emas yang berakhir di garis tinta di hutan timur, bukan lingkaran penuh.
- Lokasi terkunci digelapkan lewat kode, bukan di gambar.

## 5. Posisi lokasi (x%, y% dari kiri atas)
**World map:** Keep 29,41 · Desa Ashford 29,52 · Perbukitan Batu 29,10 · Willowford 10,52 · Cairnholt 10,85 · Tepi Hutan Timur 48,52 · Persimpangan 55,58 · Batas Cahaya 65.5,56 · Pondok Pemburu 74,70 · Kuil Tua 87,50 · Jalan ke Kota Guild 29,93.

**Desa Ashford:** Kantor Maren 50,30 · Kapel dan pemakaman 75,28 · Sumur 48,55 · Gudang Warden 24,45 · Gerbang 50,82.

**Willowford:** Penggilingan 30,32 · Lumbung 72,28 · Lapak Perrin 40,55 · Penyeberangan 52,75 · Kapel sungai 80,62.

**Cairnholt:** Bengkel Brenna 30,48 · Kandang domba 55,68 · Tambang tua 80,40 · Cairn 52,18 · Rumah penduduk 22,72.

## 6. Alur generate
1. 1 gambar per request, maksimal 3 lampiran.
2. World map dulu, dengan sketsa berlabel saja. Setelah disetujui, jadi acuan gaya 3 peta desa.
3. Sketsa hanya acuan posisi. Bila label ikut tergambar, ulangi dengan sketsa tanpa label.
4. Bila hasil bukan 16:9, crop lalu cek ulang posisi.
5. Jangan lampirkan ilustrasi landscape senja.

## 7. Template prompt
Urutan: prefix, baris lampiran, Subject, aturan sketsa, Avoid, nama file. Prompt lengkap per peta ada di `TK-008b_peta_ashford_prompt.md`.

Prefix:
```text
Generic medieval parchment map, hand-drawn in dark brown-black ink on aged parchment. Pictorial map with small buildings, trees and hills seen from a high three-quarter bird's-eye view, north at the top. Firm clean ink outlines, simple flat cel-style color washes in muted forest green, earth brown, steel grey, slate blue and antique gold, clean readable shapes, parchment visible between landmarks, subtle worn edges. No time of day, no sky, no horizon, no weather, no mist, no cast sunlight. Flat, viewed straight on, landscape 16:9, the parchment fills the entire frame edge to edge.
```
Aturan sketsa:
```text
The attached labelled sketch is a position guide only. Its dots, labels, letters, flat colors and guide lines must NOT appear in the painting. Match each landmark's center to its dot (x% from left, y% from top). Keep calm open ground around each landmark for a game marker. If the canvas is not 16:9, keep every landmark inside the central 16:9 area.
```
Avoid:
```text
pixel art, anime, manga, chibi, soft painterly blending, photorealism, 3D render, sunset, dusk, night scene, glowing light effects, table, scroll rods, neon colors, excessive bloom, modern buildings, text, labels, letters, numbers, compass rose, map pins, colored dots, UI elements, people close-up, watermark, logo, signature, sky, horizon
```

## 8. Cek hasil
- [ ] Posisi dan jalur sesuai sketsa; satu jalan keluar lembah (selatan).
- [ ] Roda kincir Willowford menyentuh air.
- [ ] Tidak ada teks atau sisa sketsa.
- [ ] Keempat peta satu gaya.
- [ ] Terbaca di layar HP.

## 9. File dan pencatatan
| Aset | Nama | Folder |
|---|---|---|
| World map | `background_worldmap_01.png` | `assets/art/environments/backgrounds/` |
| Peta desa | `background_village_<nama>_01.png` | sama |

Tiap file dicatat di `docs/ASSET_LEDGER.md` (generator, model, tanggal, prompt, lampiran, lisensi). Ganti gambar memakai nama yang sama; varian baru menaikkan nomor.
