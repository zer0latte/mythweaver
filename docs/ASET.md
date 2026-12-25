# MYTHWEAVER - STRUKTUR, PENAMAAN, DAN DAFTAR ASET (T-083, 25 Des 2026)

## 1. Aturan nama
- huruf kecil, underscore, tanpa spasi; nomor varian dua digit (_01). Tidak ada lagi _v02, _t059, _uji.
- Gambar baru menggantikan yang lama = nama sama (riwayat dipegang Git). Varian yang hidup berdampingan = _02.
- Ras pakai nama di race_database: half_elf, half_orc (bukan orc).

| Kategori | Pola | Folder |
|---|---|---|
| Potret karakter | portrait_<class>_<ras>_<gender>_NN.png | art/characters/ |
| Potret NPC | portrait_npc_<nama>_NN.png | art/characters/npcs/ |
| Token musuh | token_<musuh>_NN.png | art/enemies/ |
| Token NPC | token_<ras>_<peran>_NN.png | art/characters/npcs/ |
| Ilustrasi cerita | illustration_<adventure>_NN_<adegan>.png | art/environments/<adventure>_keep/ |
| Latar layar | background_<layar>_NN.png | art/environments/backgrounds/ |
| Battle map | map_<lokasi>_NN.png | art/maps/ |
| Emblem class | emblem_<class>.png (tanpa nomor, sesuai kode) | art/ui/emblems/ |
| UI dekorasi/ikon | ui_<jenis>_<nama>_NN.png / icon_<nama>.png | art/ui/ |
| Item | item_<nama>_NN.png | art/items/ |
| Referensi gaya | reference_<nama>_NN.png | art/references/ |
| Musik | music_<momen>_<idPixabay>.mp3 (ID WAJIB, dibaca music.gd) | audio/music/ |
| Jingle | jingle_<momen>_NN.ogg | audio/jingle/ |
| SFX | sfx_<aksi>_<detail>_NN.wav | audio/sfx/ |
| Suara narasi | voice_<id naskah>.ogg (mis. voice_pro_01.ogg) | audio/voice/ |

## 2. Bagan pohon
[ada] = ada di repo. [belum] = dibutuhkan/direncanakan.

assets/
├── art/
│   ├── characters/
│   │   ├── portrait_barbarian_dwarf_male_01.png        [ada]
│   │   ├── portrait_bard_human_female_01.png           [ada]
│   │   ├── portrait_cleric_elf_female_01.png           [ada]
│   │   ├── portrait_druid_dwarf_female_01.png          [ada]
│   │   ├── portrait_fighter_human_male_01.png          [ada]
│   │   ├── portrait_monk_half_orc_male_01.png          [ada]
│   │   ├── portrait_paladin_dragonborn_male_01.png     [ada]
│   │   ├── portrait_paladin_halfling_male_01.png       [ada]
│   │   ├── portrait_ranger_human_female_01.png         [ada]
│   │   ├── portrait_rogue_elf_male_01.png              [ada]
│   │   ├── portrait_sorcerer_halfling_female_01.png    [ada]
│   │   ├── portrait_warlock_tiefling_female_01.png     [ada]
│   │   ├── portrait_wizard_elf_female_01.png           [ada]
│   │   ├── portrait_wizard_human_male_01.png           [ada]
│   │   ├── (Gnome M/F, Half-Elf M/F, Dragonborn F, Half-Orc F, Tiefling M)  [belum]
│   │   └── npcs/
│   │       ├── portrait_npc_warden_maren_01.png        [ada]
│   │       └── token_human_keep_soldier_01.png         [file ada, belum dicek di repo]
│   ├── enemies/
│   │   ├── token_goblin_scout_01.png                   [ada]
│   │   ├── token_skeleton_warrior_01.png               [ada]
│   │   ├── token_goblin_boss_01.png                    [ada]
│   │   └── token_skeleton_archer_01.png, token_goblin_archer_01.png  [belum]
│   ├── environments/
│   │   ├── ashford_keep/
│   │   │   ├── illustration_ashford_01_prologue.png    [ada]
│   │   │   ├── illustration_ashford_02_gate.png        [ada]
│   │   │   ├── illustration_ashford_03_courtyard.png   [file ada, belum dicek di repo]
│   │   │   ├── illustration_ashford_04_campfire.png    [perlu revisi]
│   │   │   ├── illustration_ashford_05_lantern_lit.png [file ada, belum dicek di repo]
│   │   │   └── illustration_ashford_06_ending.png      [file ada, belum dicek di repo]
│   │   └── backgrounds/
│   │       ├── background_menu_01.png                  [ada]
│   │       ├── background_menu_02.png                  [ada]
│   │       └── background_charselect_01.png            [ada]
│   ├── maps/
│   │   └── map_fortress_ruins_01.png                   [ada]
│   ├── ui/
│   │   ├── cracks/ui_crack_corner_01.png               [ada, lisensi perlu dicek]
│   │   └── emblems/emblem_<12 class>.png               [belum]
│   ├── items/                                          [belum]
│   └── references/
│       └── reference_master_style_01.png               [ada]
├── audio/
│   ├── music/
│   │   ├── music_menu_236809.mp3                       [ada]
│   │   ├── music_charselect_420207.mp3                 [ada]
│   │   ├── music_narration_463719.mp3                  [ada]
│   │   ├── music_combat_217791.mp3                     [ada]
│   │   └── music_boss_239599.mp3                       [ada]
│   ├── jingle/  (jingle_victory_01, jingle_defeat_01)  [belum di repo]
│   ├── sfx/                                            [belum]
│   └── voice/   (voice_pro_01 ... )                    [belum]
└── _archive/  (.gdignore: tidak diimpor/diekspor; 4 potret lama + 3 duplikat token)

## 3. Daftar copy-paste untuk yang masih kurang
portrait_bard_gnome_male_01.png            (class contoh, boleh diganti)
portrait_wizard_gnome_female_01.png        (class contoh)
portrait_ranger_half_elf_male_01.png       (class contoh)
portrait_bard_half_elf_female_01.png       (class contoh)
portrait_<class>_dragonborn_female_01.png
portrait_<class>_half_orc_female_01.png
portrait_<class>_tiefling_male_01.png
token_skeleton_archer_01.png
token_goblin_archer_01.png
emblem_barbarian.png
emblem_bard.png
emblem_cleric.png
emblem_druid.png
emblem_fighter.png
emblem_monk.png
emblem_paladin.png
emblem_ranger.png
emblem_rogue.png
emblem_sorcerer.png
emblem_warlock.png
emblem_wizard.png

## 4. Catatan untuk DEV (WAJIB dibaca)
1. git pull DULU sebelum menyentuh file apa pun. main.gd, character_select.gd, mythweaver_background.tscn berubah.
2. Jangan salin versi lama file tersebut dari chat/lampiran sebelumnya.
3. Path lama sudah tidak ada. Cek path baru di dokumen ini.
4. Field "id" potret di character_select.gd (mis. fighter_human_male_v02_uji) SENGAJA tidak diubah:
   itu portrait_id karakter, bukan nama file.
5. music.gd mencari ID Pixabay di nama file. Jangan hapus angkanya.
6. load()/preload() peka huruf besar/kecil di export Android. Selalu huruf kecil.
7. Rename berikutnya: lewat panel FileSystem Godot atau git mv file + .import, lalu tes.
8. Commit: "[KODE][ID] ringkasan"; sertakan .import dan .uid; jangan commit .godot/.

## 5. Peta nama lama -> baru
- assets/art/characters/portrait_barbarian_dwarf_male_v02.png  ->  assets/art/characters/portrait_barbarian_dwarf_male_01.png
- assets/art/characters/portrait_bard_human_female_t059_v01.png  ->  assets/art/characters/portrait_bard_human_female_01.png
- assets/art/characters/portrait_cleric_elf_female_t059_v2.1.png  ->  assets/art/characters/portrait_cleric_elf_female_01.png
- assets/art/characters/portrait_druid_dwarf_female_v02.png  ->  assets/art/characters/portrait_druid_dwarf_female_01.png
- assets/art/characters/portrait_fighter_human_male_v02_uji.png  ->  assets/art/characters/portrait_fighter_human_male_01.png
- assets/art/characters/portrait_monk_orc_male_v02.png  ->  assets/art/characters/portrait_monk_half_orc_male_01.png
- assets/art/characters/portrait_paladin_dragonborn_male_v02.png  ->  assets/art/characters/portrait_paladin_dragonborn_male_01.png
- assets/art/characters/portrait_paladin_halfling_male_v02.png  ->  assets/art/characters/portrait_paladin_halfling_male_01.png
- assets/art/characters/portrait_ranger_human_female_t059_v01.png  ->  assets/art/characters/portrait_ranger_human_female_01.png
- assets/art/characters/portrait_rogue_elf_male_t059_v2.1.png  ->  assets/art/characters/portrait_rogue_elf_male_01.png
- assets/art/characters/portrait_sorcerer_halfling_female_v02.png  ->  assets/art/characters/portrait_sorcerer_halfling_female_01.png
- assets/art/characters/portrait_warlock_tiefling_female_v02.png  ->  assets/art/characters/portrait_warlock_tiefling_female_01.png
- assets/art/characters/portrait_wizard_elf_female_t059_v01.png  ->  assets/art/characters/portrait_wizard_elf_female_01.png
- assets/art/characters/portrait_wizard_human_male_t059_v2.1.png  ->  assets/art/characters/portrait_wizard_human_male_01.png
- assets/art/characters/npcs/portrait_npc_warden_maren_v02.png  ->  assets/art/characters/npcs/portrait_npc_warden_maren_01.png
- assets/art/enemies/goblin_token.png  ->  assets/art/enemies/token_goblin_scout_01.png
- assets/art/enemies/skeleton_token.png  ->  assets/art/enemies/token_skeleton_warrior_01.png
- assets/art/enemies/goblin_boss_token.png  ->  assets/art/enemies/token_goblin_boss_01.png
- assets/art/environments/ashford_keep/illustration_narration_01_ashford_keep_lantern.png  ->  assets/art/environments/ashford_keep/illustration_ashford_01_prologue.png
- assets/art/environments/ashford_keep/illustration_narration_01_warden_maren_greeting.png  ->  assets/art/environments/ashford_keep/illustration_ashford_02_gate.png
- assets/art/environments/ashford_keep/illustration_menu_ashford_keep_ruined.png  ->  assets/art/environments/backgrounds/background_menu_01.png
- assets/art/environments/ruins/Ruined Fortress Beneath a Golden Sky.png  ->  assets/art/environments/backgrounds/background_menu_02.png
- assets/art/environments/ashford_keep/illustration_menu_ashford_keep_hallroom.png  ->  assets/art/environments/backgrounds/background_charselect_01.png
- assets/art/maps/environment_fortress_ruins_battle_map_v01.png  ->  assets/art/maps/map_fortress_ruins_01.png
- assets/art/references/master_style.png  ->  assets/art/references/reference_master_style_01.png
- assets/art/ui/cracks/pngtree-soil-crack-drought-transparent-vector-png-image_6601100.png  ->  assets/art/ui/cracks/ui_crack_corner_01.png
- assets/audio/music/deuslower-medieval-ambient-236809.mp3  ->  assets/audio/music/music_menu_236809.mp3
- assets/audio/music/forgotten-hero-records-fantasy-medieval-melody-420207.mp3  ->  assets/audio/music/music_charselect_420207.mp3
- assets/audio/music/forgotten-hero-records-medieval-quiet-shore-463719.mp3  ->  assets/audio/music/music_narration_463719.mp3
- assets/audio/music/nickpanek-tense-medieval-score-for-video-games-217791.mp3  ->  assets/audio/music/music_combat_217791.mp3
- assets/audio/music/deuslower-fantasy-medieval-epic-music-239599.mp3  ->  assets/audio/music/music_boss_239599.mp3
- assets/art/characters/portrait_bard_human_female_v01.png  ->  assets/_archive/portrait_bard_human_female_v01.png
- assets/art/characters/portrait_ranger_human_female_v01.png  ->  assets/_archive/portrait_ranger_human_female_v01.png
- assets/art/characters/portrait_wizard_human_male_v01.png  ->  assets/_archive/portrait_wizard_human_male_v01.png
- assets/art/characters/portrait_fighter_human_male_v01.png  ->  assets/_archive/portrait_fighter_human_male_v01.png
- assets/art/enemies/enemy_goblin_boss_v01.png  ->  assets/_archive/enemy_goblin_boss_v01.png
- assets/art/enemies/enemy_goblin_scout_t059_v01.png  ->  assets/_archive/enemy_goblin_scout_t059_v01.png
- assets/art/enemies/enemy_skeleton_warrior_t059_v01.png  ->  assets/_archive/enemy_skeleton_warrior_t059_v01.png
