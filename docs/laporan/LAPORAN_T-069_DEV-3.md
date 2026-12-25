# LAPORAN T-069: spell_database (bagian spell)

**ID:** T-069 | **Akun:** DEV-3 | **Tanggal:** 25 Des 2026 | **Commit basis:** ad36c29
**File baru:** `scripts/data/spell_database.gd` | **Commit:** belum | **Hasil tes user:** belum
**Status:** spell selesai (16). **"Data adventure" (bagian T-069 di handoff) BELUM dikerjakan.**

## Isi
- Tahap 1 (9): Fire Bolt, Sacred Flame, Eldritch Blast, Vicious Mockery, Produce Flame, Magic Missile, Healing Word, Cure Wounds, Guiding Bolt.
- Tahap 2 (7): Ray of Frost, Thunderwave, Burning Hands, Bless, Shield, Hellish Rebuke, Hunter's Mark.
- Belum disambungkan ke combat. Tidak ada file lain yang diubah.

## Daftar spell per class (hanya 16 spell ini)
| Class | Spell |
|---|---|
| Bard | Cure Wounds, Healing Word, Thunderwave, Vicious Mockery |
| Cleric | Bless, Cure Wounds, Guiding Bolt, Healing Word, Sacred Flame |
| Druid | Cure Wounds, Healing Word, Produce Flame, Thunderwave |
| Paladin | Bless, Cure Wounds |
| Ranger | Cure Wounds, Hunter's Mark |
| Sorcerer | Burning Hands, Fire Bolt, Magic Missile, Ray of Frost, Shield, Thunderwave |
| Warlock | Eldritch Blast, Hellish Rebuke |
| Wizard | Burning Hands, Fire Bolt, Magic Missile, Ray of Frost, Shield, Thunderwave |

## Verifikasi
- Pembanding: dataset https://github.com/5e-bits/5e-database (transkripsi SRD 2014, bukan PDF resmi).
- 22 pasangan class-cantrip di `class_database.gd`: semuanya ada di daftar SRD class itu.
- Damage, jenis damage, dan jangkauan cantrip sama dengan `ITEM_DATABASE`.
- `run_tests.gd`: 55 tes, Gagal: 0. `run_stat_tests.gd`: 12 tes, Gagal: 0.

## Adaptasi prototipe (bukan angka SRD)
Jarak jauh = 4 tile (termasuk Produce Flame, SRD 30 ft), sentuh = 1; cone/cube 15 ft = 3 tile; dorong 10 ft = 2 tile.

## Untuk T-075
- ID `shield` dipakai juga oleh perisai di `ITEM_DATABASE`: ambil spell hanya dari `SPELL_DATABASE`.
- Shield dan Hellish Rebuke adalah reaction. Hellish Rebuke butuh pilihan pemain atau aturan otomatis.
- Bless dan Hunter's Mark butuh concentration.

## Checklist tes user
- [ ] Buka Godot: tidak ada error pada `spell_database.gd`.
- [ ] `run_tests.gd`: Gagal: 0
- [ ] Commit beserta `.uid`, saran pesan: `[DEV-3][T-069] spell_database SRD 5.1`
