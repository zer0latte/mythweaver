# ADVENTURE 2: RITE OF THE DEATH SERVANT - KERANGKA (T-144, PM-2)

Status: USULAN, belum disetujui director. Belum ada kode.
Sumber: LORE_ASHFORD_v3.md bagian 6, Style Bible v2.1, kode dan laporan repo s.d. T-117.
Tanda **[K#]** = perlu keputusan director (daftar di bagian 9).

## 1. Inti cerita
- Pedang Warden Pertama hilang dari crypt. Necromancer ("Si Jubah") akan mempersembahkannya di Kuil Tua untuk memanggil lich.
- Tujuan: tembus Hutan Timur, gagalkan ritual, bawa pulang pedang.
- Lentera menyala (radius 6 mil): di dalam batas cahaya tidak ada goblin, tapi mayat tetap bangkit karena pedang hilang. Di luar batas, goblin masih ada.
- Kuil (±9 mil) di luar jangkauan cahaya.
- Panjang: 4 combat, 1 long rest, 5 ilustrasi wajib + 3 opsional [K1].

## 2. Level dan bekal
- Mulai level 2, naik ke level 3 saat long rest (milestone) [K2].
- Level 3 sekarang hanya menambah HP dan slot spell level 1. Slot level 2, spell level 2, subclass, dan fitur class belum ada. Usul PT2: terima itu dulu, fitur menyusul bertahap.
- Potion dari Persuasion Adv 1 harus terbawa. Di kode sekarang adventure baru mereset level ke 1 dan mengosongkan inventory, jadi perlu sistem bawa karakter [K3].
- Potion belum punya tombol pakai di combat.

## 3. Alur adegan
```
S1 Crypt -> E1 -> S2 Kantor (persiapan) -> S3 Batas Cahaya -> P1 pilih rute
   P1 jalan setapak -> E2a (goblin) ---+
   P1 kuburan lama  -> E2b (undead) ---+-> S4 Pondok (long rest, Lv 3)
-> S5 Pelataran Kuil -> E3 -> S6 Ruang Altar -> E4 Boss -> S7 Akhir
```
ID di data: awali `A2_` supaya tidak bentrok dengan Adventure 1.

| ID | Lokasi | Isi | Pilihan / cek |
|---|---|---|---|
| S1 | Crypt | Segel hangus, altar kosong, bekas bilah. Maren merasa bersalah. Lantai retak, mayat penjaga bangun. | Investigation DC 12: berhasil = tahu segel dikikis pelan dari luar, pemain duluan di E1 |
| S2 | Kantor Maren | Rute ke kuil, Maren dan Bram. Warga masih cemas: cahaya menyala tapi kuburan bergerak. | Pilih pendamping [K4]. Persuasion DC 13: +1 Holy Water |
| S3 | Tepi hutan | Cahaya lentera berakhir seperti garis di tanah. Pendant padam. | Narasi saja |
| P1 | Persimpangan | Dua jalan ke kuil | A: jalan setapak (Survival DC 12). B: kuburan lama (Religion DC 12) [K5] |
| S4 | Pondok pemburu | Istirahat. Maren cerita soal Warden Pertama dan lich. | Perception DC 13 saat jaga: berhasil = lihat prosesi berjubah, Stealth di S5 dapat advantage |
| S5 | Pelataran Kuil | Obor, nyanyian, penjaga | Stealth DC 13: berhasil = E3 berkurang 1 musuh, pemain duluan |
| S6 | Ruang Altar | Pedang di altar, ritual berjalan. Si Jubah bicara. | Insight DC 14: berhasil = tahu lilin ritual melindunginya (lihat E4) [K6] |
| S7 | Fajar di kuil | Pedang diambil, ritual putus. Dari bawah altar terdengar satu napas. | Akhir, kail Adventure 3 [K7] |

Cek gagal tidak pernah menghentikan cerita (aturan T-027).

## 4. Encounter (1 pemain + 1 pendamping)
| ID | Lokasi | Musuh | Jika cek berhasil | Fungsi |
|---|---|---|---|---|
| E1 | Crypt | 2 skeleton warrior | pemain duluan | Pemanasan undead |
| E2a | Jalan setapak | 2 goblin scout + 1 goblin archer | pemain duluan | Serangan jarak jauh, rintangan pohon |
| E2b | Kuburan lama | 2 zombie + 1 skeleton archer | pemain duluan | Musuh lambat tapi alot |
| E3 | Pelataran kuil | 2 cultist + 1 zombie + 1 skeleton archer | tanpa zombie, pemain duluan | Banyak target |
| E4 | Ruang altar | Necromancer + 2 skeleton warrior | lihat [K6] | Boss |

Keseimbangan belum disimulasikan. Archer berjangkauan 16 tile, jadi tiap map perlu rintangan yang cukup. Class HP rendah paling berisiko di E3 dan E4.

### Data musuh
| Musuh | Status | AC / HP | Serangan | Catatan |
|---|---|---|---|---|
| goblin_scout, goblin_archer, skeleton_archer, skeleton_warrior | sudah ada | sesuai enemy_database | - | - |
| zombie | baru, SRD 5.1 | 8 / 22 | +3, 1d6+1 | gerak 4 tile (SRD 20 ft). Undead Fortitude butuh kode baru [K8] |
| cultist | baru, SRD 5.1 | 12 / 9 | +3, 1d6+1 | manusia |
| necromancer | baru, adaptasi SRD 5.1 Cult Fanatic | 13 / 33 | +4, 1d4+2, 2x | spell boss butuh kode baru [K9] |

Angka dari ingatan PM-2, **belum dicocokkan dengan PDF SRD**. DEV-3 wajib cek sebelum dipakai. Ghoul sengaja tidak dipakai: paralysis terlalu keras untuk satu pemain.

## 5. Pilihan pemain
| Pilihan | Efek | Sudah didukung kode? |
|---|---|---|
| Cek skill -> pemain duluan | E1, E2, E3 | Ya (player_first) |
| Cek skill -> musuh berkurang | E3 | Ya (enemies_player_first) |
| Persuasion -> item | S2 | Ya |
| Pendamping Bram / Maren | allies mengikuti pilihan di E1-E4 | Belum |
| Rute A / B | pindah ke adegan berbeda | Belum: `next` hanya satu per adegan |
| Rahasia lilin ritual | mengubah E4 | Belum |

Pendamping: Bram (HP 11) atau Maren (HP 16, penyerang lebih kuat). Maren jelas lebih kuat, jadi kalau [K4] disetujui, beri Bram keunggulan, misalnya membawa 1 potion.

## 6. Ilustrasi (1920x1080, sepertiga bawah tenang)
Usul folder: `assets/art/environments/rite/`, nama `illustration_rite_NN_<adegan>.png` [K10].

| NN | Adegan | Isi gambar | Prioritas |
|---|---|---|---|
| 01 | crypt | pintu batu terbelah, rune hangus, altar kosong berdebu | wajib |
| 02 | light_border | batas cahaya emas di tepi hutan gelap | wajib |
| 03 | hunter_hut | pondok reyot, api kecil | opsional (pakai 04_campfire Adv 1) |
| 04 | temple_court | reruntuhan berlumut, obor, sosok berjubah | wajib |
| 05 | altar | pedang di altar, lingkaran ritual, Si Jubah | wajib |
| 06 | sword_recovered | pedang terangkat, fajar di sela reruntuhan | wajib |
| 07 | crossroads | dua jalan: setapak dan nisan miring | opsional |
| 08 | breath | retakan gelap di bawah altar | opsional |

S2 memakai ulang 08_warden_office.

### Awalan prompt (Style Bible v2.1 bagian 10, persis)
```
Graphic-novel style dark medieval fantasy illustration, firm clean dark ink outlines, cel shading with crisp shadow edges, saturated colors, high contrast, forest green and antique gold accents, mild heroic proportions, believable anatomy, worn practical materials, strong directional lighting, clean readable shapes.
```
Tambahan environment: `scene fills the entire frame edge to edge, detail on all sides, darker lower-contrast area where UI sits, landscape 16:9`.
Tambahan potret: `head-to-chest, three-quarter view, plain near-black green background, vertical 2:3`.
Semua desain orisinal, tanpa teks atau logo, dan dicatat di ledger.

## 7. Token, potret, map, item, audio
| File | Ukuran | Keterangan |
|---|---|---|
| art/enemies/token_zombie_01.png | 512x512 | wajib |
| art/enemies/token_cultist_01.png | 512x512 | wajib |
| art/enemies/token_necromancer_01.png | 512x512 | wajib |
| art/characters/npcs/portrait_npc_necromancer_01.png | 512x768 | wajib, wajah sebagian tertutup tudung |
| art/maps/map_crypt_01.png | 3:2, grid 18x12 | E1 |
| art/maps/map_forest_path_01.png | 3:2 | E2a |
| art/maps/map_old_graveyard_01.png | 3:2 | E2b |
| art/maps/map_temple_court_01.png | 3:2 | E3 |
| art/maps/map_temple_altar_01.png | 3:2 | E4 |
| art/items/item_first_warden_sword_01.png | 256x256 | item cerita |
| art/items/item_holy_water_01.png | 256x256 | 2d6 radiant ke undead; tombol pakai belum ada |
| art/items/item_potion_of_healing_01.png | 256x256 | bila belum ada |

Map: top-down, garis lebih tipis dan kontras lebih rendah daripada token, lantai polos. Audio: pakai musik yang ada; trek boss baru opsional.

## 8. Prasyarat teknis (usulan tiket, belum dibuat)
| Urutan | Akun | Isi |
|---|---|---|
| 1 | DEV-3 + DEV-1 + DEV-2 | Dukungan adventure kedua: `ashford_lantern` tertanam di main.gd, prologue.gd, dan game_manager.gd (save); ENCOUNTER_SETUP dan MAPS memakai kunci E1-E3; folder ilustrasi tertanam |
| 2 | DEV-3 | Bawa karakter, level, inventory dari Adv 1 |
| 3 | DEV-3 + DEV-2 | Percabangan `next` per pilihan, pendamping pilihan |
| 4 | DEV-3 + DEV-1 | Musuh baru, token, musik boss (sekarang hanya mengenali goblin_boss) |
| 5 | DEV-2 | Tombol pakai potion dan Holy Water |
| 6 | DEV-4 | Tes alur Adv 2 |

Peta dunia, desa, dan eksplorasi bebas ada di target Playtest 2 lama (arsip handoff), tapi tidak masuk kerangka ini. P1 hanya versi sangat sederhana [K11].

## 9. Keputusan director
| # | Pertanyaan | Saran PM-2 |
|---|---|---|
| K1 | Panjang: 4 combat? | Ya |
| K2 | Mulai Lv 2, naik Lv 3 di pondok, fitur class menyusul? | Ya |
| K3 | Karakter lanjut dari Adv 1, atau boleh juga karakter baru Lv 2? | Dua-duanya; karakter baru paling cepat untuk tes |
| K4 | Pendamping dipilih, atau tetap (Maren ikut, Bram jaga desa)? | Tetap Maren untuk versi pertama (hemat kode) |
| K5 | Dua rute? | Ya, kalau map E2b sanggup dibuat; kalau tidak, E2a saja |
| K6 | Lilin ritual: tahu = necromancer AC turun 2, atau cuma narasi? | AC 13 jadi 15 bila tidak tahu, 13 bila tahu |
| K7 | Lich: ritual putus total, atau setengah terbangun? | Satu napas saja, jadi kail |
| K8 | Undead Fortitude dipasang? | Tunda |
| K9 | Boss pakai spell? | Versi pertama melee saja, spell menyusul |
| K10 | Folder dan pola nama ilustrasi Adv 2? | `environments/rite/` |
| K11 | Eksplorasi/peta masuk PT2? | Tidak, tiket terpisah |
| K12 | Nama necromancer? | Tetap "Si Jubah / The Robed Man" sampai Adv 3 |
| K13 | Usulan jarak di lore bagian 3 (masih belum disetujui) dipakai? | Ya, S3 bergantung padanya |
| K14 | Kalah di ritual karena kelamaan (batas ronde)? | Tidak untuk PT2 |
