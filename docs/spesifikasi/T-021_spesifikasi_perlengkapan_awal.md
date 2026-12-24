# T-021 - Spesifikasi: Bonus Half-Elf, Perlengkapan Awal, Jangkauan
DES-1, 24 Des 2026. Sumber: SRD 5.1 (CC-BY-4.0), data repo di bd507b6 (sudah dicocokkan dengan docs/RENCANA_DATABASE.md).
Keputusan 1-5 disetujui user. Tanda [PUTUSKAN n] = menunggu user.

## 1. Bonus Half-Elf
- Otomatis: Charisma +2.
- Pilih 2 ability BERBEDA selain Charisma, masing-masing +1 (Str, Dex, Con, Int, Wis).
- Skill Versatility: pilih 2 skill berbeda, tidak boleh dobel dengan skill dari kelas/background.
- UI: muncul setelah ras Half-Elf dipilih; 5 tombol ability + daftar 18 skill; penghitung "0/2"; tombol lanjut aktif bila 2/2 dan 2/2.
  Tombol minimal 48 dp. Ganti ras = pilihan direset. Teks pakai tr().
- Data: race_choices = {"ability_bonus": ["dexterity","constitution"], "skills": ["perception","stealth"]}
- Ability score dan skill belum ada di game, jadi pilihan ini belum berefek di combat.
- DIPUTUSKAN: layar pilihan ini dibuat setelah ability score ada.

## 2. Senjata dan armor awal (satu set tetap per kelas)
| Kelas | Senjata | Damage | Armor | Jangkauan (tile): sekarang -> usulan |
|---|---|---|---|---|
| Barbarian | Greataxe | 1d12 | tanpa armor (10+Dex+Con) | 1 -> 1 |
| Bard | Rapier | 1d8 | Leather (11+Dex) | 2 -> 1 |
| Cleric | Mace | 1d6 | Scale Mail (14+Dex maks 2) + Shield (+2) | 2 -> 1 |
| Druid | Scimitar | 1d6 | Leather (11+Dex) + Shield kayu (+2) | 3 -> 1 |
| Fighter | Longsword | 1d8 | Chain Mail (16) + Shield (+2) | 1 -> 1 |
| Monk | Shortsword | 1d6 | tanpa armor (10+Dex+Wis) | 1 -> 1 |
| Paladin | Longsword | 1d8 | Chain Mail (16) + Shield (+2) | 1 -> 1 |
| Ranger | Longbow | 1d8 | Scale Mail (14+Dex maks 2) | 4 -> 4 |
| Rogue | Rapier | 1d8 | Leather (11+Dex) | 2 -> 1 |
| Sorcerer | Fire Bolt (cantrip) | 1d10 | tanpa armor (10+Dex) | 4 -> 4 |
| Warlock | Eldritch Blast (cantrip) | 1d10 | Leather (11+Dex) | 4 -> 4 |
| Wizard | Fire Bolt (cantrip) | 1d10 | tanpa armor (10+Dex) | 4 -> 4 |

- Damage dan rumus AC disimpan sebagai data dulu. Angka attack/defense/AC di game_manager.gd TIDAK diubah sampai T-015.
- DIPUTUSKAN: Bard dan Druid menyerang melee. Cleric memakai Mace (melee), Sacred Flame menyusul saat sistem spell ada.
- DIPUTUSKAN: Rogue memakai Rapier, jarak 1.
- DIPUTUSKAN: Sorcerer, Warlock, Wizard memakai cantrip sebagai serangan dasar (data dulu).

## 3. Jangkauan di peta
- 1 tile = 5 ft. Jarak = max(|dx|, |dy|), diagonal dihitung 1 (sama dengan kode sekarang).
- Melee = 1 (8 tile sekitar). Jarak jauh = 4 dan wajib line of sight (sudah berlaku).
- Angka SRD (misalnya Longbow 150 ft = 30 tile) dipadatkan karena peta hanya 18x12.
- Belum dibuat: long range, lempar, reach, disadvantage saat musuh menempel.
- DIPUTUSKAN: serangan jarak jauh = 4 tile. Pengecualian di bagian 4 (Poison Spray).

## 4. Cantrip (contoh pool; jumlah yang dibawa ikut bagian 5)
Caster = Bard, Cleric, Druid, Sorcerer, Warlock, Wizard. Paladin dan Ranger belum punya spell di level 1.
Murni SRD 5.1, tanpa cantrip buatan sendiri. DEV-3 cocokkan dengan PDF.

| Kelas | Serangan 1 | Serangan 2 | Support 1 | Support 2 |
|---|---|---|---|---|
| Bard | Vicious Mockery | - | True Strike | Minor Illusion |
| Cleric | Sacred Flame | - | Guidance | Spare the Dying |
| Druid | Produce Flame | Poison Spray | Guidance | Resistance |
| Sorcerer | Fire Bolt | Chill Touch | True Strike | Light |
| Warlock | Eldritch Blast | Chill Touch | True Strike | Minor Illusion |
| Wizard | Fire Bolt | Ray of Frost | Mage Hand | Light |

### Serangan
| Cantrip | Damage | Jarak (tile) | Penentu kena | Efek |
|---|---|---|---|---|
| Fire Bolt | 1d10 api | 4 | serangan spell | - |
| Eldritch Blast | 1d10 force | 4 | serangan spell | - |
| Ray of Frost | 1d8 dingin | 4 | serangan spell | gerak target -2 tile 1 giliran |
| Chill Touch | 1d8 nekrotik | 4 | serangan spell | target tidak bisa pulih 1 giliran |
| Produce Flame | 1d8 api | 4 | serangan spell | - |
| Poison Spray | 1d12 racun | 2 | save CON | - |
| Sacred Flame | 1d8 radiant | 4 | save DEX | - |
| Vicious Mockery | 1d4 psikis | 4 | save WIS | serangan berikut target disadvantage |

### Support
| Cantrip | Efek | Bisa dipakai setelah ada |
|---|---|---|
| True Strike | advantage pada serangan berikutnya ke target | advantage |
| Guidance | +1d4 pada 1 ability check | ability check |
| Resistance | +1d4 pada 1 saving throw | saving throw |
| Spare the Dying | menstabilkan makhluk 0 HP | death save dan sekutu |
| Minor Illusion | ilusi suara/benda untuk pengalih | exploration |
| Light | menerangi area | pencahayaan/exploration |
| Mage Hand | memanipulasi benda dari jauh | interaction |

- Semua cantrip: action, tanpa slot. Serangan spell = d20 + mod ability + proficiency; save DC = 8 + mod + proficiency.
- Belum ada support yang bisa berfungsi di combat sekarang. Simpan sebagai data dulu.
- DIPUTUSKAN: jumlah cantrip dan spell mengikuti SRD 5.1 (bagian 5).

## 5. Jumlah cantrip dan spell (SRD 5.1)
Format: cantrip / spell. W, I, C = modifier Wisdom, Intelligence, Charisma. Total siap pakai minimal 1.
- Bard, Sorcerer, Warlock, Ranger: spell yang dikuasai (known).
- Cleric, Druid, Paladin: spell yang disiapkan, diganti setelah long rest. Spell domain/oath tidak dihitung.
- Wizard: angka = spell disiapkan; spellbook berisi 6 di level 1, +2 tiap level.

| Lv | Bard | Cleric | Druid | Sorcerer | Warlock | Wizard | Ranger | Paladin |
|---|---|---|---|---|---|---|---|---|
| 1 | 2 / 4 | 3 / W+1 | 2 / W+1 | 4 / 2 | 2 / 2 | 3 / I+1 | - | - |
| 2 | 2 / 5 | 3 / W+2 | 2 / W+2 | 4 / 3 | 2 / 3 | 3 / I+2 | 2 | C+1 |
| 3 | 2 / 6 | 3 / W+3 | 2 / W+3 | 4 / 4 | 2 / 4 | 3 / I+3 | 3 | C+1 |
| 4 | 3 / 7 | 4 / W+4 | 3 / W+4 | 5 / 5 | 3 / 5 | 4 / I+4 | 3 | C+2 |
| 5 | 3 / 8 | 4 / W+5 | 3 / W+5 | 5 / 6 | 3 / 6 | 4 / I+5 | 4 | C+2 |
| 6 | 3 / 9 | 4 / W+6 | 3 / W+6 | 5 / 7 | 3 / 7 | 4 / I+6 | 4 | C+3 |
| 7 | 3 / 10 | 4 / W+7 | 3 / W+7 | 5 / 8 | 3 / 8 | 4 / I+7 | 5 | C+3 |
| 8 | 3 / 11 | 4 / W+8 | 3 / W+8 | 5 / 9 | 3 / 9 | 4 / I+8 | 5 | C+4 |
| 9 | 3 / 12 | 4 / W+9 | 3 / W+9 | 5 / 10 | 3 / 10 | 4 / I+9 | 6 | C+4 |
| 10 | 4 / 14 | 5 / W+10 | 4 / W+10 | 6 / 11 | 4 / 10 | 5 / I+10 | 6 | C+5 |
| 11 | 4 / 15 | 5 / W+11 | 4 / W+11 | 6 / 12 | 4 / 11 | 5 / I+11 | 7 | C+5 |
| 12 | 4 / 15 | 5 / W+12 | 4 / W+12 | 6 / 12 | 4 / 11 | 5 / I+12 | 7 | C+6 |
| 13 | 4 / 16 | 5 / W+13 | 4 / W+13 | 6 / 13 | 4 / 12 | 5 / I+13 | 8 | C+6 |
| 14 | 4 / 18 | 5 / W+14 | 4 / W+14 | 6 / 13 | 4 / 12 | 5 / I+14 | 8 | C+7 |
| 15 | 4 / 19 | 5 / W+15 | 4 / W+15 | 6 / 14 | 4 / 13 | 5 / I+15 | 9 | C+7 |
| 16 | 4 / 19 | 5 / W+16 | 4 / W+16 | 6 / 14 | 4 / 13 | 5 / I+16 | 9 | C+8 |
| 17 | 4 / 20 | 5 / W+17 | 4 / W+17 | 6 / 15 | 4 / 14 | 5 / I+17 | 10 | C+8 |
| 18 | 4 / 22 | 5 / W+18 | 4 / W+18 | 6 / 15 | 4 / 14 | 5 / I+18 | 10 | C+9 |
| 19 | 4 / 22 | 5 / W+19 | 4 / W+19 | 6 / 15 | 4 / 15 | 5 / I+19 | 11 | C+9 |
| 20 | 4 / 22 | 5 / W+20 | 4 / W+20 | 6 / 15 | 4 / 15 | 5 / I+20 | 11 | C+10 |

### Spell slot (urut level spell 1, 2, 3, dst.)
Slot pulih setelah long rest; Warlock setelah short atau long rest. Warlock juga dapat Mystic Arcanum di level 11, 13, 15, 17.

| Lv | Bard/Cleric/Druid/Sorcerer/Wizard | Paladin/Ranger | Warlock |
|---|---|---|---|
| 1 | 2 | - | 1 slot lv 1 |
| 2 | 3 | 2 | 2 slot lv 1 |
| 3 | 4,2 | 3 | 2 slot lv 2 |
| 4 | 4,3 | 3 | 2 slot lv 2 |
| 5 | 4,3,2 | 4,2 | 2 slot lv 3 |
| 6 | 4,3,3 | 4,2 | 2 slot lv 3 |
| 7 | 4,3,3,1 | 4,3 | 2 slot lv 4 |
| 8 | 4,3,3,2 | 4,3 | 2 slot lv 4 |
| 9 | 4,3,3,3,1 | 4,3,2 | 2 slot lv 5 |
| 10 | 4,3,3,3,2 | 4,3,2 | 2 slot lv 5 |
| 11 | 4,3,3,3,2,1 | 4,3,3 | 3 slot lv 5 |
| 12 | 4,3,3,3,2,1 | 4,3,3 | 3 slot lv 5 |
| 13 | 4,3,3,3,2,1,1 | 4,3,3,1 | 3 slot lv 5 |
| 14 | 4,3,3,3,2,1,1 | 4,3,3,1 | 3 slot lv 5 |
| 15 | 4,3,3,3,2,1,1,1 | 4,3,3,2 | 3 slot lv 5 |
| 16 | 4,3,3,3,2,1,1,1 | 4,3,3,2 | 3 slot lv 5 |
| 17 | 4,3,3,3,2,1,1,1,1 | 4,3,3,3,1 | 4 slot lv 5 |
| 18 | 4,3,3,3,3,1,1,1,1 | 4,3,3,3,1 | 4 slot lv 5 |
| 19 | 4,3,3,3,3,2,1,1,1 | 4,3,3,3,2 | 4 slot lv 5 |
| 20 | 4,3,3,3,3,2,2,1,1 | 4,3,3,3,2 | 4 slot lv 5 |

## Data usulan (untuk DEV-3)
ITEM = {id, name, type: weapon|armor|shield|cantrip, damage_die, range_tiles, ac_base, dex_cap, ac_bonus}
CLASS_STARTING_EQUIPMENT[kelas] = {weapon_id, armor_id, shield_id}

## Kriteria selesai (saat diimplementasi)
- [ ] 12 kelas punya satu set yang sesuai proficiency di class_database.gd
- [ ] Jangkauan highlight dan serangan sama dengan tabel yang disetujui
- [ ] Senjata/armor tampil di detail karakter
- [ ] Kelas tanpa armor tidak diberi item armor
- [ ] Jumlah cantrip/spell yang bisa dipilih sesuai bagian 5
