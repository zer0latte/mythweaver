# TIKET PLAYTEST 1 (27 Des 2026)
Bahan cerita: LORE_ASHFORD_v3.md. Satu file satu pemilik. Akun menyerahkan file + LAPORAN; director commit + push.

## Keputusan yang berlaku
- E1: 1 goblin scout, tanpa ally. E2 (Bram): Perception berhasil = 1 scout + 1 skeleton archer (pemain duluan),
  gagal = 2 scout + 1 skeleton archer. E3 (Maren): goblin boss + goblin archer.
- Persuasion DC 12: berhasil = 1 potion, disimpan di inventory (belum ada layar inventory).
- Jarak mengikuti SRD: tile = feet / 5. Grid 18x12. Ranged kena disadvantage bila ada musuh menempel.
- Senjata per class = damage maksimum tertinggi. Ranger longbow. Halfling/Gnome: Barbarian battleaxe 2 tangan,
  Fighter/Paladin longsword 2 tangan, Ranger shortbow. Dwarf Cleric warhammer 2 tangan. Dua tangan = tanpa shield.
- Dadu d20 3D hanya untuk pemain. Dialog: tap, dengan tombol auto, percepat, skip.

## Gelombang 1 (boleh paralel)
| ID | Akun | File | Selesai bila |
|---|---|---|---|
| T-100 | DEV-2 | character_select.gd | potret terbaca otomatis dari nama file; face_center standar + pengecualian; tidak perlu daftar manual |
| T-101 | DEV-3 | scripts/data/ (weapon_database, item_database), game_manager.gd | tabel senjata + penyesuaian ras; jarak dalam feet; inventory [{id, qty}] + potion; AC tanpa shield bila dua tangan |
| T-102 | DES-1 | docs/NASKAH_PT1.md | naskah Inggris ber-ID dari lore v3 (maks 180 karakter), speaker, latar tiap adegan, spek chat bubble |
| T-103 | GPT/ALT-1 | assets/ | illustration_ashford_02_gate (ganti), 07_village, 08_warden_office, 09_pendant_fade; token_goblin_archer_01; map_ashford_road_01, map_ashford_tower_01 |

## Gelombang 2
| ID | Akun | File | Bergantung | Selesai bila |
|---|---|---|---|---|
| T-104 | DEV-1 | main.gd | T-101 | weapon attack terpisah dari cantrip; jarak feet/5; disadvantage ranged; spell bonus di BONUS ACTION; support ke ally (Bless maks 3). Satu commit per butir |
| T-105 | DEV-3 | adventure_database.gd | T-102 | adegan desa, kantor, pendant; Persuasion + potion; E2 bercabang; Bram |
| T-106 | DEV-2 | prologue.gd, combat_hud.gd | T-102 | chat bubble + token; auto/percepat/skip |

## Gelombang 3
| ID | Akun | File | Selesai bila |
|---|---|---|---|
| T-107 | DEV-1 | main.gd, data map | 3 map combat; rintangan cocok dengan gambar (mulai dari E2) |
| T-108 | DEV-2 | dice scene baru, combat_hud.gd | d20 3D mendarat di angka hasil game; bisa di-skip |
| T-109 | DEV-4 | tests/ | tes alur dan senjata; Gagal 0; uji keseimbangan E2/E3 |

## Gelombang 4
T-076 HUD v2, T-077 save/load, T-078 SFX, T-070 build Android + Windows, lalu PLAYTEST 1 di HP.

# PETA JALAN SPELL (sesudah Playtest 1)
| Tahap | Isi | Syarat |
|---|---|---|
| SP-0 | Skema data + pola efek (damage, heal, buff, kondisi, area, utilitas), concentration, saving throw | DES-1 + DEV-3 |
| SP-1 | Lengkapi cantrip + level 1 SRD 5.1 | SP-0 |
| SP-2 | Level 2 | karakter bisa level 3-4 |
| SP-3 | Level 3 | karakter bisa level 5 |
| SP-4 | Level 4 | karakter bisa level 7 (keputusan level Adv 2 belum ada) |
Spell utilitas (eksplorasi/interaksi) dicatat di database, efeknya menyusul bersama fase eksplorasi.
