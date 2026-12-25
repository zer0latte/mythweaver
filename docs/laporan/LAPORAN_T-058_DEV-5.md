# LAPORAN T-058: musik combat dan boss

**ID:** T-058 | **Akun:** DEV-5 | **Tanggal:** 25 Des 2026 | **Commit basis:** b1a6dcc
**File diubah:** `scripts/systems/music.gd` | **Commit:** belum; pesan usulan: `[DEV-5][T-058] musik combat dan boss`
**Hasil tes user:** belum

## Isi
- Combat biasa: trek 217791. Boss: trek 239599 bila ada `goblin_boss` di daftar musuh.
- Victory/defeat: musik fade out agar jingle terdengar. Restart memutar musik lagi.
- `main.gd` tidak diubah; `music.gd` hanya membaca `enemies` dan `current_turn_phase`.
- Volume: combat -4 dB, boss +3 dB. Loop kembali di 122,6 dan 187,0 detik (hening di ujung).

## Tes AI (Godot 4.8 headless)
- Combat, boss, loop boss, victory, restart, kembali ke menu: Gagal: 0. Boss diuji dengan menambahkan musuh lewat skrip.
- `tests/run_tests.gd`: 55 tes, 900 pemeriksaan, Gagal: 0.
- Belum diuji: didengar, HP.

## Checklist tes user
- [ ] Combat: musik terdengar, SFX tetap jelas
- [ ] Menang/kalah: musik berhenti, jingle terdengar
- [ ] RESTART: musik combat mulai lagi
- [ ] Sambungan loop halus

## Sisa / risiko
- Encounter sekarang hanya `goblin_scout` dan `skeleton_archer`: musik boss belum terdengar di game sampai encounter boss dibuat.
- Bila nama variabel `enemies` / `current_turn_phase` di `main.gd` berubah, musik combat ikut terpengaruh.
- GPT-1: entri ledger `AUD-COMBAT-001` dan `AUD-BOSS-001` (dari T-057) perlu dipastikan masuk.
