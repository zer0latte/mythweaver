# LAPORAN T-044: tes + review paket 2

**ID:** T-044 | **Akun:** DEV-2 (ambil alih dari DEV-4 yang kena limit) | **Tanggal:** 24 Des 2026 | **Commit basis:** ce89661
**File diubah:** `tests/run_tests.gd` | **File baru:** `tests/run_known_bugs.gd` (+ `.uid`)
**Commit:** belum; pesan usulan: `[DEV-2][T-044] tes paket 2 + review`
**Hasil tes user:** belum

## Tes
- `run_tests.gd`: 50 tes, 882 pemeriksaan, Gagal: 0 (tiga kali jalan). Ketidakstabilan diatasi dengan `test_player_first = true`.
- Tes 45-50: simpan/tolak karakter, STR 13, turn order, disadvantage jarak jauh, 108 kombinasi di layar karakter.
- `run_stat_tests.gd`: 12 tes, Gagal: 0.
- `run_known_bugs.gd`: **Gagal: 2 (disengaja)**, lihat di bawah. Pindahkan ke `run_tests.gd` setelah diperbaiki.

## Temuan review (kode game tidak diubah)
1. **T-025b/T-041, sedang-tinggi:** `player_data` tidak punya `dex_mod`, jadi `main.gd` menghitung initiative dari standard array. DEX hasil Point Buy/Random/tukar skor tidak dipakai. Usul (DEV-3): di `game_manager.update_character_data` tambah `"dex_mod": stats["modifiers"]["dex"]`.
2. **T-033, sedang:** Expertise dari skill race lama tertinggal setelah ganti race (mis. Elf Perception, ganti Human). Jika pemain tidak mengetuk tombol skill lagi, BEGIN ADVENTURE ditolak "Invalid expertise". Usul (pemegang T-033): di `choose()`, buang expertise yang tidak ada di `all_skills()`.
3. **T-033, kecil:** ganti race di carousel menghapus pilihan Half-Elf, ancestry, dan potret, walau hanya lewat.
4. **T-033, kecil:** hasil Random dipasang berurutan STR..CHA, sehingga ability utama bisa dapat angka kecil (pemain bisa menukar).

## Layar T-033
Diketuk di layar virtual 1280x720: Race sampai Summary dengan Fighter, geser carousel, Point Buy, Random, nama, potret. Tidak ada tombol/label di luar layar (di luar panel gulir). Belum diuji di HP: sentuhan, keyboard, notch.

## Catatan independensi
Saya (DEV-2) sempat menulis versi T-033 sendiri sebelum tahu DEV-5 sudah push. Versi itu tidak dipakai, jadi review T-033 ini tidak sepenuhnya netral.

## Belum direview
T-042 (potret): belum ada di repo.

## Checklist tes user
- [ ] `run_tests.gd`: Gagal: 0
- [ ] `run_known_bugs.gd`: Gagal: 2 sebelum diperbaiki
