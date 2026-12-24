# LAPORAN T-022: lengkapi race_database

**ID:** T-022 | **Akun:** DEV-3 | **Tanggal:** 24 Des 2026 | **Commit basis:** bd507b6
**File diubah:** `scripts/data/race_database.gd` | **Commit:** belum | **Hasil tes user:** belum

## Perbandingan dengan tabel rencana
**Tidak ada angka yang berbeda.** Bonus ability, speed, dan HP +1/level Hill Dwarf untuk 9 race cocok dengan SRD 5.1.
Sumber: https://media.wizards.com/2023/downloads/dnd/SRD_CC_v5.1.pdf (bagian Races).

## Yang ditambahkan
- Field: `subrace`, `size`, `speed_ft`, `ability_bonuses`, `darkvision_ft`, `languages`, `extra_languages`.
- Field opsional (baca dengan `.get()`): `ability_choice`, `skill_choices`, `skill_proficiencies`, `weapon_proficiencies`, `bonus_cantrips`, `hp_bonus_per_level`, `damage_resistances`.
- Trait yang tadinya kurang: Elf (Elf Weapon Training, Cantrip, Extra Language), Dwarf (Dwarven Toughness), Halfling (Naturally Stealthy), Gnome (Artificer's Lore, Tinker).
- `stat_adjustment_note` dihapus (digantikan data; tidak dipakai kode mana pun).

Belum disambungkan ke combat. `movement` tidak berubah.

## Belum dimodelkan sebagai data
Efek trait (mis. Breath Weapon, Lucky, Infernal Legacy), pilihan ancestry Dragonborn (menentukan resistance), pilihan tool Dwarf.

## Tes AI (Godot 4.8 headless)
- `tests/run_tests.gd`: 29 tes, 117 pemeriksaan, Gagal: 0.
- Sembilan race termuat. Belum ada tes data khusus race di `tests/` (wilayah DEV-4).

## Checklist tes user
- [ ] Tes otomatis: `Gagal: 0`
- [ ] Character select: klik Elf dan Dwarf, pastikan daftar trait yang lebih panjang tidak terpotong.
- [ ] Commit, saran pesan: `[DEV-3][T-022] lengkapi race_database SRD 5.1`

## Temuan di luar tiket (untuk PM)
- **Bug teks:** `character_select.gd` masih menampilkan "Prototype combat bonus: +1 Attack, +1 Range" untuk Elf, padahal range sudah 0 sejak T-009. Wilayah DEV-2.
- "Versatile" pada Human bukan trait SRD. Dipertahankan supaya tampilan tidak kosong; hapus jika mau murni SRD.
- `RACE_COMBAT_PROFILES` (bonus prototipe) berbeda dari SRD. Baru diganti saat T-025.
- T-021: Half-Elf perlu keputusan cara memilih dua bonus +1.
