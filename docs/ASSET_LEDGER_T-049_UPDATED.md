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
