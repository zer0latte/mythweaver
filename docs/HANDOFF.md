# MYTHWEAVER - HANDOFF v69 (RINGKAS)
Updated: 27 Des 2026, 04:07 WITA. Hanya PM yang mengubah. Detail lama: ARSIP_HANDOFF_v67.md (baca hanya bila tiket butuh).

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
SELESAI: s.d. T-099 (T-096 token pemain, T-097 chip ally, T-098 test_56, T-099 potret + fallback), T-080, TK-001, TK-002.
Tes: 65 + 12, Gagal 0.
Potret: 45/216 di repo; semua 18 kombinasi ras+gender terwakili. 17 belum didaftarkan di character_select.
Keputusan 27 Des: bard_gnome_male dipakai apa adanya; emblem = versi TK-002.

## Umpan balik play test (27 Des), BELUM dijadikan tiket
1. Dialog combat jadi chat bubble + token pembicara.
2. Animasi lempar dadu.
3. Warlock "tidak punya" Eldritch Blast: menurut LAPORAN T-075 dipakai lewat ATTACK, tidak berlabel.
4. Serangan sesuai jenis senjata (melee/range).
5. Map dungeon + "jembatan" (maksud jembatan perlu dikonfirmasi).

## Usulan antrean (menunggu persetujuan)
| Urutan | Tiket | Akun |
|---|---|---|
| 1 | T-100 daftarkan 17 potret | DEV-2 |
| 1 | T-101 label tombol ATTACK = nama cantrip | DEV-1 |
| 2 | T-102 chat bubble, T-103 animasi dadu | DEV-2 (+ DEV-1) |
| 3 | T-076 HUD v2, T-077 save/load, T-078 SFX, T-070 build -> Playtest 1 | |
| sesudah PT1 | T-104 spesifikasi senjata, T-105 spesifikasi dungeon | DES-1 |
| dok | T-085 ledger + laporan asset | PM-2 |

## Limit GPT
GPT-4: 27 Des 04:16. GPT-2: 28 Des 00:57. Lainnya belum dicek.

## Log
51j47m (s.d. 00:03) + 00:03-00:29 (26m) + 3j38m efektif (00:29-04:07) = 55 jam 51 menit.

## Perintah
cast resume / confirmed / next step / evaluate / pause / lapor / handoff / logout / lognote.
