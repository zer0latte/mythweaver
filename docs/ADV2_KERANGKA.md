# ADVENTURE 2: RITE OF THE DEATH SERVANT - KERANGKA v3 (T-150, PM-2)

Status: v3 untuk direview director. Belum ada kode.
Sumber: KERANGKA v2 bagian 0, HANDOFF v93, Style Bible v3.1 (masih berstatus draft), LORE_ASHFORD_v3.md.
Fakta kode diambil dari salinan repo s.d. T-117. T-118 s.d. T-149 belum diperiksa: cek kode terbaru sebelum tiket dikerjakan.
Semua nama, tokoh, angka combat baru, dan cerita sisi adalah usulan. **[D#]** = perlu keputusan (bagian 12).

## 0. Keputusan director (2 Jan 2027)
- K1-K13 disetujui sesuai saran. Bila bagian di bawah berbeda, catatan ini yang berlaku.
- K2: last boss tidak boleh dilawan di bawah level 5.
- K3, K9: rilis bertahap (2A, 2B); level 5 ada di 2B.
- K5: gold dan toko, pemain bisa membeli DAN menjual item.
- K6, K13: Maren + 1 pendamping; dua rute (boleh bertambah).
- Saran PM, belum diputuskan: mini boss sebagai penutup 2A; pendamping 2A cukup serang (Ilse plus heal).
- T-150: mini boss menutup 2A dan pendamping 2A disederhanakan (menggantikan butir "belum diputuskan" di atas).

## 1. Inti
- Pedang Warden Pertama hilang. Si Jubah akan mempersembahkannya di Kuil Tua untuk memanggil lich.
- Ritual baru bisa dilakukan saat bulan mati, beberapa malam lagi. Itu alasan ada waktu untuk side quest [K1].
- Di dalam cahaya lentera (radius 6 mil dari keep) tidak ada goblin, tetapi mayat bangkit karena pedang hilang. Masalah desa: undead, binatang, dan manusia.
- Susunan: 2A: Crypt -> Ashford + Willowford -> mini boss. 2B: Cairnholt -> jalan ke kuil -> last boss.

## 2. Level
Level hanya naik di simpul cerita utama, jadi last boss selalu dilawan di level 5.
| Simpul | Level | Wajib? |
|---|---|---|
| Mulai Adv 2 (lanjutan Adv 1 atau karakter baru) | 2 | - |
| 2 side quest selesai (membuka mini boss) | 3 | ya, dari 3 quest di 2A |
| Mini boss 2A kalah | 4 | ya |
| Long rest di Pondok Pemburu (2B) | 5 | ya |

- Side quest sisanya dan semua quest 2B tidak menentukan level. Manfaatnya gold, item, dan ally.
- Karakter baru yang langsung main 2B mulai di level 4 [D1].
- Kode s.d. T-117 berhenti di level 4, tanpa ASI, spell level 2, atau fitur class. Level 5 masuk 2B.

## 3. World map (rancangan)
```
                              U
                   [PERBUKITAN BATU] 4 mil U dari keep
                            |
                     [ASHFORD KEEP]
                            | 1 mil
 [WILLOWFORD]---3 mil---[ASHFORD]--3 mil--[TEPI HUTAN]--3 mil--[BATAS CAHAYA]--3 mil--[KUIL TUA]
                        /   |                          |            |
                  5 mil/    | 48 mil             [PERSIMPANGAN]  [PONDOK PEMBURU]
           [CAIRNHOLT]      |                      4 mil T        7 mil T
                       [KOTA GUILD] S
```
Semua berada di Lembah Ashford, kecuali Kota Guild. Jarak "T" dihitung dari Desa Ashford.
| Dari -> ke | Jarak | Jalan kaki | Dalam cahaya? |
|---|---|---|---|
| Ashford -> Keep | 1 mil | 40 menit | ya |
| Keep -> Perbukitan Batu | 4 mil | 2 jam 40 menit (sulit) | ya |
| Ashford -> Willowford | 3 mil | 1 jam | ya |
| Ashford -> Cairnholt | 5 mil | 1 jam 40 menit | ya |
| Willowford -> Cairnholt | 4 mil | 1 jam 20 menit | ya |
| Ashford -> Tepi Hutan Timur | 3 mil | 1 jam | ya |
| Ashford -> Persimpangan | 4 mil | 1 jam 40 menit | ya |
| Ashford -> Batas Cahaya | ±6 mil | ±3 jam | tepi |
| Ashford -> Pondok Pemburu | 7 mil | 3 jam 40 menit | tidak |
| Ashford -> Kuil Tua | 9 mil | 5 jam | tidak |

Patokan: jalan 3 mil per jam, medan sulit (hutan lebat, bukit) setengahnya. Ini memakai usulan jarak lore bagian 3 (disetujui, K4).

## 4. Deskripsi lokasi
**Lembah Ashford.** Lembah sempit di dataran tinggi. Musim gugur datang awal, kabut turun sebelum senja dan bertahan sampai siang. Malam hari cahaya emas dari menara mewarnai kabut.

**Ashford Keep.** Benteng tua di atas bukit: dinding runtuh, sumur retak, panji hijau berpohon emas yang sobek. Hanya menara yang utuh, dengan lentera menyala di puncak. Di bawahnya crypt berbau tanah basah, rune pintunya hangus.

**Desa Ashford.** Desa terbesar. Rumah batu beratap kayu, ladang kecil, pagar dan satu gerbang menghadap jalan lembah. Jendela masih dipalang. Di belakang kapel kecil ada pemakaman yang tanahnya bergerak tiap malam.

**Willowford.** Dusun penggilingan di penyeberangan sungai dangkal, dikelilingi pohon willow. Kincir air besar berderit, jembatan papan, lumbung gandum, dan pasar kecil di depan penggilingan.

**Cairnholt.** Dusun tambang batu dan gembala di padang berangin. Rumah rendah dari batu susun, kandang domba, bengkel pandai besi yang asapnya tidak putus. Di atas dusun ada tumpukan batu makam (cairn) dari zaman Warden Pertama.

**Perbukitan Batu.** Punggung bukit gundul penuh celah dan bongkahan. Bekas tambang tua dan angin kencang.

**Hutan Timur.** Pohon rapat, akar licin, jalan setapak jarang dilewati. Cahaya lentera menembus sebagian, lalu berhenti seperti garis di tanah.

**Persimpangan.** Tonggak batu lumutan. Satu jalan setapak lama, satu lagi melewati kuburan dengan nisan miring.

**Pondok Pemburu.** Pondok reyot di luar cahaya, dengan tungku batu dan jebakan berkarat di dinding. Tempat istirahat terakhir.

**Kuil Tua.** Reruntuhan lebih tua dari keep di jantung hutan. Pilar patah dililit akar, pelataran berobor, dan ruang altar setengah terbenam dengan lingkaran ukiran di lantai.

**Kota Guild.** Di luar lembah, 2 hari jalan. Hanya disebut dalam cerita, belum bisa dikunjungi.

## 5. Desa: tokoh, tempat, toko
Gold belum ada di kode (s.d. T-117). Willowford dan Ashford masuk 2A, Cairnholt 2B. Harga mengikuti SRD 5.1.

### Desa Ashford
- NPC: Warden Maren (pemimpin), Bram (prajurit muda), Oda (pembuat lilin, ibu yang menghitung lilin), Pak Wendel dan Pak Harl (dua tetua di sumur).
- Tempat: kantor Maren, kapel dan pemakaman, sumur desa.
- Toko: **Gudang Warden**: Potion of Healing 50 gp (stok 2), antitoxin 50 gp, leather armor 10 gp.

### Willowford
- NPC: Tilda Marsh (kepala penggilingan), Perrin Reed (pedagang keliling halfling), Ilse Copperwell (pendeta dwarf), Old Fenn (tukang perahu).
- Tempat: penggilingan, lumbung, penyeberangan, kuil kecil tepi sungai.
- Toko: **Lapak Perrin**: Potion of Healing 50 gp (stok 3), Holy Water 25 gp, studded leather 45 gp.

### Cairnholt
- NPC: Brenna Holt (pandai besi), Sela Thornwood (pemburu half-elf), Gorrek (pekerja tambang half-orc), Nan Ysolde (gembala tua, tahu dongeng lich).
- Tempat: bengkel, kandang, tambang tua, cairn.
- Toko: **Bengkel Brenna**: chain shirt 50 gp, scale mail 50 gp, chain mail 75 gp, silvering senjata 100 gp.

## 6. RILIS 2A: desa yang gelisah
Isi: Crypt, world map, Ashford + Willowford, toko, 3 side quest, mini boss. Level 2 sampai 4.
Di world map, Cairnholt dan jalur kuil tampil terkunci.

### Alur
```
A2_S1 Crypt (E1) -> A2_S2 Kantor Maren -> HUB Ashford / Willowford
HUB: A1, W1, W2 (2 selesai = Lv 3) -> M1 Juru Lonceng (Lv 4) -> A2_S2A Penutup 2A
```
| ID | Isi | Cek / encounter |
|---|---|---|
| A2_S1 | Altar kosong, segel hangus | Investigation DC 12: pemain duluan. E1: 2 skeleton warrior (Maren) |
| A2_S2 | Bulan mati sebentar lagi; world map terbuka | - |
| M1 | Kapel sungai Willowford: pelayan Si Jubah membunyikan lonceng untuk membangunkan mayat | Stealth DC 13: pemain duluan |
| A2_S2A | Lonceng pecah. Catatannya menyebut Kuil Tua dan malam bulan mati | penutup 2A |

### Side quest
| ID | Desa | Quest | Cek | Musuh | Reward |
|---|---|---|---|---|---|
| A1 | Ashford | Tanah yang Bergerak | Religion DC 12: 1 zombie tidak bangkit | 2 zombie + 1 skeleton warrior | 40 gp, 1 Holy Water |
| W1 | Willowford | Tikus di Lumbung | Investigation DC 12: pemain duluan | 4 giant rat | 50 gp, 2 Potion of Healing |
| W2 | Willowford | Yang Terseret Arus | Athletics DC 13: gagal = mulai dengan HP -5 | 3 zombie | 60 gp, Cloak of Protection; Ilse bergabung |

### Mini boss M1: Juru Lonceng
| Musuh | AC / HP | Serangan |
|---|---|---|
| Juru Lonceng (buatan sendiri) | 13 / 45 | +4, 1d8+2 |
| Pengawal: 2 zombie + 1 skeleton warrior | lihat Musuh 2A | - |

Tanpa mekanik khusus, supaya tidak perlu kode baru. Reward: 60 gp, Lonceng Retak (item cerita), naik level 4. Kalah: RETRY.

### Pendamping 2A (disederhanakan)
Maren + 1, tanpa layar pilih [D2]. Slot kedua: Bram sampai W2 selesai, sesudahnya Ilse.
Semua hanya bergerak dan menyerang. Pengecualian: Ilse boleh heal.

| Nama | Race / Class / Lv | HP | AC | Serangan |
|---|---|---|---|---|
| Warden Maren | Human Fighter 2 | 16 | 16 | +4, 1d8+2 |
| Bram | Human Fighter 1 | 11 | 16 | +3, 1d6+1 |
| Ilse Copperwell | Hill Dwarf Cleric 3 | 27 | 15 | +4, 1d6+2 |

Heal Ilse: bila pemain atau ally HP <= 50% dan dalam 12 tile (60 kaki), pulihkan 1d4+3, maks 2x per combat; selain itu menyerang.
Perrin di 2A hanya pedagang [D3]. Skor ability lengkap ada di Lampiran A.

### Musuh 2A
| Musuh | AC / HP | Serangan | Status |
|---|---|---|---|
| skeleton_warrior | sesuai enemy_database | - | ada |
| zombie | 8 / 22 | +3, 1d6+1, gerak 4 tile | baru, SRD 5.1 (Undead Fortitude ditunda) |
| giant_rat | 12 / 7 | +4, 1d4+2 | baru, SRD 5.1 |
| sexton | 13 / 45 | +4, 1d8+2 | baru, buatan sendiri |

### Toko: beli dan jual
Beli di harga daftar (bagian 5). Jual seharga setengah harga beli [D4]. Item cerita dan senjata/armor yang sedang dipakai tidak bisa dijual. Cloak of Protection: jual 250 gp [D4].
Gold quest 2A: 150 gp + 60 gp mini boss (+25 gp dari X4).

### Eksplorasi 2A
| ID | Tempat | Cek | Berhasil | Gagal |
|---|---|---|---|---|
| X1 | Sumur Ashford | Insight DC 10 | info jalan ke dua dusun | tidak ada |
| X2 | Keep, gudang runtuh | Investigation DC 13 | 1 Potion of Healing | reruntuhan, HP -4 |
| X3 | Keep, ruang arsip | Arcana DC 14 | tahu cara kerja lilin ritual | tidak dapat petunjuk |
| X4 | Penyeberangan Willowford | Perception DC 12 | kantong 25 gp | terpeleset, HP -3 |
| X5 | Pasar Willowford | Persuasion DC 13 | diskon toko 20% | tidak ada diskon |

Satu kali coba per titik. HP akibat gagal tidak turun di bawah 1. Hasil X3 disimpan untuk boss 2B.

## 7. RILIS 2B: jalan ke Kuil Tua (ringkasan)
Isi: Cairnholt, 2 side quest, dua rute, Pondok (level 5), kuil, Si Jubah. Tiket 2B disusun sesudah 2A dites.

### Side quest Cairnholt (opsional)
| ID | Desa | Quest | Isi | Cek kunci | Musuh | Reward |
|---|---|---|---|---|---|---|
| C1 | Cairnholt | Domba dan Taring | Serigala turun; ternyata ada perampok yang menggiringnya | Survival DC 13: lacak sarang. Intimidation DC 14: perampok menyerah | 2 wolf + 2 bandit | 70 gp, +1 Weapon; Gorrek ikut di C2 |
| C2 | Cairnholt | Cairn Terbuka | Penjaga kuno bangkit di makam batu | History DC 13: baca prasasti, 1 skeleton tetap tidur | 3 skeleton warrior + 1 skeleton archer | 80 gp, pilih Boots of Elvenkind atau Pearl of Power; Sela bisa direkrut; petunjuk kelemahan ritual |

### Alur
| ID | Lokasi | Isi | Cek / encounter |
|---|---|---|---|
| S3 | Batas Cahaya | pendant padam, pilih pendamping | X8 |
| P1 | Persimpangan | pilih rute; rute ketiga lewat Perbukitan bisa ditambah [D5] | E2a: 3 goblin scout + 2 goblin archer. E2b: 3 zombie + 2 skeleton archer |
| S4 | Pondok | long rest, level 5 | X10 |
| S5 | Pelataran Kuil | penjaga dan nyanyian | Stealth DC 14. E3: 4 cultist + 2 zombie (berhasil: 3 cultist + 1 zombie) |
| S6 | Ruang Altar | Si Jubah bicara | Insight DC 14. E4: Si Jubah (AC 15, HP 66, 2x +5, 1d6+3) + 2 skeleton warrior + 1 cultist |
| S7 | Fajar | pedang kembali, satu napas dari bawah altar | akhir |

Bila rahasia lilin diketahui (X3, C2, atau Insight), AC boss 13. Versi boss untuk level rendah dihapus.
Pendamping: Maren + 1 pilihan (Ilse, Sela, atau pendamping quest).

### Eksplorasi 2B
| ID | Tempat | Cek | Berhasil | Gagal |
|---|---|---|---|---|
| X6 | Tambang tua | Athletics DC 13 | 30 gp perak | longsor, HP -6 |
| X7 | Perbukitan Batu | Survival DC 12 | jalan pintas, lihat kuil dari atas | tersesat, 2 wolf menyerang |
| X8 | Batas Cahaya | Religion DC 12 | restu: +1 Holy Water | pendant dingin, tanpa efek |
| X9 | Kuburan lama | Stealth DC 13 | lewat tanpa bertarung | 2 zombie bangkit |
| X10 | Pondok Pemburu (jaga malam) | Perception DC 13 | lihat prosesi berjubah, advantage Stealth di kuil | disergap 2 cultist sebelum istirahat selesai |

## 8. Potret class setengah badan (Style Bible v3.1)
- 512x768, waist-up, three-quarter, latar hijau hampir hitam, wajah di sepertiga atas.
- Warna kain utama mengikuti aksen class, pola dan trim mengikuti aksen ras. Ras kecil memakai senjata kecil atau satu tangan. 1 gambar per permintaan.
- Berlaku untuk potret baru dan pengganti. Mengganti semua potret lama bukan bagian 2A [D6].
- Wajah jadi lebih kecil di frame: crop token wajib dicek (tiket 2A-09).

## 9. Tiket coding 2A (usulan; nomor T diberi PM)
| ID | Akun | File | Isi | Bergantung | Selesai bila |
|---|---|---|---|---|---|
| 2A-01 | DEV-3 | scripts/data/adventure_database.gd | adventure kedua, adegan A2_, daftar quest | - | Adv 1 tetap jalan |
| 2A-02 | DEV-1 | main.gd | ID adventure tidak tertanam; ENCOUNTER_SETUP dan MAPS per adventure | 2A-01 | E1 Adv 1 dan Adv 2 memuat map sendiri |
| 2A-03 | DEV-2 | prologue.gd | ID adventure dan folder ilustrasi tidak tertanam | 2A-01 | adegan A2_ tampil |
| 2A-04 | DEV-3 | game_manager.gd | bawa karakter + inventory dari Adv 1 atau buat baru Lv 2; gold; flag quest; level 3-4 (ASI sederhana [D7]); save | 2A-01 | muat ulang mengembalikan semua |
| 2A-05 | DEV-2 | world_map.gd (baru), main_menu.gd | pilih Adv 2, world map, hub, lokasi terkunci | 2A-04 | quest bisa dipilih, mini boss terbuka sesudah 2 quest |
| 2A-06 | DEV-3 | scripts/data/ | zombie, giant_rat, sexton, Ilse, item, daftar harga | - | data termuat |
| 2A-07 | DEV-2 | shop.gd (baru) | toko beli/jual + layar inventory | 2A-04, 2A-06 | gold dan jumlah item benar |
| 2A-08 | DEV-1 | main.gd | 5 map dan encounter, token baru, potion/Holy Water, Cloak, heal Ilse | 2A-02, 2A-06 | semua encounter 2A bisa ditamatkan |
| 2A-09 | DEV-2 lalu DEV-1 | character_select.gd, main.gd | crop token untuk potret setengah badan | potret baru | wajah tidak terpotong |
| 2A-10 | DEV-5 | music.gd | musik boss juga untuk sexton | 2A-06 | musik benar |
| 2A-11 | DEV-4 | tests/ | alur 2A, level, toko, save, balance | 2A-08 | Gagal 0 |
| 2A-12 | DEV-5 | export_presets.cfg | build PC + APK 2A | 2A-11 | terpasang di HP |

Gelombang (maks 3 tiket kode, file berbeda):
1. 2A-01, 2A-06 (keduanya DEV-3, berurutan di scripts/data/)
2. 2A-02, 2A-03, 2A-04
3. 2A-05, 2A-08
4. 2A-07, 2A-10
5. 2A-09, lalu 2A-11, 2A-12

## 10. Aset 2A
Semua mengikuti Style Bible v3.1, 1 gambar per permintaan, dan dicatat di ledger.

| Prioritas | File | Ukuran | Isi |
|---|---|---|---|
| wajib | environments/rite/illustration_rite_01_crypt.png | 1920x1080 | pintu batu terbelah, altar kosong |
| wajib | environments/rite/illustration_rite_02_willowford.png | 1920x1080 | penggilingan dan willow |
| wajib | environments/rite/illustration_rite_03_chapel.png | 1920x1080 | kapel sungai, Juru Lonceng |
| wajib | environments/rite/illustration_rite_04_broken_bell.png | 1920x1080 | lonceng pecah, catatan, fajar |
| opsional | environments/rite/illustration_rite_05_mill_barn.png, _06_river.png | 1920x1080 | lumbung; sungai |
| wajib | environments/backgrounds/background_worldmap_01.png | 1920x1080 | peta lembah tanpa teks |
| wajib | maps/map_crypt_01.png, map_graveyard_01.png, map_mill_barn_01.png, map_riverbank_01.png, map_chapel_01.png | 3:2, grid 18x12 | top-down, lantai polos |
| wajib | characters/npcs/portrait_npc_ilse_01.png, _tilda_01, _perrin_01, _sexton_01 | 512x768 | setengah badan |
| wajib | characters/npcs/token_dwarf_cleric_01.png | 512x512 | Ilse |
| wajib | enemies/token_zombie_shambler_01.png, token_rat_giant_01.png, token_sexton_boss_01.png | 512x512 | kepala-bahu, terbaca di 64 px |
| wajib | items/item_potion_of_healing.webp, item_holy_water.webp, item_cloak_of_protection.webp, item_grave_bell.webp | 512x512 | satu benda, 70-85% kanvas |

Semua jalur di bawah `assets/art/`. Ilustrasi kantor dan desa memakai 08_warden_office dan 07_village. Maren, Bram, dan skeleton memakai aset yang ada.

Baris baru untuk Bible bagian 13 (DES-1, sebelum digambar):
| Item | Type | File | Look | Used in |
|---|---|---|---|---|
| Holy Water | consumable | item_holy_water.webp | flakon kaca bening, sumbat perak | toko, combat |
| Cloak of Protection | magic item | item_cloak_of_protection.webp | mantel hijau terlipat, bros emas | W2 |
| Grave Bell | quest item | item_grave_bell.webp | lonceng tangan perunggu retak | M1 |

### Prompt
Awalan (persis):
```
Graphic-novel style dark medieval fantasy illustration, firm clean dark ink outlines, cel shading with crisp shadow edges, saturated colors, high contrast, forest green and antique gold accents, mild heroic proportions, believable anatomy, worn practical materials, strong directional lighting, clean readable shapes.
```
Potret tambah: `inked cel-shaded, waist-up, three-quarter view, plain near-black green background, vertical 2:3`.
Environment tambah: `scene fills the entire frame edge to edge, detail on all sides, darker lower-contrast area where UI sits, landscape 16:9`.

| Potret | Subject |
|---|---|
| Ilse | adult female hill dwarf cleric, mace and small shield, cloth #D8D2C4, slate blue and bronze trim |
| Tilda | adult female human miller, flour-dusted apron, brown and moss green |
| Perrin | adult male halfling peddler, heavy backpack, olive and russet |
| Juru Lonceng | gaunt adult male human sexton, charcoal hood, cracked bronze hand bell, grave dirt |

## 11. Risiko
- Keseimbangan 2A belum disimulasikan. HANDOFF v93: Rogue, Monk, Druid di bawah 55% (Bard, Paladin tipis) di tes terakhir; T-146 belum selesai.
- Angka SRD dari ingatan PM-2, belum dicocokkan dengan PDF.
- Toko, world map, dan inventory adalah sistem baru; ini bagian terbesar 2A.

## 12. Keputusan baru
| # | Pertanyaan | Saran PM-2 |
|---|---|---|
| D1 | Karakter baru untuk 2B mulai level 4? | Ya |
| D2 | Pendamping kedua 2A otomatis (Bram lalu Ilse)? | Ya |
| D3 | Perrin tidak ikut bertarung di 2A? | Ya |
| D4 | Harga jual 50%, Cloak 250 gp? | Ya |
| D5 | Rute ketiga di 2B? | Tunda |
| D6 | Potret lama diganti ke setengah badan? | Bertahap, di luar 2A |
| D7 | ASI level 4 otomatis +2 ke ability utama? | Ya untuk 2A |
| D8 | K8 memakai folder `environments/rite/`, Bible v3.1 meminta `<adventure>_<place>`. Pakai yang mana? | Tetap `rite/`, catat pengecualian di Bible |

## Lampiran A: semua ally (skor lengkap)
| Nama | Status | Race / Class / Lv | STR | DEX | CON | INT | WIS | CHA | HP | AC | Serangan |
|---|---|---|---|---|---|---|---|---|---|---|---|
| Warden Maren | permanen | Human Fighter 2 | 14 | 12 | 10 | 11 | 13 | 14 | 16 | 16 | +4, 1d8+2 |
| Bram | sementara (A1) | Human Fighter 1 | 13 | 12 | 12 | 10 | 10 | 11 | 11 | 16 | +3, 1d6+1 |
| Gorrek | sementara (C2) | Half-Orc Barbarian 3 | 17 | 13 | 15 | 8 | 12 | 10 | 32 | 13 | +5, 1d12+3 |
| Perrin Reed | sementara (W1) | Halfling Rogue 2 | 8 | 17 | 14 | 13 | 12 | 11 | 17 | 14 | +5, 1d8+3 |
| Ilse Copperwell | permanen (sesudah W2) | Hill Dwarf Cleric 3 | 14 | 8 | 15 | 10 | 16 | 12 | 27 | 15 | +4, 1d6+2; spell +5, DC 13 |
| Sela Thornwood | permanen (sesudah C2) | Half-Elf Ranger 3 | 10 | 16 | 14 | 8 | 14 | 14 | 28 | 16 | +5, 1d8+3, jarak 30 tile |

Gerak 6 tile, kecuali Ilse dan Perrin 5. Ally pulih sesudah combat.

## Lampiran B: keputusan K1-K13 (disetujui 2 Jan 2027, lihat bagian 0)
| # | Pertanyaan | Saran PM-2 |
|---|---|---|
| K1 | Alasan waktu "bulan mati" dipakai? Ada batas jumlah hari? | Pakai, tanpa hitungan hari |
| K2 | Boleh lawan boss sebelum level 5? | Boleh, dengan versi boss lebih ringan |
| K3 | Tetap target level 5? | Ya, tapi di rilis 2B |
| K4 | Usulan jarak dipakai? | Ya |
| K5 | Ada gold dan toko? | Ya, sederhana (beli saja) |
| K6 | Jumlah pendamping? | Maren + 1 pilihan |
| K7 | Ally permanen bisa tumbang selamanya? | Tidak, pulih sesudah combat |
| K8 | Folder ilustrasi `environments/rite/`? | Ya |
| K9 | Rilis bertahap 2A / 2B? | Ya |
| K10 | Nama desa, tokoh, dan quest cocok? | Silakan ganti |
| K11 | Karakter baru boleh langsung main Adv 2? | Ya, mulai level 2 |
| K12 | Goblin hanya muncul di luar cahaya? | Ya, sesuai fungsi lentera |
| K13 | Dua rute ke kuil tetap? | Ya |
