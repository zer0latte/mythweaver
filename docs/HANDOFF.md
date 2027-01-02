# MYTHWEAVER - HANDOFF v91 (RINGKAS)
Updated: 1 Jan 2027, 21:38 WITA. Hanya PM yang mengubah. Detail lama: ARSIP_HANDOFF_v67.md (baca hanya bila tiket butuh).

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
SELESAI: s.d. T-118. T-119 (dadu skill check, back di menu, tema HUD, narasi 3 bantuan) menunggu tes director.
Tes: 65 + 12, Gagal 0.
APK pertama: masalah yang dicatat = tombol back tidak menutup game (diperbaiki di T-119, perlu dites di HP).
Standar director: terinspirasi DnD / Baldur's Gate; jangan mengecewakan pemain.

## Antrean
1. Director: tes T-119 di PC + HP.
2. SELESAI: T-077b, T-078, TK-005, T-122, T-109. T-120, T-121, T-123 sudah di-push.
3. SELESAI: T-124 s.d. T-127 (run_tests 81, Gagal 0). Di bawah 55%: Rogue, Monk, Druid (Bard, Paladin tipis).
4. SELESAI: s.d. T-145. T-147 (40 potret, goodberry bonus action versi 2024, beta tester di Credits; PM): menunggu tes director.
   Antrean: T-146 (DEV-4 balance ulang), tambahan T-144 (PM-2), T-070 build v0.6, PT1.
   Potret: 136/216 slot; kurang bard gnome female, monk 14, paladin 16, rogue 16, sorcerer 16, warlock 17.
   Adv 2: K1-K7 disetujui (combat bisa bertambah, sampai level 5 sebelum last boss, pendamping bisa ditambah, dua rute atau lebih).
   Belum ada di build: eksplorasi, peta dunia, peta desa (target playtest awal; menunggu keputusan director).
Ide lanjutan tampilan: chip giliran bergambar token.

## Limit GPT (29 Des)
Sudah bisa: GPT-4 (16:50), GPT-1 (17:06). Menyusul: GPT-6 19:16, ALT-1 20:56, GPT-7 21:32, GPT-5 23:50.

## Log
73j30m (s.d. 28 Des 23:05) + 29 Des 16:25-17:10 (45m) + 30 Des 05:20-05:48 (28m) + 05:48-06:26 (38m) + 06:26-08:02 (1j36m) = 76 jam 57 menit. + 11:45-12:30 (45m) = 77 jam 42 menit. Sesi baru 18:35-19:21 (46m) = 78 jam 28 menit. + 19:21-20:08 (47m) = 79 jam 15 menit. + 20:08-21:30 (1j22m) = 80 jam 37 menit. 00:30-01:15 (45m) = 81 jam 22 menit (31 Des). + 18:00-18:47 (47m) = 82 jam 9 menit. + 18:47-19:30 (43m) = 82 jam 52 menit. 21:56-04:20 dikurangi break 2,5 jam (3j54m) = 86 jam 46 menit. Sesi baru 14:30 (1 Jan 2027). 14:30-16:28 dikurangi 40m (1j18m) = 88 jam 4 menit. + 16:28-19:37 dikurangi 50m (2j19m) = 90 jam 23 menit. + 19:37-21:38 (2j1m) = 92 jam 24 menit.

## Perintah
cast resume / confirmed / next step / evaluate / pause / lapor / handoff / logout / lognote.
