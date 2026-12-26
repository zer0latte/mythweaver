# MYTHWEAVER - HANDOFF v68 (RINGKAS)
Updated: 27 Des 2026, 00:03 WITA. Hanya PM yang mengubah. Detail lama: ARSIP_HANDOFF_v67.md (baca hanya bila tiket butuh).

## Aturan inti
- Godot 4.8, GDScript (TAB), Compatibility, landscape, mobile-first. Repo zer0latte/mythweaver (public s.d. Playtest 2 selesai).
- Aturan game SRD 5.1, 5.2.1 bila perlu (Goblin Boss 5.2.1). Atribusi wajib. Level 2: HP + spell dulu.
- Teks game baru pakai tr(); bahasa kerja Indonesia santai (gw/lu); director pemula coding.
- Satu file satu pemilik. Maks 3 tiket kode aktif, file berbeda. Baca file sebelum mengklaim isinya.
- Selesai = user tes -> "confirmed" -> commit "[KODE][ID] ringkasan" -> push -> LAPORAN.
- Nama/folder aset: ASET.md.

## Peran (yang dipakai)
PM, PM-2 (cadangan PM; ledger + QC) | DEV-1 main.gd | DEV-2 combat_hud, character_select, main_menu, prologue |
DEV-3 scripts/data, game_manager | DEV-4 tests | DEV-5 audio teknis, build | DES-1 desain, emblem |
GPT-0..7 art/audio | ALT-1 art ringan.

## Status
SELESAI: s.d. T-095 (termasuk T-052 Choose Adventure, T-092 NPC pembantu, T-093/T-094 lentera + ilustrasi).
T-080: 12 emblem ada di repo (belum di-confirm). Potret: 28 di repo; bard + wizard gnome male menunggu file.
TEMUAN 27 Des: test_56 GAGAL (masih mengharapkan jumlah musuh lama); chip NPC pembantu merah;
token pemain belum dari potret.

## Antrean
| Urutan | Tiket | Akun |
|---|---|---|
| 1 | T-097 warna chip ally; T-099 daftarkan potret baru + fallback | DEV-2 |
| 1 | T-098 perbarui test_56 | DEV-4 |
| 2 | T-096 token pemain dari potret (sesudah T-099) | DEV-1 |
| 3 | T-076 HUD v2 (panel menutupi unit), T-077 save/load | DEV-2, DEV-3/1 |
| 3 | T-078 SFX + suara, T-070 build Windows + APK | GPT-3/DEV-5 |
| dok | T-085 ledger + laporan asset | PM-2 |

## Log
47j47m (s.d. 25 Des 22:39) + 4j00m (perkiraan director s.d. 27 Des 00:03) = 51 jam 47 menit.

## Perintah
cast resume / confirmed / next step / evaluate / pause / lapor / handoff / logout / lognote.
