# LAPORAN T-038 --- Human Character Portraits

**Tanggal:** 2026-12-24\
**Status:** Kandidat artwork dibuat; menunggu review/persetujuan pemilik
proyek.

## Ringkasan

Membuat tiga potret karakter ras Human untuk kelas Fighter, Ranger, dan
Wizard mengikuti Style lock Mythweaver: semi-realistic painterly dark
medieval fantasy, material alami/aus, muted emerald dan earthy grading,
pencahayaan sinematik terarah, serta highlight tertahan.

## Hasil

  --------------------------------------------------------------------------------------------------------------
  Kelas             File                                                     Status            Ciri utama
  ----------------- -------------------------------------------------------- ----------------- -----------------
  Fighter           `assets/art/characters/portrait_fighter_human_v01.png`   Kandidat          Armor baja dan
                                                                             individual        kulit aus, mantle
                                                                                               forest green,
                                                                                               pedang,
                                                                                               reruntuhan
                                                                                               berkabut.

  Ranger            `assets/art/characters/portrait_ranger_human_v01.png`    Kandidat hasil    Human ranger
                                                                             crop panel        ber-hood, braid,
                                                                                               quiver dan busur,
                                                                                               cloak hijau.

  Wizard            `assets/art/characters/portrait_wizard_human_v01.png`    Kandidat hasil    Wizard
                                                                             crop panel        berjanggut, jubah
                                                                                               biru-abu, staff
                                                                                               berkristal.
  --------------------------------------------------------------------------------------------------------------

Semua file PNG 512×768 RGB. Tidak ada teks, logo, watermark, atau elemen
UI. Desain dibuat orisinal dan tidak dimaksudkan meniru karakter/IP atau
seniman tertentu.

## Catatan proses penting

Fighter dihasilkan sebagai gambar individual. Ranger dan Wizard berasal
dari dua panel terpisah pada satu gambar triptych yang dihasilkan
ImageGen, lalu dipisahkan dengan crop dan di-resize ke 512×768. Jadi,
ketiganya tersedia sebagai file terpisah, tetapi Ranger dan Wizard bukan
generasi individual terpisah. Hal ini dicatat transparan di Asset
Ledger.

## Sisa pekerjaan

-   [ ] Pemilik proyek meninjau dan menyetujui ketiga kandidat.
-   [ ] QA anatomi, wajah, tangan, busur, staff, dan armor pada resolusi
    penuh.
-   [ ] Uji crop pada frame portrait UI dan keterbacaan ukuran aktual.
-   [ ] Uji impor dan tampilan di Godot pada Android.
-   [ ] Salin ke repository proyek dan commit setelah persetujuan.
-   [ ] Verifikasi ulang Terms/ToS OpenAI sebelum rilis komersial.

## Risiko

-   Ranger/Wizard hasil crop panel; framing dan ruang di tepi mungkin
    kurang fleksibel dibanding generasi portrait individual.
-   Ujung staff Wizard dekat sisi kanan dan berpotensi terpotong oleh
    frame UI.
-   QA pada UI aktual dan perangkat Android belum dilakukan.
-   Model/versi ImageGen spesifik tidak tersedia; seed tidak tersedia.
-   ToS belum diperiksa ulang pada tanggal pencatatan aset ini; catatan
    lisensi diwarisi dari Style lock.

**Kesimpulan:** T-038 menghasilkan tiga kandidat portrait 512×768 yang
terpisah dan dapat ditinjau. Tiket belum ditutup sebagai aset final
sampai pemilik menyetujui dan QA integrasi selesai.
