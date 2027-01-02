# ADVENTURE 2: RITE OF THE DEATH SERVANT - KERANGKA v2 (T-144, PM-2)

Status: K1-K13 disetujui director (2 Jan 2027), lihat catatan di bawah. Belum ada kode.
Sumber: LORE_ASHFORD_v3.md, Style Bible v3.1, kode dan laporan repo s.d. T-117.
Semua nama, tokoh, dan cerita sisi di sini usulan baru. **[K#]** = keputusan director (bagian 13).

## 0. Keputusan director (2 Jan 2027)
- K1-K13 disetujui sesuai saran. Bila bagian di bawah berbeda, catatan ini yang berlaku.
- K2: last boss tidak boleh dilawan di bawah level 5.
- K3, K9: rilis bertahap (2A, 2B); level 5 ada di 2B.
- K5: gold dan toko, pemain bisa membeli DAN menjual item.
- K6, K13: Maren + 1 pendamping; dua rute (boleh bertambah).
- Saran PM, belum diputuskan: mini boss sebagai penutup 2A; pendamping 2A cukup serang (Ilse plus heal).

## 1. Inti
- Pedang Warden Pertama hilang. Si Jubah akan mempersembahkannya di Kuil Tua untuk memanggil lich.
- Ritual baru bisa dilakukan saat bulan mati, beberapa malam lagi. Itu alasan ada waktu untuk side quest [K1].
- Di dalam cahaya lentera (radius 6 mil dari keep) tidak ada goblin, tetapi mayat bangkit karena pedang hilang. Masalah desa: undead, binatang, dan manusia.
- Susunan: Crypt (E1) -> hub 3 desa (side quest + eksplorasi) -> perjalanan ke kuil -> boss.

## 2. Level
Mulai level 2. Naik level lewat milestone.
| Syarat | Level |
|---|---|
| Selesai Crypt | 2 |
| 2 side quest | 3 |
| 4 side quest | 4 |
| Sampai Pondok Pemburu dalam keadaan level 4 | 5 |

Ada 5 side quest. Untuk level 5 cukup 4. Pemain yang melewatkan quest tetap boleh maju dengan level lebih rendah [K2].

**Peringatan:** kode sekarang berhenti di level 4 (StatBuilder MAX_LEVEL). Level 5 butuh: ASI di level 4, Extra Attack, skala cantrip, slot dan spell level 2-3, serta fitur class. Ini pekerjaan terbesar di rencana ini [K3].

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

Patokan: jalan 3 mil per jam, medan sulit (hutan lebat, bukit) setengahnya. Ini memakai usulan jarak lore bagian 3 yang belum disetujui [K4].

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
Gold belum ada di kode [K5]. Harga mengikuti SRD 5.1.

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

## 6. Side quest (maks 2 per desa)
| ID | Desa | Quest | Isi | Cek kunci | Musuh | Reward |
|---|---|---|---|---|---|---|
| A1 | Ashford | Tanah yang Bergerak | Tenangkan pemakaman bersama Bram | Religion DC 12: berhasil = 1 zombie tidak bangkit | 2 zombie + 1 skeleton warrior | 40 gp, 1 Holy Water |
| W1 | Willowford | Tikus di Lumbung | Gandum musim dingin habis dimakan tikus raksasa | Investigation DC 12: temukan sarang, pemain duluan | 4 giant rat | 50 gp, 2 Potion of Healing |
| W2 | Willowford | Yang Terseret Arus | Mayat lama muncul dari sungai dan membawa Old Fenn | Athletics DC 13: gagal = mulai dengan HP -5 | 3 zombie | 60 gp, Cloak of Protection; Ilse bisa direkrut |
| C1 | Cairnholt | Domba dan Taring | Serigala turun; ternyata ada perampok yang menggiringnya | Survival DC 13: lacak sarang. Intimidation DC 14: perampok menyerah | 2 wolf + 2 bandit | 70 gp, +1 Weapon; Gorrek ikut di C2 |
| C2 | Cairnholt | Cairn Terbuka | Penjaga kuno bangkit di makam batu | History DC 13: baca prasasti, 1 skeleton tetap tidur | 3 skeleton warrior + 1 skeleton archer | 80 gp, pilih Boots of Elvenkind atau Pearl of Power; Sela bisa direkrut; petunjuk kelemahan ritual |

Total reward quest 300 gp. Cek gagal tidak menghentikan quest.

## 7. Eksplorasi
Tiap titik sekali coba (aturan T-027). Semua opsional.
| ID | Tempat | Cek | Berhasil | Gagal |
|---|---|---|---|---|
| X1 | Sumur Ashford | Insight DC 10 | info jalan ke dua dusun | tidak ada |
| X2 | Keep, gudang runtuh | Investigation DC 13 | 1 Potion of Healing | reruntuhan, HP -4 |
| X3 | Keep, ruang arsip | Arcana DC 14 | tahu cara kerja lilin ritual | tidak dapat petunjuk |
| X4 | Penyeberangan Willowford | Perception DC 12 | kantong 25 gp | terpeleset, HP -3 |
| X5 | Pasar Willowford | Persuasion DC 13 | diskon toko 20% | tidak ada diskon |
| X6 | Tambang tua | Athletics DC 13 | 30 gp perak | longsor, HP -6 |
| X7 | Perbukitan Batu | Survival DC 12 | jalan pintas, lihat kuil dari atas | tersesat, 2 wolf menyerang |
| X8 | Batas Cahaya | Religion DC 12 | restu: +1 Holy Water | pendant dingin, tanpa efek |
| X9 | Kuburan lama | Stealth DC 13 | lewat tanpa bertarung | 2 zombie bangkit |
| X10 | Pondok Pemburu (jaga malam) | Perception DC 13 | lihat prosesi berjubah, advantage Stealth di kuil | disergap 2 cultist sebelum istirahat selesai |

Usul: HP akibat gagal tidak boleh membuat HP di bawah 1.

## 8. Ally NPC
Maks 2 pendamping dalam combat: Maren + 1 pilihan [K6].
| Nama | Status | Race / Class / Lv | STR | DEX | CON | INT | WIS | CHA | HP | AC | Serangan |
|---|---|---|---|---|---|---|---|---|---|---|---|
| Warden Maren | permanen | Human Fighter 2 | 14 | 12 | 10 | 11 | 13 | 14 | 16 | 16 | +4, 1d8+2 |
| Bram | sementara (A1) | Human Fighter 1 | 13 | 12 | 12 | 10 | 10 | 11 | 11 | 16 | +3, 1d6+1 |
| Gorrek | sementara (C2) | Half-Orc Barbarian 3 | 17 | 13 | 15 | 8 | 12 | 10 | 32 | 13 | +5, 1d12+3 |
| Perrin Reed | sementara (W1) | Halfling Rogue 2 | 8 | 17 | 14 | 13 | 12 | 11 | 17 | 14 | +5, 1d8+3 |
| Ilse Copperwell | permanen (sesudah W2) | Hill Dwarf Cleric 3 | 14 | 8 | 15 | 10 | 16 | 12 | 27 | 15 | +4, 1d6+2; spell +5, DC 13 |
| Sela Thornwood | permanen (sesudah C2) | Half-Elf Ranger 3 | 10 | 16 | 14 | 8 | 14 | 14 | 28 | 16 | +5, 1d8+3, jarak 30 tile |

- HP dan AC Maren dan Bram sama dengan ally_database; skor ability mereka usulan baru.
- Gerak: 6 tile, kecuali Ilse dan Perrin 5.
- Untuk boss, ally permanen ikut naik ke level 5 (HP naik, Extra Attack untuk Maren dan Sela) [K7].
- Keterbatasan kode: NPC hanya bergerak dan menyerang otomatis. Heal Ilse, Rage Gorrek, dan Sneak Attack Perrin butuh kode baru.

## 9. Alur utama
| ID | Lokasi | Isi | Cek / encounter |
|---|---|---|---|
| S1 | Crypt | Altar kosong, segel hangus | Investigation DC 12: pemain duluan. E1: 2 skeleton warrior |
| S2 | Kantor Maren | Bulan mati sebentar lagi; buka world map | pilih desa |
| HUB | 3 desa | side quest, toko, eksplorasi | bagian 6 dan 7 |
| S3 | Batas Cahaya | pendant padam, pilih pendamping | X8 |
| P1 | Persimpangan | pilih rute | E2a: 3 goblin scout + 2 goblin archer. E2b: 3 zombie + 2 skeleton archer |
| S4 | Pondok | long rest, naik ke level 5 bila memenuhi syarat | X10 |
| S5 | Pelataran Kuil | penjaga dan nyanyian | Stealth DC 14. E3: 4 cultist + 2 zombie (berhasil: 3 cultist + 1 zombie) |
| S6 | Ruang Altar | Si Jubah bicara | Insight DC 14. E4: boss |
| S7 | Fajar | pedang kembali, satu napas dari bawah altar | akhir |

## 10. Musuh
| Musuh | AC / HP | Serangan | Status |
|---|---|---|---|
| goblin, skeleton | sesuai enemy_database | - | ada |
| zombie | 8 / 22 | +3, 1d6+1 | baru, SRD 5.1 |
| giant rat | 12 / 7 | +4, 1d4+2 | baru, SRD 5.1 |
| wolf | 13 / 11 | +4, 2d4+2 | baru, SRD 5.1 |
| bandit | 12 / 11 | +3, 1d6+1 | baru, SRD 5.1 |
| cultist | 12 / 9 | +3, 1d6+1 | baru, SRD 5.1 |
| Si Jubah | 15 / 66 | 2x +5, 1d6+3 necrotic | buatan sendiri, bukan statblock SRD |

E4: Si Jubah + 2 skeleton warrior + 1 cultist. Bila tahu rahasia lilin (X3, C2, atau Insight), AC boss turun ke 13.
Untuk pemain level 3-4, usul: boss HP 45 dan tanpa cultist.

Angka SRD dari ingatan PM-2, **belum dicocokkan dengan PDF**. Keseimbangan semua encounter **belum disimulasikan**.

## 11. Aset baru (Style Bible v3.1)
Nama mengikuti ASET.md. Ilustrasi di `art/environments/rite/` [K8].
| Jenis | Daftar | Ukuran |
|---|---|---|
| Ilustrasi wajib | crypt, willowford, cairnholt, light_border, temple_court, altar, sword_recovered | 1920x1080 |
| Ilustrasi opsional | mill_barn, river, cairn, crossroads, hunter_hut, breath | 1920x1080 |
| World map | map_world_ashford_01 (tanpa teks, nama ditulis game) | 1920x1080 |
| Battle map wajib | crypt, graveyard, barn, riverbank, sheep_field, cairn, forest_path, temple_court, temple_altar | 3:2, grid 18x12 |
| Potret NPC | ilse, sela, gorrek, perrin, tilda, brenna, si_jubah | 512x768 |
| Potret NPC opsional | oda, fenn, ysolde, wendel, harl | 512x768 |
| Token | zombie, giant_rat, wolf, bandit, cultist, necromancer, ilse, sela, gorrek, perrin | 512x512 |
| Item | sword, holy_water, potion, cloak, boots, pearl, weapon_plus1, gold | 256x256 |

Awalan prompt (persis):
```
Graphic-novel style dark medieval fantasy illustration, firm clean dark ink outlines, cel shading with crisp shadow edges, saturated colors, high contrast, forest green and antique gold accents, mild heroic proportions, believable anatomy, worn practical materials, strong directional lighting, clean readable shapes.
```
Environment tambah: `scene fills the entire frame edge to edge, detail on all sides, darker lower-contrast area where UI sits, landscape 16:9`.
Potret tambah: `head-to-chest, three-quarter view, plain near-black green background, vertical 2:3`.

## 12. Sistem baru yang dibutuhkan dan urutan usulan
| Tahap | Isi |
|---|---|
| 1 | Dukungan adventure kedua (ID Ashford masih tertanam di main.gd, prologue.gd, game_manager.gd); bawa karakter dan inventory dari Adv 1 |
| 2 | World map, status quest, percabangan adegan, save yang mencatat semuanya |
| 3 | Gold, toko, layar inventory, pakai potion/Holy Water, equip item |
| 4 | Level 3-5: ASI, Extra Attack, spell level 2-3, fitur class |
| 5 | AI ally (heal, fitur), pilih pendamping, musuh dan boss baru |
| 6 | Aset, lalu tes DEV-4 |

Cakupan ini jauh lebih besar dari kerangka pertama. Usul rilis bertahap [K9]:
- **2A:** Crypt, world map, Ashford + Willowford, level sampai 4.
- **2B:** Cairnholt, jalur kuil, boss, level 5.

## 13. Keputusan director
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
