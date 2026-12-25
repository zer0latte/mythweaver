# LAPORAN T-073: layar narasi + skill check

**ID:** T-073 | **Akun:** DEV-2 | **Tanggal:** 25 Des 2026 | **Commit basis:** b3dd8ac
**File diubah:** `scripts/main/prologue.gd` (`prologue.tscn` tidak perlu diubah)
**Commit:** patch `[DEV-2][T-073]`, belum di-push | **Hasil tes user:** belum

## Perubahan
- Naskah per scene dari `adventure_database.gd`, satu baris per CONTINUE, dengan nama speaker. Teks lewat `tr(ID)`, jatuh ke teks Inggris.
- Ilustrasi S2 dan S3 + potret Maren. Ilustrasi 3/4 otomatis tampil kalau file sudah ada.
- S4: tombol "PERCEPTION CHECK (DC 12)", tampil d20 + bonus, lalu success/failure; mengisi `player_first`.
- S5: `level_up_to(2)` dan `long_rest()`. S6: reset lalu ke main menu.
- Kalau `adventure_scene_id` kosong, mulai dari S2 (Choose Adventure belum ada).
- Back: baris sebelumnya; di awal S2 ke buat karakter; di tengah adventure minta konfirmasi (dadu tidak bisa diulang).
- Nama field kesepakatan tidak diubah.

## Tes AI (Godot 4.8, Linux, 1280x720, ketukan tiruan)
- S2 > S3 > E1 (pindah ke combat); S4 dua hasil > E2; S5 level 2, HP penuh, slot 3 (Wizard) > E3; S6 > menu. Gagal: 0.
- Scene combat dilompati dengan mengisi id (menunggu T-072).
- `run_tests.gd`: 55 tes, Gagal: 0. `run_stat_tests.gd`: Gagal: 0.
- Belum diuji di HP.

## Checklist tes user (sebelum T-072)
- [ ] Buat karakter, BEGIN: 4 baris prolog dengan gambar
- [ ] S3: gambar gerbang, potret dan nama Maren
- [ ] CONTINUE terakhir S3 membuka combat
- [ ] Back di prolog: baris sebelumnya / konfirmasi sesuai posisi

## Sisa / risiko
- **DEV-1 (T-072):** setelah menang set `adventure_scene_id = next` lalu ke `prologue.tscn`. BOSS_00/01 dan DEFEAT_01 di `main.gd`. `main.gd` jangan memanggil `start_new_adventure()` di tengah adventure.
- Sampai T-072 selesai, cerita berhenti di combat E1; S4-S6 belum bisa dicapai lewat permainan.
- `autosave` belum ada sistemnya, diabaikan.
- Ilustrasi 3-4 belum ada.
