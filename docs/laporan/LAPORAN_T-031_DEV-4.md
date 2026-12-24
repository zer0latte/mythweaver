# LAPORAN T-031 - DEV-4 (QA)

- Tanggal: 24 Des 2026
- Tujuan: tes stat_builder (T-024) dan data class
- Commit basis: e1fed0f
- File diubah: tests/run_stat_tests.gd (baru), tests/README.md, laporan ini. Kode produksi tidak diubah.
- Ringkasan: 12 tes, 5.704 pemeriksaan, 0 gagal. Mencakup 12 class x 9 race x level 1-4, modifier, proficiency, data class (hit die, standard array, saving throw, jumlah skill), cantrip/spell/slot level 1-4, Half-Elf, point buy (semua 262.144 kombinasi 8-15), standard array, 4d6, seed, dan batas 3 lempar ulang.
- Tes AI: Godot 4.8 headless, Linux. Tes combat tetap 36 tes, 151 pemeriksaan, 0 gagal. Merusak salinan (jatah lempar, biaya point buy, rumus modifier, batas DEX armor, hit die) membuat tes gagal.

## Review: LOLOS
Tidak ada bug yang ditemukan pada cakupan di atas.

## Catatan untuk tiket UI (DEV-2)
- `point_buy_remaining` tidak menghitung skor di luar 8-15. Tombol harus dibatasi 8-15 dan `check_scores` wajib dipanggil.
- Pakai satu instance StatBuilder per karakter baru; membuat instance baru saat ganti metode akan mengisi ulang jatah lempar.
- `race_choices` berupa larik pendek, mis. ["dex", "con"], bukan bentuk Dictionary di contoh T-021.

## Aturan SRD yang belum ada (keputusan sebelum T-025)
- Halfling/Gnome memakai senjata heavy (Greataxe, Longbow) seharusnya disadvantage.
- Chain Mail meminta STR 13; dengan point buy, Fighter/Paladin bisa STR 8 tanpa penalti.

## Perlu persetujuan user (pilihan DEV-5 di T-024)
Level dibatasi 1-4; Half-Elf tanpa pilihan tetap dihitung; Monk level 2+ +2 tile. Saran QA: setujui ketiganya.

## Penutup
- Hasil tes user: belum
- Commit: belum; pesan: "[DEV-4][T-031] tes stat_builder dan data class"
- Keputusan baru dari user: tidak ada
- Sisa kerja & risiko: tidak diuji: skill check, saving throw, fitur class, spell di atas level 4, data item selain yang dipakai stat_builder, dan data race di luar bonus dan movement. Belum tersambung ke game, jadi tidak ada tes di HP.
- Butuh dari departemen lain: tidak ada yang menghalangi.
