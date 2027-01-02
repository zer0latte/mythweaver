# TK-007: Laporan kesesuaian spell dengan SRD 5.1 (DEV-4)

Basis: commit f6c8177. Godot 4.8 stable Linux, headless. Pembanding data: dataset SRD 5.1 (github.com/5e-bits/5e-database).

## Ringkasan
- 16 spell di `spell_database.gd`: level, class, casting time, range, durasi, concentration, komponen, attack/save, dice, tipe damage, dan area sesuai SRD. Perbedaan ada di perilaku `main.gd`.
- 2 bug sudah diotomatisasi dan **sengaja gagal**: `run_tests.gd` = 88 tes, 1861 pemeriksaan, **Gagal 3** (test_87: 2, test_88: 1), sama di 4 run. `run_stat_tests.gd`: 12 tes, 5704, Gagal 0.

## Per spell
Prioritas: T = tinggi, S = sedang, R = rendah, - = tidak perlu tindakan.

| Spell | Aturan SRD | Di game | Status | Prioritas |
|---|---|---|---|---|
| Fire Bolt | ranged spell attack, 1d10 fire, 120 ft | sama | sesuai | - |
| Sacred Flame | DEX save, 1d8, cover tidak membantu | sama; cover belum ada di game | sesuai | - |
| Eldritch Blast | spell attack, 1d10 force | sama; Agonizing/Repelling dari invocation | sesuai | - |
| Vicious Mockery | WIS save, 1d4, disadvantage serangan berikutnya | sama | sesuai | - |
| Produce Flame | Self, bisa dilempar 30 ft saat cast; menyala 10 menit | hanya lemparan; cahaya dan lempar di giliran lain tidak ada | beda | R |
| Ray of Frost | 1d8, speed -10 ft sampai awal giliranmu | -2 petak (adaptasi) | sesuai | - |
| Magic Missile | 3 dart, boleh dibagi ke beberapa target | semua ke 1 target | beda | S |
| Healing Word | bonus action, 1d4+mod, bisa ke makhluk 0 HP | kawan tumbang tidak bisa dipilih (T-104) | beda | R |
| Cure Wounds | touch, 1d8+mod, bisa ke makhluk 0 HP | sama seperti Healing Word | beda | R |
| Guiding Bolt | 4d6, advantage serangan berikutnya sampai akhir giliranmu berikutnya | sama | sesuai | - |
| Thunderwave | semua makhluk di cube 15 ft, CON save, dorong 10 ft | hanya musuh; kawan aman (test_87) | beda | S |
| Burning Hands | semua makhluk di cone 15 ft, DEX save | hanya musuh; kawan aman (test_87) | beda | S |
| Bless | 3 target, +1d4 attack dan save, concentration 1 menit | target dipilih otomatis; 10 ronde | sesuai | - |
| Shield | reaction, +5 AC sampai awal giliranmu, menahan Magic Missile | otomatis bila mengubah hasil; musuh belum punya Magic Missile | sesuai | - |
| Hellish Rebuke | reaction, DEX save, 2d10 | otomatis, bisa dimatikan | sesuai | - |
| Hunter's Mark | +1d6 damage senjata; pindah mark = bonus action, bukan casting | pindah dihitung casting: spell berslot ditolak di giliran itu (test_88) | beda | S |

Catatan Burning Hands/Thunderwave: Wizard Evocation level 2 punya Sculpt Spells yang boleh melindungi kawan. Bug-nya berlaku untuk level 1 dan class lain.

## Aturan umum
| Aturan | Di game | Status | Prioritas |
|---|---|---|---|
| Concentration: satu aktif; DC 10 atau setengah damage; hilang saat 0 HP | sama (test_85) | sesuai | - |
| Concentration antar encounter (Hunter's Mark 1 jam) | hilang saat ganti encounter | beda | R |
| Spell bonus action + cantrip | sama, dua arah (test_84) | sesuai | - |
| Reaction sekali per ronde (berbagi dengan opportunity attack) | sama (test_85 untuk spell) | sesuai | - |
| Disadvantage spell attack di sebelah musuh | ada (test_83) | sesuai | - |
| Slot level 1 per class, Pact slot level 1-2 | sama (test_86) | sesuai | - |
| Slot level 2 ke atas | hanya slot level 1 yang dihitung (`_level_1_slots`) | belum | R untuk alur level 1-2; T bila level 3 dibuka |
| Upcast | data ada, `main.gd` tidak memakainya | belum | sama seperti di atas |
| Cover | tidak ada | belum | S |
| Conditions (prone, frightened, dll.) | belum ada sistem umum | belum | S |
| Komponen V/S/M (tangan bebas, silence) | tidak dicek | belum | R |
| Spell known/prepared | semua spell class terbuka | beda (disengaja menurut komentar kode) | R |

## Untuk PM
1. `range_tiles` di data (kebanyakan 4) tidak dipakai; game memakai `range_ft`/5 (120 ft = 24 petak). Sesuai SRD, tapi komentar data bilang adaptasinya 4 petak. Mana yang dimaksud?
2. Friendly fire: mau diterapkan sesuai SRD, atau dicatat sebagai adaptasi? Kalau adaptasi, test_87 perlu dibalik.
3. Selama bug belum diperbaiki, `run_tests.gd` tidak akan Gagal 0.

## Batasan
- Perilaku diperiksa dari kode; yang diotomatisasi hanya yang disebut dengan nomor tes. Tampilan dan sentuhan tidak dicek.
- Hanya spell yang tersambung ke combat; `spell_catalog.gd` tidak termasuk.
