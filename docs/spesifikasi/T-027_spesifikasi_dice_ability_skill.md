# T-027 - Spesifikasi: Dice Roll, Ability Score, Skill Check
DES-1, 24 Des 2026. Sumber: SRD 5.1 dan, untuk metode ability score, SRD 5.2.1 (CC-BY-4.0); repo a3c1514; spesifikasi T-021.
Spesifikasi saja. Dice dan ability score masuk combat setelah Playtest 0; skill check di fase prolog & interaction.
Semua keputusan sudah disetujui user.

## 1. Dadu
- Jenis: d4, d6, d8, d10, d12, d20, d100. Notasi NdX+M.
- D20 test (attack, ability check, saving throw): d20 + modifier + proficiency (bila berlaku). Berhasil bila total >= AC/DC.
- Advantage: lempar 2d20 ambil tertinggi. Disadvantage: ambil terendah. Tidak menumpuk; bila keduanya ada, saling hapus.
- Attack: natural 20 selalu kena dan critical (dadu damage dilempar dua kali, modifier sekali); natural 1 selalu meleset.
  Natural 20/1 TIDAK otomatis pada check dan save.
- Damage = dadu senjata + modifier ability. Cantrip serangan: tanpa modifier. Minimal 0.
  Rumus lama attack - defense dihapus saat T-025 (SRD tidak punya defense).
- Melee: STR; finesse: STR atau DEX yang lebih tinggi; jarak jauh: DEX.
- Tampilan: "d20 (14) + 5 = 19 vs AC 13 - KENA". Advantage menampilkan kedua angka. Masuk ticker dan log.
- DIPUTUSKAN: animasi angka berputar 1,2 detik, hasil bertahan 0,8 detik; tap untuk lewati. Berlaku untuk pemain dan musuh.
- DIPUTUSKAN: initiative dipakai, masuk bersama T-025. Desain di bagian 5.

## 2. Ability score
- STR, DEX, CON, INT, WIS, CHA. Modifier = floor((skor - 10) / 2).
  GDScript: floori((skor - 10) / 2.0), karena pembagian integer salah untuk skor ganjil di bawah 10.
- Skor = standard array (15,14,13,12,10,8) + bonus race (tabel di RENCANA_DATABASE.md). Maks 20.
- Proficiency bonus: +2 level 1-4.
- HP level 1 = hit die penuh + mod CON (Hill Dwarf +1 per level). Naik level: (die/2 + 1) + mod CON.
- AC ikut rumus armor T-021. Spell attack = d20 + mod + prof; spell save DC = 8 + mod + prof.
- Saving throw: proficiency sesuai class_database.gd.

| Kelas | STR | DEX | CON | INT | WIS | CHA |
|---|---|---|---|---|---|---|
| Barbarian | 15 | 13 | 14 | 8 | 12 | 10 |
| Bard | 8 | 14 | 13 | 10 | 12 | 15 |
| Cleric | 14 | 8 | 13 | 10 | 15 | 12 |
| Druid | 8 | 13 | 14 | 12 | 15 | 10 |
| Fighter | 15 | 13 | 14 | 8 | 12 | 10 |
| Monk | 10 | 15 | 13 | 8 | 14 | 12 |
| Paladin | 15 | 8 | 13 | 10 | 12 | 14 |
| Ranger | 10 | 15 | 13 | 8 | 14 | 12 |
| Rogue | 8 | 15 | 14 | 13 | 12 | 10 |
| Sorcerer | 8 | 13 | 14 | 10 | 12 | 15 |
| Warlock | 8 | 13 | 14 | 12 | 10 | 15 |
| Wizard | 8 | 13 | 14 | 15 | 12 | 10 |

Susunan di atas usulan DES-1 (SRD hanya memberi angkanya).
- DIPUTUSKAN: pemain memilih salah satu metode (SRD 5.2.1). Bonus race ditambahkan sesudahnya.
  - Standard array: 15,14,13,12,10,8. Terisi otomatis sesuai tabel, bisa ditukar.
  - Point buy: 27 poin, skor 8-15. Biaya 8=0, 9=1, 10=2, 11=3, 12=4, 13=5, 14=7, 15=9. Tampilkan sisa poin.
  - Random: 4d6 buang terendah, 6 kali, lalu pemain menempatkan hasilnya.
  - Ganti metode = isian direset. Hasil random disimpan, tidak dilempar ulang saat pindah metode.
- DIPUTUSKAN: random boleh lempar ulang maksimal 3 kali per karakter baru (total 4 lemparan). Hasil terakhir yang dipakai.
  Tampilkan "Lempar ulang (sisa n)"; tombol nonaktif saat 0. Ganti metode tidak mengisi ulang jatah.

## 3. Skill check
Check = d20 + mod ability + proficiency (bila proficient) vs DC.

| Ability | Skill |
|---|---|
| STR | Athletics |
| DEX | Acrobatics, Sleight of Hand, Stealth |
| INT | Arcana, History, Investigation, Nature, Religion |
| WIS | Animal Handling, Insight, Medicine, Perception, Survival |
| CHA | Deception, Intimidation, Performance, Persuasion |

DC: sangat mudah 5, mudah 10, sedang 15, sulit 20, sangat sulit 25, hampir mustahil 30.
Passive score = 10 + modifier total (advantage +5, disadvantage -5).

| Kelas | Jumlah | Pilihan |
|---|---|---|
| Barbarian | 2 | Animal Handling, Athletics, Intimidation, Nature, Perception, Survival |
| Bard | 3 | semua skill |
| Cleric | 2 | History, Insight, Medicine, Persuasion, Religion |
| Druid | 2 | Arcana, Animal Handling, Insight, Medicine, Nature, Perception, Religion, Survival |
| Fighter | 2 | Acrobatics, Animal Handling, Athletics, History, Insight, Intimidation, Perception, Survival |
| Monk | 2 | Acrobatics, Athletics, History, Insight, Religion, Stealth |
| Paladin | 2 | Athletics, Insight, Intimidation, Medicine, Persuasion, Religion |
| Ranger | 3 | Animal Handling, Athletics, Insight, Investigation, Nature, Perception, Stealth, Survival |
| Rogue | 4 | Acrobatics, Athletics, Deception, Insight, Intimidation, Investigation, Perception, Performance, Persuasion, Sleight of Hand, Stealth |
| Sorcerer | 2 | Arcana, Deception, Insight, Intimidation, Persuasion, Religion |
| Warlock | 2 | Arcana, Deception, History, Intimidation, Investigation, Nature, Religion |
| Wizard | 2 | Arcana, History, Insight, Investigation, Medicine, Religion |

- Dari race: Elf Perception; Half-Orc Intimidation; Half-Elf 2 bebas (T-021). Tidak boleh dobel.
- Rogue level 1 Expertise: proficiency dobel pada 2 skill yang dikuasai (thieves' tools belum dipakai).
- DIPUTUSKAN: background dikerjakan di fase prolog & interaction, bersama skill check (saat efeknya baru terasa).
- DIPUTUSKAN: check gagal tidak menghentikan cerita; ada konsekuensi, tanpa ulang pada check yang sama.
- DIPUTUSKAN: tampilkan DC dan peluang berhasil.

## 4. Data dan antarmuka (usulan untuk DEV-3/DEV-1)
- roll(count, sides, bonus) -> {rolls, total}
- d20_test(bonus, target, mode) -> {rolls, chosen, total, success, critical}
  mode: normal | advantage | disadvantage. Critical hanya dipakai attack.
- character.abilities = {str, dex, con, int, wis, cha}; character.skills = []; character.expertise = []
- RNG bisa diberi seed untuk tes.

## 5. Initiative dan turn order
Kondisi sekarang: urutan tetap (pemain, lalu semua musuh); belum ada desain initiative.
- Awal combat: tiap peserta d20 + mod DEX. Musuh sejenis berbagi satu lemparan. Semua hasil dianimasikan bersamaan.
- Data musuh perlu dex_mod (Goblin dan Skeleton di SRD: +2).
- Urut dari tertinggi, tetap sampai combat selesai. 1 ronde = semua yang hidup sudah bergiliran.
- DIPUTUSKAN: seri = mod DEX lebih tinggi dulu; masih seri, pemain dulu.
- Giliran pemain: reset gerak, action, bonus action. Giliran musuh: otomatis, kamera fokus ke musuh, input perintah nonaktif.
- Unit mati dilewati dan hilang dari daftar. Menang/kalah dicek setelah tiap giliran.
- Surprise: belum dibuat.
- HUD kiri atas: "ROUND n" + deretan chip sesuai urutan (ikon/inisial, warna pemain vs musuh, angka initiative).
  Chip aktif diberi bingkai antique gold dan diperbesar. Maksimal 5 terlihat, sisanya "+n". Tap chip = fokus ke unit (area sentuh 48 dp).
- Data: build_hud_state()["round"], ["turn_order"] = [{id, name, side, initiative, active}]. Disepakati di tiket sebelum ditulis.

## 6. Waktu pengerjaan yang disarankan
| Isi | Kapan | Akun |
|---|---|---|
| Ability score, 3 metode (data) | T-024, setelah Playtest 0 | DEV-3, DEV-4 |
| Layar pilih ability score + bonus Half-Elf | tiket UI baru sesudah T-024 | DEV-2 |
| Dice di combat, initiative, turn order, animasi | T-025 | DEV-1, DEV-2, DEV-3, DEV-4 |
| Skill check dan background | fase prolog & interaction | DES-1, DEV-1, DEV-2 |

T-025 jadi besar; saran dipecah: T-025a dice + damage, T-025b initiative + turn order.

## Kriteria selesai (saat implementasi)
- [ ] Modifier benar untuk skor 8-20
- [ ] Advantage/disadvantage dan natural 20/1 sesuai aturan
- [ ] 12 kelas x 9 race menghasilkan skor, HP, dan AC
- [ ] Jumlah pilihan skill sesuai kelas, tanpa dobel
- [ ] Lempar ulang random berhenti setelah 3 kali
- [ ] Point buy tidak bisa melebihi 27 poin
- [ ] Turn order sesuai initiative; unit mati dilewati
- [ ] Hasil lemparan terlihat dan terbaca di HP
