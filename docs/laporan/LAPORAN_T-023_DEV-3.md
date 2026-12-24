# LAPORAN T-023: lengkapi class_database

**ID:** T-023 | **Akun:** DEV-3 | **Tanggal:** 24 Des 2026 | **Commit basis:** d05b52d
**File diubah:** `scripts/data/class_database.gd` | **Commit:** belum | **Hasil tes user:** belum

## Isi (12 kelas)
- `level_2_features`, `standard_array`, `skill_choices`, `starting_equipment`, `attack_abilities`, `unarmored_ac_abilities`.
- Spellcaster: `spellcasting_ability`, `spell_mode`, `cantrip_options`, `cantrips_known`, `spells_known` atau `prepared_level_factor`, `spell_slots` / `pact_slots`, `spellbook` (Wizard), level 1-20 sesuai T-021 bagian 5.
- `ITEM_DATABASE` baru di file yang sama: 7 senjata, 3 armor, 1 shield, 15 cantrip.
- Key lama tidak diubah. Belum disambungkan ke combat.

## Verifikasi
Pembanding: dataset https://github.com/5e-bits/5e-database (transkripsi SRD 2014, **bukan PDF resmi**).
- Hit die, saving throw, pilihan skill, cantrip, spell known, dan spell slot level 1-20: 0 perbedaan.
- Fitur level 2: cocok (nama diringkas).
- Damage senjata, rumus armor, damage die dan save cantrip: cocok.

## Adaptasi (bukan angka SRD)
- Jangkauan mengikuti T-021: melee 1, jarak jauh 4, Poison Spray 2.
- Standard array per kelas: susunan T-027.

## Tes AI (Godot 4.8 headless)
- `tests/run_tests.gd`: 36 tes, 151 pemeriksaan, Gagal: 0.
- Cek data sementara: 12 kelas, 26 item, semua ID perlengkapan/cantrip ada, larik 20 elemen. Tes tetap di `tests/` belum ada (wilayah DEV-4).

## Checklist tes user
- [ ] Tes otomatis: `Gagal: 0`
- [ ] Character select: 12 kelas tampil seperti sebelumnya.
- [ ] Commit, saran pesan: `[DEV-3][T-023] lengkapi class_database SRD 5.1`

## Untuk T-024 / PM
- `range_tiles: 0` pada cantrip support = belum ditentukan T-021.
- Efek support dan efek tambahan cantrip belum dimodelkan (kecuali penalti gerak Ray of Frost).
- Nama ability ditulis lengkap ("Strength"), sama dengan race_database; T-027 mengusulkan singkatan (str, dex). Sepakati saat T-024.
