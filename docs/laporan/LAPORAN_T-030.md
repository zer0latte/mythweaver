# LAPORAN T-030: singkatan nama ability

**ID:** T-030 | **Akun:** DEV-2 (mengambil alih dari DEV-3 yang kena limit, atas keputusan user) | **Tanggal:** 24 Des 2026
**Commit basis:** fc84941
**File diubah:** `scripts/data/race_database.gd`, `scripts/data/class_database.gd`, `scripts/main/character_select.gd`
**Commit:** belum; pesan usulan: `[DEV-2][T-030] nama ability jadi str/dex/con/int/wis/cha`
**Hasil tes user:** belum

## Perubahan
- Data: Strength, Dexterity, Constitution, Intelligence, Wisdom, Charisma -> `str`, `dex`, `con`, `int`, `wis`, `cha`. Termasuk `ability_choice.exclude` milik Half-Elf. Angka dan data lain tidak diubah.
- Tampilan: "Primary:" di character select memakai huruf besar (STR, DEX).

## File lain yang membaca field ini
- `scripts/main/character_select.gd`: membaca `primary_abilities` (sudah disesuaikan).
- `scripts/systems/game_manager.gd`: hanya meneruskan data kelas/ras utuh, tidak membaca nama ability. Tidak perlu diubah.
- Pencarian di semua `.gd`: tidak ada pembaca lain untuk `saving_throws`, `ability_bonuses`, atau `ability_choice`.
- T-024 (`stat_builder`) harus memakai kunci singkatan.
- `ability_database.gd` masih menyebut "Constitution" di kalimat `summary` (teks tampilan, bukan kunci). Tidak diubah.

## Tes AI (Godot 4.8 headless)
- 12 kelas dan 9 ras: `primary_abilities`, `saving_throws`, `ability_bonuses`, `ability_choice` hanya berisi singkatan.
- Tampilan: Fighter "STR, DEX", Monk "DEX, WIS", Wizard "INT".
- Tes regresi: 36 tes, 151 pemeriksaan, Gagal: 0.

## Checklist tes user
- [ ] Tes otomatis: `Gagal: 0`
- [ ] Character select: klik beberapa kelas, "Primary:" tampil singkatan huruf besar
- [ ] Ganti ras, stat tetap tampil normal tanpa error merah

## Keputusan baru
User: DEV-2 mengambil alih tugas DEV-3 selama DEV-3 limit (tabel 0B mencatat cadangan DEV-3 = DEV-5; PM perlu tahu).

## Sisa / risiko
- Urutan data berikutnya: T-024.
