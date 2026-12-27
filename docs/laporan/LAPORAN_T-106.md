# LAPORAN T-106 (DEV-2)
Basis: d82725f. Commit: belum (director). Usulan pesan: `[DEV-2][T-106] chat bubble, auto/speed/skip, pilihan Persuasion`

## File
- `scripts/main/prologue.gd`: chat bubble + token; tap, AUTO, SPEED 1x/2x, SKIP; pilihan S3P (Persuasion DC 12, potion masuk inventory);
  gambar dibaca dari field "art"; 02b mulai GATE_02; 10_met_goblin_boss di S5A.
- `scripts/main/character_select.gd`: variabel loop `name` -> `race_name` (warning).
- `scripts/main/combat_hud.gd`: TIDAK diubah. "lines" E1-E3 kosong, dialog boss sudah di S5A (prologue.gd), jadi HUD combat tidak menampilkan dialog.

## Catatan
- Bubble "Player" memakai nama karakter bila ada.
- Potion baru bisa didapat; memakainya belum ada di tiket ini.

## Uji (Godot 4.8, Linux; belum di HP)
- Skrip uji sementara: gagal 0 (tap, gambar tiap adegan narasi, baris teks maks 2, skip, auto, kedua cabang Persuasion, potion bertahan sampai E1).
- Screenshot 1280x720: token dan bubble tampil.
- tests/run_tests.gd: 6 gagal, daftar sama persis sebelum dan sesudah perubahan (test_30, 56, 57, 59). Untuk pemilik tests/.

## Cek director
[ ] tap/AUTO/SPEED/SKIP di HP  [ ] CHOICE_A berhasil dan gagal  [ ] gambar S2A dan S5A
