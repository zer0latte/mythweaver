# LAPORAN T-051: pemutar musik loop dan volume

**ID:** T-051 | **Akun:** DEV-5 | **Tanggal:** 25 Des 2026 | **Commit basis:** 299039b
**File baru:** `scripts/systems/music.gd` | **File lama diubah:** tidak ada
**Commit:** belum; pesan usulan: `[DEV-5][T-051] pemutar musik loop dan volume`
**Hasil tes user:** belum

## Isi
- Trek dipilih dari scene aktif: menu/credits, char select, prologue. Combat tanpa musik.
- Loop, crossfade 2 detik, tidak mulai ulang bila treknya sama.
- Bus "Music"; volume 0-1 tersimpan di `user://settings.cfg`; `set_ducked()` -10 dB untuk narasi bersuara.
- Untuk T-052 (DEV-2): `Music.get_volume()`, `Music.set_volume(v)`.

## Butuh dari DEV-1 (belum dikerjakan)
Autoload di `project.godot`, di bawah baris GameManager:

    Music="*res://scripts/systems/music.gd"

Tanpa ini tidak ada musik.

## File musik (sudah ada di repo)
Ketiganya ada di `assets/audio/music/` dengan nomor trek `236809`, `420207`, `463719`.

## Tes AI (Godot 4.8 headless, autoload dipasang di salinan sementara)
- Trek per scene, loop, berhenti di combat, simpan volume, mute: Gagal: 0, memakai MP3 buatan 2 detik.
- Export pack memuat file MP3. Tanpa file: hanya peringatan.
- 25 Des: diulang dengan 3 MP3 asli (commit 299039b), Gagal: 0. Menu dikompensasi +8 dB, dua lainnya -4 dB; loop menu dipotong di 207,5 detik (hening di ujung).
- Belum diuji: sambungan loop dan kekerasan (didengar), HP.

## Checklist tes user
- [ ] Musik menu, char select, prologue terdengar dan berganti halus
- [ ] Tiap trek diputar melewati ujungnya: tidak ada jeda atau klik
- [ ] Combat: musik berhenti, SFX tetap terdengar
- [ ] Di HP: musik berhenti saat aplikasi di latar belakang

## Sisa / risiko
- Slider volume belum ada sampai T-052.
- Repo PUBLIC dan MP3 asli sudah ter-push; menurut ringkasan lisensi Pixabay (laporan T-049) file tidak boleh disebarkan mandiri. Perlu keputusan Director.
