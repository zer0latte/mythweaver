# Laporan TK-008b: Cek tata letak peta Ashford

- **Proyek:** Mythweaver
- **Pelaksana:** DES-1
- **Tanggal:** 2 Januari 2027
- **Status:** Keputusan director sudah diterapkan; sketsa dan prompt selesai; gambar belum digenerate

## Hasil cek posisi
- Titik di 4 sketsa sesuai tabel TK-008.
- Arah di world map sesuai kerangka bagian 3. Jarak diringkas; Perbukitan dan Willowford-Cairnholt digambar lebih pendek dari skala lain.
- Lingkaran cahaya berpusat di keep; Pondok dan Kuil di luar, Persimpangan di dalam.

## Temuan dan perbaikan
| No | Temuan | Perbaikan |
|---|---|---|
| 1 | Kincir Willowford (y 32%) jauh dari sungai (y 70-80%) | Tambah saluran kincir (mill race) |
| 2 | Keep dan Desa Ashford berjarak sekitar 98 px, sempit untuk disentuh di HP (perkiraan) | Keep digeser dari y 43% ke 41% |
| 3 | Batas Cahaya ada di kerangka (S3, X8) tapi tidak punya titik | Tambah titik di 65.5%, 56% |
| 4 | Sketsa melewati Pondok; hanya satu rute ke kuil | Dua rute Persimpangan ke Pondok, lalu ke Kuil |
| 5 | Jalan barat keluar layar, padahal prompt meminta satu jalan keluar ke selatan | Jalan berhenti di Willowford |
| 6 | Jalur ke Perbukitan dan Cairnholt belum digambar | Ditambahkan |
| 7 | Prompt lama tidak menyebut koordinat dan waktu | Koordinat, gaya perkamen tanpa waktu, tanpa langit/cakrawala ditambahkan |

## Keputusan director
1. Pergeseran keep dan titik Batas Cahaya: **disetujui**.
2. Dua rute ke kuil lewat Pondok: **disetujui**.
3. Waktu peta: **dihilangkan**, diganti peta perkamen generik bernuansa medieval (keempat peta).
4. Style Bible v3.2: **disetujui**.

## Referensi
Ilustrasi landscape **tidak lagi dilampirkan**: langit senja dan sudut pandangnya bertentangan dengan gaya perkamen. Tiga peta desa memakai world map yang disetujui sebagai acuan gaya.

## Catatan
- Gaya perkamen memakai warna redup, menyimpang dari "saturated, high contrast" di Bible bagian 2. Usul: catat sebagai pengecualian untuk peta di Bible.
- Header file Bible v3.2 masih tertulis draft; belum saya ubah.
- Risiko: label di sketsa bisa ikut tergambar. Bila terjadi, ulangi dengan sketsa asli tanpa label.
- `ASET.md` dan `ASSET_LEDGER.md` belum diperbarui.
- Commit dan push dilakukan director.
