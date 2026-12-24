# Rencana database race & class (SRD 5.1) dan jembatannya

## Prinsip
- Satu sumber angka: database -> stat_builder -> game_manager -> combat.
- Acuan SRD 5.1 (CC-BY-4.0). DEV-3 wajib mencocokkan setiap angka dengan PDF resmi.
- Data boleh dikerjakan sekarang (tidak dipakai combat). Sakelar ke combat SETELAH Playtest 0, bersama damage dice.

## Data race (cek ulang ke PDF)
| Race (subrace SRD) | Bonus ability | Speed |
|---|---|---|
| Dwarf (Hill) | CON+2, WIS+1; HP +1 per level | 25 |
| Elf (High) | DEX+2, INT+1 | 30 |
| Halfling (Lightfoot) | DEX+2, CHA+1 | 25 |
| Human | semua +1 | 30 |
| Dragonborn | STR+2, CHA+1 | 30 |
| Gnome (Rock) | INT+2, CON+1 | 25 |
| Half-Elf | CHA+2, dua ability lain +1 | 30 |
| Half-Orc | STR+2, CON+1 | 30 |
| Tiefling | CHA+2, INT+1 | 30 |

## Data class (12)
Per class: hit die (sudah ada), urutan standard array (15,14,13,12,10,8), senjata awal (damage, jangkauan),
armor awal (rumus AC), ability serang, fitur level 1 dan 2.

## Jembatan: scripts/systems/stat_builder.gd
build(class_id, race_id, level) -> { max_hp, ac, attack_bonus, damage_dice, damage_bonus, attack_range, movement }
- HP level 1 = hit die penuh + mod CON
- attack_bonus = mod ability + proficiency (+2 di level 1-4)
- movement = speed / 5 (tile)

## Tahap
| Tiket | Akun | Isi | Selesai bila |
|---|---|---|---|
| T-021 | DES-1 | spesifikasi: pilihan bonus Half-Elf, senjata/armor awal, batas jangkauan di peta | disetujui user |
| T-022 | DEV-3 | lengkapi race_database | tes data lolos |
| T-023 | DEV-3 | lengkapi class_database | tes data lolos |
| T-024 | DEV-3 + DEV-4 | stat_builder.gd + tes, belum disambungkan | 9 race x 12 class terhitung |
| T-025 | DEV-1 + DEV-3 + DEV-4 | sakelar: d20 vs AC, damage dice, angka musuh ke SRD, hapus profil lama | tes dan playtest lolos |
| T-026 | DEV-1 + DEV-2 | leveling 1 -> 2 | naik level di game |

## Risiko
- Angka sekarang jauh lebih tinggi dari SRD (Fighter HP 24). Sakelar mengubah keseimbangan, jadi pemain dan musuh harus pindah bersamaan.
- Caster tanpa spell akan lemah. Butuh tiket spell tersendiri.
- Saat ada exploration, Second Wind harus pulih lewat rest, bukan per combat.
