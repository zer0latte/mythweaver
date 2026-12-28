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

# PEMBARUAN 27 Des 19:23
Keputusan: Druid kembali quarterstaff dua tangan (tanpa shield). Pendant merah diterima. 02b dipakai saat bicara
dengan Bram (S2A, mulai GATE_02); 10 dipakai di S5A (menggantikan latar campfire di naskah).

## T-112 | DEV-1 | HP saat RETRY (kerjakan sebelum T-104)
File: scripts/main/main.gd. Sekarang _on_restart_pressed memanggil update_character_data() sehingga HP penuh.
- Saat combat adventure dimulai, simpan salinan player_data dan inventory (static var di main.gd).
- RETRY memulihkan salinan itu (HP, slot, Second Wind sama seperti saat masuk combat).
- Combat non-adventure tidak berubah.
Selesai: [ ] terluka di E1, mati di E2, RETRY -> HP sama dengan saat masuk E2 [ ] slot juga sama [ ] sesudah S5 HP penuh.

## T-111 | DEV-2 | kartu pilih adventure (sebelum T-106)
File: scripts/main/main_menu.gd (add_card, open_adventures).
Judul besar; baris tag + kesulitan + level berwarna berbeda; ringkasan rata kiri, bisa turun baris.
Baca field "difficulty" dan "levels" dengan .get() supaya aman bila belum ada.
Selesai: [ ] tiga info terbaca di HP [ ] kartu coming soon tetap redup.

## T-105 tambahan | DEV-3 | commit pertama, terpisah
- weapon_database: Druid quarterstaff dua tangan 1d8, tanpa shield.
- ADVENTURES ashford_lantern: "tag":"Tutorial", "difficulty":"Easy", "levels":"Level 1-2", "summary":
  "Goblins seized the keep and put out its lantern. Climb the hill, reclaim the flame-stone, and bring back
  the light before the dead wake."
Sesudah itu lanjut adegan dari docs/NASKAH_PT1.md.

## T-104 tambahan | DEV-1
Token goblin_archer dan skeleton_archer memakai token_goblin_archer_01 dan token_skeleton_archer_01.

## T-110 | DEV-4 | perbarui tes
File: tests/. Sesudah commit pertama DEV-3. test_01/40/41/42/44 mengikuti senjata dan AC baru. Selesai: Gagal 0.

# SPRINT PENUTUP PT1 (28 Des 2026)
Stat block archer goblin/skeleton tetap SRD (bonus serangan dan damage tidak diubah).

## Gelombang A (sekarang)
### T-115 | DEV-4 | test_57
File: tests/. Naskah S4 sekarang 2 baris; lanjutkan baris sebelum mengecek lemparan. Selesai: Gagal 0.
### T-114 | DEV-3 | jarak archer SRD
File: scripts/data/enemy_database.gd. goblin_archer dan skeleton_archer: shortbow 80 ft = attack_range 16.
Cek main.gd (hanya dibaca) apakah long range perlu field lain; lapor bila perlu. Stat lain tetap.
### T-107 | DEV-1 | 3 map combat
File: main.gd, data map. E1 map_ashford_road_01, E2 map_fortress_ruins_01, E3 map_ashford_tower_01 (grid 18x12).
Mulai dari E2, serahkan, baru E1 dan E3. Selesai: [ ] gambar tampil pas grid [ ] rintangan cocok [ ] spawn tidak di rintangan.
### T-108 | DEV-2 | dadu d20 3D
File: scene/script dadu baru, combat_hud.gd. Antarmuka: play_d20(final_value) lalu signal dice_finished.
Bisa di-skip dengan tap; ringan untuk renderer Compatibility. Hanya untuk lemparan pemain.

## Gelombang B
| ID | Akun | Isi |
|---|---|---|
| T-116 | DEV-1 | panggil play_d20 dari combat (sesudah T-107 + T-108) |
| T-077 | DEV-3, lalu DEV-2 | auto-save di tiap pergantian adegan + tombol Continue (satu slot) |
| T-076 | DEV-2 | HUD: panel Movement tidak menutupi unit |
| T-078 | DEV-5 | SFX serangan, dadu, tombol, menang, kalah |

## Gelombang C
T-109 (DEV-4 tes alur penuh + keseimbangan), T-070 build Android + Windows (DEV-5), Playtest 1 di HP.

# GELOMBANG B (28 Des 03:29)
Selesai: T-107 bagian E2, T-108 (belum tersambung), T-114, T-115.

## Sekarang
### T-117 | DEV-4 | test_02
File: tests/. Jarak archer sekarang 16 (T-114). Selesai: Gagal 0.
### T-107b + T-116 | DEV-1 | File: main.gd, data map
Commit 1: map E1 (map_ashford_road_01) dan E3 (map_ashford_tower_01) dengan rintangan.
Commit 2: lemparan pemain memanggil hud.play_d20(angka tanpa bonus) lalu await hud.dice_finished; damage, log,
giliran sesudah await. Cara pakai: LAPORAN_T-108. Selesai: [ ] 3 map pas [ ] input tidak dobel saat dadu tampil.
### T-077a | DEV-3 | simpan/muat
File: scripts/systems/game_manager.gd. save_game(), load_game() -> bool, has_save(), delete_save() ke user://
(satu slot): karakter, HP, slot, Second Wind, inventory, adventure_scene_id, player_first, level.
File rusak atau tidak ada tidak boleh crash.

## Sesudahnya
### T-077b + T-076 | DEV-2 | bergantung T-077a
prologue.gd: save_game() saat masuk tiap adegan dan sebelum pindah ke combat; hapus save setelah ending.
main_menu.gd: tombol Continue bila has_save(). Lapor bila main.gd menimpa HP hasil muat.
combat_hud.gd (commit terpisah): panel Movement tidak menutupi unit.
### T-078 | DEV-5 | SFX dadu + tombol
File: sfx.gd (suara buatan seperti yang sudah ada); izin memanggilnya di dice_d20.gd.
### Lalu: T-109 (DEV-4), T-070 build (DEV-5), Playtest 1.

## Tambahan T-076 (28 Des 04:24) | DEV-2
Notifikasi narasi (baris hasil d20) dan combat kurang terlihat: beri panel latar gelap + bingkai, teks lebih besar,
warna beda untuk SUCCESS/FAIL dan hit/miss, tahan cukup lama. File: prologue.gd, combat_hud.gd (bila teksnya
digambar di main.gd, lapor; jadi tiket DEV-1). Selesai: [ ] terbaca di HP di atas gambar terang dan gelap.
