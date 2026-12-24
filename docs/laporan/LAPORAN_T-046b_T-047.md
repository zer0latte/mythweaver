# LAPORAN T-046b + T-047: bug expertise dan chip turn order

**ID:** T-046b, T-047 | **Akun:** DEV-2 | **Tanggal:** 24 Des 2026 | **Commit basis:** ad13011
**Commit:** tiga patch, belum di-push | **Hasil tes user:** belum

## Commit
| Patch | File |
|---|---|
| 0001 T-046b expertise | `character_select.gd`, `tests/run_tests.gd`, hapus `run_known_bugs.gd` |
| 0002 T-047 chip | `combat_hud.gd` |
| 0003 T-047 tap chip = fokus | `main.gd` (wilayah DEV-1, 13 baris) |

## Perubahan
- Ganti race membuang expertise dari skill yang tidak lagi dimiliki; expertise yang sah tetap.
- HUD kiri atas: "ROUND n" + chip (inisial, angka initiative, biru = pemain, merah = musuh). Chip aktif lebih besar, bingkai gold. Maksimal 5 + "+n".
- Tap chip menggeser kamera ke unit itu.
- Dua cek bug T-044 dipindah ke `run_tests.gd` (tes 51-52).

## Tes AI (Godot 4.8, Linux, 1280x720)
- `run_tests.gd`: 52 tes, 884 pemeriksaan, Gagal: 0 (tiga kali). `run_stat_tests.gd`: Gagal: 0.
- Ketuk chip: kamera pindah ke musuh dan kembali ke pemain.
- Chip aktif berpindah saat giliran musuh; ronde naik jadi 2; 8 unit tiruan tampil 5 + "+3".
- Skrip chip menyalakan `test_player_first`, jadi urutan di screenshot bukan urutan initiative asli.
- Belum diuji di HP.

## Checklist tes user (HP)
- [ ] Elf Rogue dengan Expertise Perception, ganti ke Human: BEGIN ADVENTURE tidak ditolak
- [ ] Chip sesuai urutan di ticker "Initiative: ..."
- [ ] Chip aktif mengikuti giliran; musuh mati hilang dari deretan
- [ ] Tap chip musuh dan pemain: kamera fokus
- [ ] Chip mudah diketuk, tidak menutupi kartu atau peta yang penting

## Keputusan baru
Tidak ada dari user.

## Sisa / risiko
- Chip 72x88 px (sedikit di bawah 48 dp untuk lebar) supaya tiga muat di panel kiri.
- Ikon chip memakai inisial.
- T-050 (DEV-4): review, terutama perubahan `main.gd`.
