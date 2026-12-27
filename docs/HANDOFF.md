# MYTHWEAVER - HANDOFF v72 (RINGKAS)
Updated: 27 Des 2026, 19:23 WITA. Hanya PM yang mengubah. Detail lama: ARSIP_HANDOFF_v67.md (baca hanya bila tiket butuh).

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
SELESAI: s.d. T-103, termasuk naskah PT1, token goblin/skeleton archer, revisi prolog.
TES: run_tests gagal di test_01/40/41/42/44 (senjata/AC lama) -> T-110.
BUG: RETRY mengembalikan HP penuh -> T-112. Tampilan pilih adventure -> T-111.

## Antrean (detail: TIKET_PT1.md)
| Akun | Urutan |
|---|---|
| DEV-1 (main.gd) | T-112 -> T-104 |
| DEV-2 (menu, prologue, hud) | T-111 -> T-106 (sesudah T-105) |
| DEV-3 (data) | T-105 (commit pertama: druid + data kartu) |
| DEV-4 (tests) | T-110 sesudah commit pertama DEV-3 |
Berikutnya: T-107 map, T-108 dadu, T-109 tes, lalu gelombang 4 dan Playtest 1.

## Limit GPT
GPT-4: 28 Des sesudah 16:50. GPT-1: sisa belum dicek.

## Log
62j10m (s.d. 18:43) + 18:43-19:23 (40m - rokok 5m = 35m) = 62 jam 45 menit.

## Perintah
cast resume / confirmed / next step / evaluate / pause / lapor / handoff / logout / lognote.
