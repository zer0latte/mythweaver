# NASKAH PT1 - The Lantern of Ashford Keep (T-102)
DES-1, 27 Des 2026. Sumber: LORE_ASHFORD_v3.md, TIKET_PT1.md. Teks Inggris, ID untuk tr().

## S2 - Prolog
Latar: `illustration_ashford_01_prologue.png` | lanjut S2A

| ID | Speaker | Teks |
|---|---|---|
| PRO_01 | narator | A hundred nights ago, goblins seized Ashford Keep and put out its lantern. |
| PRO_02 | narator | The knights are stretched thin, guarding one village after another. None can be spared to retake the hill. |
| PRO_03 | narator | Now the dead are beginning to wake. |
| PRO_04 | narator | Climb the tower. Reclaim the flame-stone. Bring back the light. |

## S2A - Gerbang desa
Latar: `illustration_ashford_02_gate.png` | lanjut S2B

| ID | Speaker | Teks |
|---|---|---|
| GATE_01 | narator | Your boots are worn thin when the village gate comes into view. Far up the hill, the tower of Ashford stands dark. |
| GATE_02 | Bram | Halt! Uh... you're not a goblin. |
| GATE_03 | Player | Not the last time I checked. |
| GATE_04 | narator | You hand him your quest notice. The young soldier lowers his spear, a little ashamed. |
| GATE_05 | Bram | The city guild's seal. So someone did read our letters. |
| GATE_06 | Bram | Come with me. Don't stay outside once the sun is down. |

## S2B - Desa
Latar: `illustration_ashford_07_village.png` | lanjut S3

| ID | Speaker | Teks |
|---|---|---|
| VIL_01 | narator | Boards cover the windows. A mother counts candles in her doorway. |
| VIL_02 | narator | By the well, two old men argue in low voices about scratching sounds from the graveyard. |
| VIL_03 | Bram | Nights here used to be boring. I miss that. |

## S3 - Kantor Warden (autosave)
Latar: `illustration_ashford_08_warden_office.png` | lanjut pilihan PERSUADE

| ID | Speaker | Teks |
|---|---|---|
| OFF_01 | narator | A narrow room smelling of candle wax. A map of the keep lies on the table, weighed down by a dented helm. |
| OFF_02 | narator | A pendant at the Warden's throat glows a faint gold. |
| OFF_03 | Maren | A hundred nights ago they came all at once, as if someone had given a signal. We lost the keep before the second bell. |
| OFF_04 | Player | You have knights. Why call for an outsider? |
| OFF_05 | Maren | Ashford is the largest village, not the only one. Goblins visit every one of these. |
| OFF_06 | Maren | If I pull my swords and spears to storm the keep, by morning some village is ash. |
| OFF_07 | Player | What do you need? |
| OFF_08 | Maren | The flame-stone. The goblins tore it from the lantern. Take it back, carry it to the top of the tower, and light it. |
| OFF_09 | Player | Is that all? |
| OFF_10 | Maren | The rest is safe, in a place they cannot open. |

## S3P - Persuasion DC 12
Latar: `illustration_ashford_08_warden_office.png` | lanjut S3E

| ID | Speaker | Teks |
|---|---|---|
| CHOICE_A | pilihan | The keep is full of goblins and walking dead. That pay is too thin. (Persuasion DC 12) |
| CHOICE_B | pilihan | I'll take the job. |
| PER_OK | Maren | You can count. Take a potion from my own supply. Keep it safe. |
| PER_FAIL | Maren | What I have is already on the table. This village hides no gold. |
| ITEM_01 | narator | Potion added to your inventory. |

## S3E - Berangkat
Latar: `illustration_ashford_08_warden_office.png` | lanjut S3R

| ID | Speaker | Teks |
|---|---|---|
| OFF_11 | Maren | Bram goes with you. I will follow by the old path once the villagers are under cover. |
| OFF_12 | Bram | Me? I mean, of course. Me. |

## S3R - Jalan batu
Latar: `illustration_ashford_02_gate.png` | lanjut E1

| ID | Speaker | Teks |
|---|---|---|
| ROAD_01 | narator | Night falls. The stone road climbs, slick with wet leaves. The keep's gate gapes, one door hanging crooked. |
| ROAD_02 | Bram | I used to stand guard there. The door was straighter then. |
| ROAD_03 | narator | Something small drops from the wall: a goblin scout, blowing a bone whistle. |
| ROAD_04 | Goblin Scout | Human! Humans come back! |
| ROAD_05 | Bram | That one's yours. I'll watch the road behind us! |

## S4 - Halaman, Perception DC 12 (autosave)
Latar: `illustration_ashford_03_courtyard.png` | YARD_OK/FAIL lalu E2

| ID | Speaker | Teks |
|---|---|---|
| YARD_01 | narator | A broken arch, a cracked well, a toppled weapon rack. No sound at all, not even crickets. |
| YARD_02 | Bram | Too quiet. I don't like this kind of quiet. |
| YARD_OK | narator | You catch the glint of an arrowhead behind the arch, and small tracks in the mud. |
| YARD_OK2 | Player | Left. Behind the stones. |
| YARD_FAIL | narator | You only notice when a pebble drops behind you. |
| YARD_FAIL2 | Bram | Ambush! |

## S4B - Sesudah E2
Latar: `illustration_ashford_03_courtyard.png` | lanjut S5

| ID | Speaker | Teks |
|---|---|---|
| AFT_01 | narator | The fallen archer's bones keep twitching for a while. |
| AFT_02 | Bram | That's an old guard uniform... He was buried before I was born. |

## S5 - Api unggun (autosave, long rest, level 2)
Latar: `illustration_ashford_04_campfire.png` | lanjut E3

| ID | Speaker | Teks |
|---|---|---|
| CAMP_01 | narator | A corner of the keep, out of the wind. A small fire. Above, the tower is a black shape against the stars. |
| CAMP_02 | narator | Maren slips through a gap in the wall, his cloak full of thorns. |
| CAMP_03 | Maren | Still alive. Good. |
| CAMP_04 | Bram | One of the old guards is up and walking, Warden. |
| CAMP_05 | Maren | ...With the lantern dark, the guardian's aura does not reach them. |
| CAMP_06 | Player | What aura? |
| CAMP_07 | Maren | The light drives off goblins. What keeps the dead asleep is the First Warden's sword, deep beneath the tower. |
| CAMP_08 | Maren | The lantern only carries its voice to the valley. |
| CAMP_09 | Player | And the sword is safe? |
| CAMP_10 | Maren | Sealed away. Get some sleep. |
| LVL_01 | narator | You rest, and wake stronger. You are now level 2. |

## S5A - Kaki menara (sebelum E3)
Latar: `illustration_ashford_04_campfire.png` | lanjut E3

| ID | Speaker | Teks |
|---|---|---|
| BOSS_00 | narator | A round courtyard. The tower rises without a single crack, while everything around it lies in ruin. |
| BOSS_01 | narator | On the steps sits the goblin boss, the flame-stone burning orange in his fist. |
| BRAM_01 | Bram | I'll hold the lower gate, so nothing comes up behind you. |
| BOSS_02 | Goblin Boss | Hot stone mine! Robe Man says, while dark, hill belongs to goblins! |
| BOSS_03 | Maren | Robe Man? Who? |
| BOSS_04 | Goblin Boss | Ask your corpse later. |

## S5T - Getaran (sesudah E3)
Latar: `illustration_ashford_04_campfire.png` | lanjut S5B

| ID | Speaker | Teks |
|---|---|---|
| QUAKE_01 | narator | Far below your feet, the stone floor shudders once. You both take it for the echo of the fight. |

## S5B - Puncak menara
Latar: `illustration_ashford_05_lantern_lit.png` | lanjut S5C

| ID | Speaker | Teks |
|---|---|---|
| LIGHT_01 | narator | Winding stairs, a cold wind. At the top stands a lantern as tall as a man, its heart empty. |
| LIGHT_02 | narator | You set the flame-stone inside. For a moment, nothing. Then golden light bursts gently and pours down the hill. |
| LIGHT_03 | narator | It sweeps over fields and rooftops. In the forest, goblin cries fade away. |
| LIGHT_04 | Bram | Look! You can see the village again! |

## S5C - Pendant padam
Latar: `illustration_ashford_09_pendant_fade.png` | lanjut S6

| ID | Speaker | Teks |
|---|---|---|
| PEND_01 | narator | Maren smiles for the first time. He looks down, waiting for his pendant to shine in answer to the sword. |
| PEND_02 | narator | The pendant flickers. Dims. Goes dark. |
| PEND_03 | Maren | No... |
| PEND_04 | Player | What is it? |
| PEND_05 | Maren | The light is burning. But nothing answers from below. |

## S6 - Ending
Latar: `illustration_ashford_06_ending.png` | tamat

| ID | Speaker | Teks |
|---|---|---|
| END_01 | narator | Dawn in the valley. Kitchen smoke rises. For the first time in a hundred nights, Ashford sleeps. |
| END_02 | narator | The villagers think it is over. Only three people on the hill know the night has not ended. |

## KALAH - Layar kalah
Latar: `latar adegan terakhir` | Retry

| ID | Speaker | Teks |
|---|---|---|
| DEFEAT_01 | narator | Your strength fails, and the lantern stays dark. For now. |

## Alur combat
| Encounter | Susunan | Ally |
|---|---|---|
| E1 | 1 goblin scout | tanpa ally |
| E2 berhasil | 1 goblin scout + 1 skeleton archer, pemain duluan | Bram |
| E2 gagal | 2 goblin scout + 1 skeleton archer | Bram |
| E3 | goblin boss + goblin archer | Maren |

- Perception: berhasil = YARD_OK, YARD_OK2; gagal = YARD_FAIL, YARD_FAIL2.
- Persuasion: CHOICE_A berhasil = PER_OK, ITEM_01 (+1 potion); gagal = PER_FAIL. CHOICE_B langsung ke S3E.

## Spek chat bubble (1280x720, warna Style Bible v2)
- Latar ilustrasi penuh. Bubble di bawah: 1040x200, panel #1F2725 88%, sudut 16, margin bawah 112.
- NPC: token 128 px di kiri. Player: token di kanan, bingkai gold. Narator: tanpa token dan nama, teks di tengah.
- Nama speaker 24 px gold; teks 28 px parchment, maks 3 baris. Satu bubble per baris naskah.
- Tombol tinggi 88 di bawah bubble: AUTO, SPEED (1x/2x), SKIP. Tap = tampilkan penuh, tap lagi = lanjut.
- AUTO: jeda 1,5 detik + 1 detik per 30 karakter, dibagi kecepatan.
- SKIP berhenti di pilihan, skill check, dan combat.
- Pilihan: 2 tombol bertumpuk 1040x88 menggantikan bubble; AUTO berhenti.

| Speaker | Token |
|---|---|
| Player | potongan potret pilihan pemain |
| Maren | potongan portrait_npc_warden_maren_01.png |
| Bram | token_human_keep_soldier_01.png |
| Goblin Scout | token_goblin_scout_01.png |
| Goblin Boss | token_goblin_boss_01.png |

## Perlu keputusan director
1. `02_gate` baru menggambarkan gerbang desa, padahal jalan batu butuh gerbang keep. Saran: dipakai untuk gerbang desa; S3R memakai 03_courtyard sampai ada gambar gerbang keep.
2. Kaki menara belum punya ilustrasi (sementara 04_campfire). Saran: tambah illustration_ashford_10_tower_foot.
3. Lore tidak menyebut posisi Bram di E1 dan E3. Naskah: dia menjaga jalan belakang (ROAD_05, BRAM_01). Saran: setuju.
4. Pembuka Adventure 2 (lore bagian 6) tidak dimasukkan. Saran: tetap untuk tiket Adventure 2.
