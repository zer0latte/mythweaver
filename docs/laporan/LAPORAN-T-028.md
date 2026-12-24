# LAPORAN T-028 — Enemy Token Portraits

- Tanggal: 24 Desember 2026
- Status: kandidat terpilih diproses menjadi file PNG 512×512.

## Ringkasan
Dua potret token musuh dibuat/ditetapkan mengikuti Style lock Mythweaver dari `ASSET_LEDGER_T-003C_FINAL.md`: semi-realistic painterly dark medieval fantasy, muted emerald dan earthy palette, tekstur material aus, pencahayaan sinematik, latar gelap polos.

## Hasil pilihan
- Goblin: **G-02 dipilih user**. File: `assets/art/enemies/goblin_token.png`.
- Skeleton: **S-02 dipilih user**. File: `assets/art/enemies/skeleton_token.png`.

## Hasil teknis
- Keduanya PNG RGB 512×512.
- Goblin diturunkan dari sumber persegi 1254×1254 melalui resize Lanczos.
- Skeleton S-02 dipakai dari kandidat individual 512×512 yang sudah tersedia.
- Tampilan 64×64 diperiksa secara visual: identitas Goblin (kulit hijau, telinga, taring) dan Skeleton (tengkorak ivory, rongga mata) tetap terbaca dan berbeda.

## Sisa pekerjaan
1. Salin folder `assets/art/enemies/` ke repository Godot.
2. Uji crop bulat pada komponen UI aktual; tepi bahu/armor mungkin terpotong.
3. Uji kontras dan keterbacaan pada latar UI game serta perangkat target.
4. Simpan/commit baris ledger ke `docs/ASSET_LEDGER.md`.

## Risiko dan batasan
- Prompt asli S-02 tidak tersedia pada metadata kandidat; ledger menyimpan deskripsi prompt rekonstruksi dan menandainya secara eksplisit.
- ToS dicatat dari ledger style lock dan terakhir tercatat diperiksa 2026-12-23; belum diverifikasi ulang pada tanggal pembuatan aset. Komersial tunduk pada Terms, Content Policy, dan hukum yang berlaku; jangan mengklaim eksklusivitas/hak cipta.
- File disiapkan di paket unduhan ini, belum dipasang ke repository proyek atau diuji di Godot.

## Keputusan
Pilihan G-02 dan S-02 dikunci sesuai persetujuan user. Tidak ada perubahan kode atau layout UI.
