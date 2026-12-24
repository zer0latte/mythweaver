# PROMPT AKUN GPT (pasangan HANDOFF v55)

Aturan lampiran: maksimal 3 file. Upload HANDOFF v55 dan push dulu supaya GPT membaca versi terbaru.

## 1. GPT-4: T-042 potret (jalankan sekarang)
Lampirkan: (1) master_style.png, (2) portrait_human_female_v01.png, (3) HANDOFF.md

```
Akun GPT-4, proyek Mythweaver, tiket T-042 (potret race + gender).
Hubungkan repo https://github.com/zer0latte/mythweaver dan baca daftar race di scripts/data/, isi
assets/art/characters/, dan docs/ASSET_LEDGER.md. Kalau tidak bisa membaca repo, katakan, lalu minta daftar race
dari saya. Jangan menebak.
Langkah 1 (tanpa gambar): tulis daftar potret yang belum ada, urut prioritas. Tunggu "lanjut".
Langkah 2: buat 1 gambar per pesan, maksimal 3 gambar di chat ini.
Gaya, framing, ukuran, pencahayaan, dan latar harus konsisten dengan master_style.png dan
portrait_human_female_v01.png. Tanpa teks, logo, atau watermark. Jangan meniru karakter berhak cipta.
Nama file: ikuti pola portrait_<race>_<gender>_v01.png.
Sesudah SETIAP gambar, langsung tulis entri ledger (id, alat, tanggal, prompt, lisensi/ToS, boleh komersial,
atribusi), supaya tidak hilang kalau limit habis.
Di akhir: LAPORAN (ID, akun, file, hasil tes user: belum, commit, keputusan baru, sisa potret).
Jangan ubah file di luar assets/art/characters/.
```

## 2. GPT-3: T-049 musik (jalankan sekarang; GPT-5 pakai prompt yang sama bila GPT-3 tidak bisa)
Lampirkan: (1) HANDOFF.md, (2) spesifikasi T-048, (3) laporan T-049 dari GPT-5 kalau ada

```
Akun GPT-3 (atau GPT-5 sebagai cadangan), proyek Mythweaver. Kamu pemegang audio untuk tiket T-049:
brief musik + sumber berlisensi.
Hubungkan repo https://github.com/zer0latte/mythweaver dan baca docs/laporan/ serta docs/audio/. Kalau sudah ada
hasil T-049 sebelumnya, lanjutkan, jangan mulai dari nol. Kalau tidak bisa membaca repo, katakan.
Kebutuhan: main menu, character select, layar narasi. Nuansa petualangan fantasi medieval, lembut, calming, loop.
Sumber berurutan: OpenGameArt (filter CC0), Pixabay Music (hindari yang terdaftar Content ID),
incompetech.com (CC BY 4.0, wajib kredit).
Hasil: brief singkat + maksimal 3 kandidat per layar: judul, pembuat, link halaman trek, lisensi, boleh komersial,
teks atribusi, format file. Buka halaman tiap trek untuk cek lisensi; kalau tidak bisa dibuka, tandai "BELUM DICEK".
Jangan mengarang link. Tidak perlu generate gambar atau audio.
Saya yang memilih trek. Tutup dengan entri ledger dan LAPORAN.
```

## 3. GPT-1: lanjutan T-042 (sesudah 25 Des 18:44)
Lampirkan: (1) HANDOFF.md, (2) LAPORAN GPT-4, (3) master_style.png

```
Akun GPT-1, proyek Mythweaver, lanjutan T-042.
Hubungkan repo https://github.com/zer0latte/mythweaver. Gabungkan entri ledger dari LAPORAN GPT-4 ke
docs/ASSET_LEDGER.md, lalu cek potret yang masih kurang. Buat 1 gambar per pesan, maksimal 3 di chat ini,
konsisten dengan master_style.png dan potret yang sudah ada. Kalau repo tidak bisa dibaca, katakan.
Tutup dengan LAPORAN.
```
