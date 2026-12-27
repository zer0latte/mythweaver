# MYTHWEAVER - HANDOFF v71 (RINGKAS)
Updated: 27 Des 2026, 18:43 WITA. Hanya PM yang mengubah. Detail lama: ARSIP_HANDOFF_v67.md (baca hanya bila tiket butuh).

## Aturan inti
- Godot 4.8, GDScript (TAB), Compatibility, landscape, mobile-first. Repo zer0latte/mythweaver (public s.d. Playtest 2 selesai).
- Aturan game SRD 5.1, 5.2.1 bila perlu (Goblin Boss 5.2.1). Atribusi wajib. Level 2: HP + spell dulu.
- Teks game baru pakai tr(); bahasa kerja Indonesia santai (gw/lu); director pemula coding.
- Satu file satu pemilik. Maks 3 tiket kode aktif, file berbeda. Baca file sebelum mengklaim isinya.
- Akun menyerahkan FILE + LAPORAN; director yang commit dan push. Nama/folder aset: ASET.md.
- Format prompt: PROMPT_HEMAT.md. TK-xxx = tiket khusus dari director.

## Peran
PM, PM-2 (cadangan PM; ledger + QC) | DEV-1 main.gd | DEV-2 combat_hud, character_select, main_menu, prologue |
DEV-3 scripts/data, game_manager | DEV-4 tests | DEV-5 audio teknis, build | DES-1 desain, emblem |
GPT-0..7 art/audio | ALT-1 art ringan.

## Status
SELESAI: s.d. T-103 (T-100 potret otomatis, T-101 data senjata + inventory, T-102 naskah, T-103 art).
TES: run_tests GAGAL 36 pemeriksaan (test_01/40/41/42/44 masih mengharap senjata/AC lama); stat Gagal 0.
BELUM DI REPO: docs/NASKAH_PT1.md (T-102); art T-103 sampai director commit.
ART KURANG: token_goblin_archer_01; SFX.

## Antrean (TIKET_PT1.md)
Usulan sebelum gelombang 2: T-110 DEV-4 perbarui test_01/40/41/42/44 (Gagal 0).
Gelombang 2: T-104 (DEV-1, main.gd), T-105 (DEV-3) dan T-106 (DEV-2) menunggu NASKAH_PT1.md.
Sesi: pause.

## Keputusan terbuka
Druid scimitar + shield (DEV-3) vs quarterstaff; warna pendant; gambar 02b dan 10 dipakai di adegan mana.

## Limit GPT
GPT-4: 28 Des sesudah 16:50. GPT-1: belum limit (sisa diperkirakan sedikit).

## Log
59j52m (s.d. 08:08) + 16:25-18:43 (2j18m) = 62 jam 10 menit.

## Perintah
cast resume / confirmed / next step / evaluate / pause / lapor / handoff / logout / lognote.
