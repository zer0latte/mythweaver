# Alur Playtest 1: adventure tutorial (disetujui director, 24 Des 2026)

Judul kerja: **The Lantern of Ashford Keep** (cerita orisinal). Teks dalam game bahasa Inggris.

## Alur layar
| ID | Layar | Isi | Aset |
|---|---|---|---|
| S0 | Main menu | New Game, Continue, Settings, Credits | latar reruntuhan, musik menu |
| S0b | Choose Adventure | dibuka dari New Game; daftar adventure | latar menu |
| S1 | Buat karakter | Race, Class, Ability, Identity, Summary | latar aula, musik char select |
| S2 | Prolog | narasi 4 kalimat | ilustrasi 1, musik narasi |
| S3 | Gerbang | NPC Warden Maren memberi tugas | ilustrasi 2, potret Maren |
| E1 | Combat 1 | 1 Goblin Scout | battle map, musik combat |
| S4 | Halaman dalam | skill check Perception DC 12 | ilustrasi 3 |
| E2 | Combat 2 | Goblin Scout + Skeleton Archer | battle map, musik combat |
| S5 | Api unggun | long rest, naik ke level 2 (milestone) | latar, musik narasi |
| E3 | Boss | Goblin Boss | musik boss, token boss |
| S6 | Akhir | lentera menyala, ringkasan | ilustrasi 4 |

Kalah di combat: Retry encounter, atau kembali ke main menu.
Skill check berhasil: pemain mendapat giliran pertama di E2. Gagal: initiative dilempar biasa. Cerita tetap lanjut.
Save otomatis di awal S3, S4, dan S5.

## Naskah (dipoles DES-1, ID untuk tr())
- PRO_01: For a hundred nights, the great lantern above Ashford Keep has stayed dark.
- PRO_02: Without its light, the old dead stir, and goblins grow bold along the eastern road.
- PRO_03: In the village below, no one truly sleeps. They bar their doors, and they listen.
- PRO_04: You arrive at dusk with worn boots, a few belongings, and your name.
- GATE_01: Maren: You came. Good. I had almost stopped hoping anyone would.
- GATE_02: Maren: Goblins carried the lantern's flame-stone into the keep. Please, bring it home.
- GATE_03: Maren: Take care. One of their scouts has already seen you.
- YARD_01: The courtyard is silent. Far too silent.
- YARD_OK: A bowstring creaks behind the broken arch. You hear it in time to move first.
- YARD_FAIL: Something shifts in the dark. By the time you turn, your enemies are ready.
- CAMP_01: The fire is small, but it is enough. You rest, and wake stronger than before.
- BOSS_00 (baru): At the foot of the lantern tower, a goblin chief clutches a glowing stone.
- BOSS_01: "My shiny!" the goblin chief snarls. "Mine! You no take!"
- DEFEAT_01 (baru): Your strength fails, and the lantern stays dark. For now.
- END_01: The flame-stone settles into its cradle, and warm light spills across the valley.
- END_02: Tonight, for the first time in a hundred nights, Ashford sleeps.

Catatan naskah: "Maren:" ditampilkan sebagai label nama, bukan bagian teks. Semua baris di bawah 180 karakter.
YARD_FAIL tidak menjanjikan keuntungan mekanik bagi musuh, sesuai aturan "initiative dilempar biasa".

## Keputusan director
- Judul "The Lantern of Ashford Keep", NPC Warden Maren, dan gaya bicara Goblin Boss dipakai.
- S5: naik level 2 hanya menambah HP (aturan SRD: lempar/rata-rata hit die + mod CON). Fitur class level 2 menyusul.
- E3: Goblin Boss memakai statblock SRD apa adanya, tanpa pengurangan HP.
- Menu: New Game -> Choose Adventure -> buat karakter -> prolog. CONTINUE tampil bila ada save.

## S0b - Choose Adventure (1280x720, gaya T-048)
- Judul "Choose Your Adventure". Daftar kartu vertikal yang bisa digulir, tiap kartu 1216x140, jarak 16.
  1. The Lantern of Ashford Keep - label "Tutorial", satu kalimat ringkas: "Relight the lantern that guards Ashford."
  2. "More Adventures Coming Soon..." - redup, tidak bisa dipilih.
- Ketuk kartu = terpilih (bingkai gold). BACK kiri bawah, NEXT kanan bawah (nonaktif sampai ada pilihan).
- Data: adventures[] = {id, title, tag, summary, available}. Adventure baru cukup menambah data.
- Tombol back Android = kembali ke main menu.

## Catatan
- DC boleh diubah director. DES-1 memoles naskah dan menambah terjemahan Indonesia bila diminta.
- Ilustrasi prolog dibuat SETELAH alur disetujui.
