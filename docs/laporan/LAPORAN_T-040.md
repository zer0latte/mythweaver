# LAPORAN T-040: teks stat character_select

**ID:** T-040 | **Akun:** DEV-2 | **Tanggal:** 24 Des 2026 | **Commit basis:** cab8414
**File diubah:** `scripts/main/character_select.gd` | **Commit:** belum; pesan usulan: `[DEV-2][T-040] teks stat character select sesuai stat_builder`
**Hasil tes user:** belum

## Perubahan
- Kartu stat: "ATTACK" menjadi "ATTACK BONUS: +N", tambah "DAMAGE", "DEFENSE" dihapus.
- Senjata heavy pada ras Small: ditandai "(disadvantage: heavy weapon)".
- "Prototype combat bonus" diganti "Ability bonus" yang dibaca dari data ras.
- Half-Elf: "Extra ability choices not available yet."
- Catatan "Prototype stats" dan daftar TUNED_CLASSES dihapus. Gantinya: Fighter "Only Second Wind is active for now.", kelas lain "Class features not active yet."

## Tes AI (Godot 4.8, Linux)
- Semua 108 kombinasi kelas/ras: HP, attack bonus, damage, AC, range, movement sama dengan `stat_builder.build`.
- 1280x720: tiga kombinasi dicek lewat screenshot, teks tidak terpotong.
- `run_stat_tests.gd`: 12 tes, 5704 pemeriksaan, Gagal: 0.
- `run_tests.gd`: masih gagal karena tes lama (T-039). Jumlah gagal sama dengan dan tanpa perubahan ini (21 pada dua kali jalan berurutan); sempat 23 sekali, tampaknya karena dadu tidak di-seed.
- Belum diuji di HP.

## Checklist tes user
- [ ] Fighter Human: HP 12, ATTACK BONUS +5, DAMAGE 1d8+3, AC 18, sama dengan kartu di combat
- [ ] Tidak ada DEFENSE dan "Prototype"
- [ ] Barbarian Halfling: ada tanda disadvantage
- [ ] Half-Elf: +2 CHA dan catatan pilihan ability
- [ ] HP: semua teks terbaca, tombol bawah tidak terpotong

## Keputusan baru
Tidak ada dari user.

## Sisa / risiko
- DEV-3: `attack` dan `defense` lama di `game_manager.gd` tidak lagi dibaca character_select; cek pembaca lain sebelum dihapus.
- DEV-4 (T-039): pesan gagal "Elf tetap +1 attack" masih dari aturan lama.
- Damage cantrip tampil "1d10+0" (format dari `game_manager.gd`).
