# MYTHWEAVER - PROJECT HANDOFF v48 (MASTER, MULTI-DEPARTEMEN)
Updated: 23 December 2026, lognote 02:50 WITA (logout)
Tagline: Weave Your Own Legend
Supersedes: v32, v31, v30, v29, dan semua versi sebelumnya.
Penulis/pemegang dokumen: akun PM (asisten manajer proyek). Akun lain TIDAK mengedit handoff; kirim LAPORAN (0D).
Bagian 0B, 0C, 0D, 0E DISETUJUI user 23 Des (label [USULAN] dicabut).

## MULAI DI CHAT / AKUN BARU (BACA DULU)
Lampirkan: (1) handoff ini, (2) file yang menjadi wilayah departemen (0B), (3) tiket (0D).
Tulis: "cast resume, saya akun [KODE], tiket [ID]".
AI: balas bahasa Indonesia santai (user pakai gw/lu); baca file sebelum mengklaim isinya; kerjakan hanya wilayah
akunmu. Repo private zer0latte/mythweaver: hanya bisa dibaca bila GitHub terhubung, dan hanya yang sudah di-push.
Memori chat tidak ikut pindah antar akun.

## 0A. STATUS TERKINI (satu-satunya bagian status)
Per 24 Des 2026, 17:53 WITA. HEAD diperiksa: d05b52d.
SELESAI (user-confirmed): A0-A5.4 (kecuali A4.3c), SFX, U1, T-001b s.d. T-022 yang pernah dibuka, T-006a/b, T-027.
BERJALAN: Playtest 0 (2 tester diajak; pengiriman APK dan form belum dikonfirmasi).
BELUM: A4.3c (ditunda), ability score di game, dice damage, initiative, leveling, alur menu 4 layar, skill check,
interaction, exploration, artwork karakter/lingkungan (U4-U5).
SPESIFIKASI DISETUJUI: T-021 (perlengkapan), T-027 (dice, ability score, skill check, initiative).
[USULAN PM] Playtest 1: combat dipicu otomatis dari adegan, tanpa tombol roll initiative; layar ability score dibuat
sekalian dengan alur menu di fase 3 (fase 2 pakai standard array otomatis); T-023 dan art token boleh paralel.
TERBUKA: .gitignore belum memuat *.keystore; repo PUBLIC; PNG cracks (T-010).
RENCANA COMBAT LANJUTAN (user, 24 Des): AI menjaga jarak/hit and run, opportunity attack, Disengage dan Dash di
menu ACTION, musuh keluar map = keluar combat. Rincian di bagian 0F; semuanya DISETUJUI user 24 Des.
LOG: 33:05 + 16:57-17:53 dikurangi 15 menit (41m) = 33 jam 46 menit.

PEMBARUAN v48 (24 Des): T-023 selesai (user-confirmed; per HEAD 2886a51 laporan dan perubahannya belum ada di repo).
KEPUTUSAN: ability ditulis singkatan: str, dex, con, int, wis, cha (data) dan STR, DEX, ... (tampilan).
T-030 (DEV-3, sesudah T-023 di-push): seragamkan race_database dan class_database ke singkatan; cek pembacanya.
Urutan data: T-023 -> T-030 -> T-024.

## 0B. DEPARTEMEN, PERAN, DAN WILAYAH FILE (8 Claude + 5 ChatGPT)
| Kode | AI | Peran | Wilayah | Aktif | Cadangan |
|---|---|---|---|---|---|
| PM | Claude | Manajer: handoff, tiket, prioritas, log jam | docs/HANDOFF.md | inti | PM-2 |
| PM-2 | Claude | Cadangan PM (Claude-8) | docs/HANDOFF.md, hanya saat PM tidak bisa | cadangan | - |
| DEV-1 | Claude | Lead gameplay | main.gd, main.tscn, project.godot | inti | DEV-2 |
| DEV-2 | Claude | UI | combat_hud.gd, character_select, main_menu, prologue | per tiket | DEV-3 |
| DEV-3 | Claude | Data & aturan | scripts/data/, game_manager.gd, data/ | per tiket | DEV-5 |
| DEV-4 | Claude | QA & review | tests/ | inti | DEV-5 |
| DEV-5 | Claude | Audio teknis & build | sfx.gd, export_presets.cfg | per tiket | DEV-3 |
| DES-1 | Claude | Game design & UI/UX | docs spesifikasi & Style Bible, addons/mythweaver_ui/ | inti | PM |
| GPT-1 | ChatGPT | Art karakter & musuh, pemegang ledger | assets/art/characters/, enemies/, references/, ASSET_LEDGER.md | aktif | GPT-3 |
| GPT-2 | ChatGPT | Narasi | docs/narasi/ | belum | DES-1 |
| GPT-3 | ChatGPT | Art lingkungan & battle map | assets/art/environments/ | mulai U4 | GPT-4 |
| GPT-4 | ChatGPT | Item, props, dekorasi UI | assets/art/items/, ui/ | per tiket | GPT-1 |
| GPT-5 | ChatGPT | Musik & SFX (brief, aset) | docs/audio/, assets/audio/ | belum | DES-1 (brief) |

Kepemilikan file mengikuti PERAN. Bila satu akun kena limit: akun itu (atau user) isi laporan, push, lalu cadangan
mengambil alih tiket yang sama. Jangan ada dua akun memegang file yang sama.
GPT-3/4/5 mengirim entri ledger ke GPT-1. ChatGPT tidak dipakai di development (tidak ada cadangan dev GPT).

## 0C. ATURAN KOORDINASI (inti aktif: PM, DEV-1, DEV-4, DES-1)
1. Sumber kebenaran: repo + handoff master terbaru. Yang belum di-push dianggap belum ada bagi akun lain.
2. Satu file satu pemilik. Butuh perubahan di file orang lain = buat tiket ke pemiliknya.
3. Maksimal 2 tiket kode aktif sekaligus, di file berbeda (penguji hanya user).
4. Antarmuka HUD: data lewat build_hud_state() (DEV-1), perintah lewat command_pressed (DEV-2).
   Nama field/command baru disepakati di tiket sebelum ditulis.
5. Design -> Dev: spesifikasi tertulis (layar, ukuran, aset/id, kriteria selesai). Dev tidak mengubah desain sendiri;
   Design tidak mengubah script gameplay.
6. Narasi/Audio kelak menyerahkan data/aset ber-id, bukan teks/kode yang ditanam di script.
7. Urutan selesai: tiket -> kerja -> user tes -> review DEV-4 (untuk perubahan besar) -> confirmed ->
   commit "[KODE][ID] ringkasan" -> push -> LAPORAN ke PM.

## 0D. FORMAT TIKET DAN LAPORAN
TIKET: ID | dari -> ke | tujuan | file boleh diubah | bergantung pada | kriteria selesai (checklist tes)
LAPORAN: ID | akun | file diubah | hasil tes user (lolos/gagal/belum) | commit | keputusan baru | sisa/risiko
Perintah: "cast tiket" (PM buat tiket), "cast lapor" (akun lain buat LAPORAN),
"cast integrasi" (PM gabungkan laporan ke handoff).

## 0E. ANTREAN TIKET
| Urutan | Tiket | Akun | Selesai bila |
|---|---|---|---|
| 1 | Playtest 0: kirim APK + FORM_TESTER | user | dua form terisi |
| paralel, data saja | T-023 class_database | DEV-3 | data SRD terverifikasi |
| paralel | T-028 contoh token Goblin & Skeleton (uji gaya) | GPT-1 | user setuju, ledger terisi |
| 2 | T-029 rangkum masukan, buat tiket perbaikan | PM | daftar prioritas |
| fase 2 | T-024 -> T-025a -> T-025b -> T-025c -> T-025d -> T-025e -> T-026 | DEV-3, DEV-4, DEV-1, DEV-2 | |

## 0F. SPESIFIKASI AWAL COMBAT LANJUTAN (dikerjakan setelah T-025a dan T-025b)
T-025c Opportunity attack + aksi:
- Keluar dari jangkauan melee lawan memicu 1 serangan reaction (dua arah, 1 reaction per ronde). SRD 5.1.
- Disengage (Action): gerak giliran ini tidak memicu opportunity attack. Goblin: bonus action (Nimble Escape).
- Dash (Action): tambah gerak sebesar movement untuk giliran ini.
- Menu ACTION diisi dari data: build_hud_state()["actions"] = [{id, name, enabled, reason}] (sepakati di tiket).
T-025d AI (DISETUJUI user 24 Des):
- Ranged menjauh dan tetap punya line of sight. Goblin HP <= 30% mundur; Skeleton tidak mundur.
- Mundur maksimal sekali; bila terpojok, melawan.
T-025e Kabur dari map (DISETUJUI user 24 Des):
- Hanya lewat tile keluar yang ditandai di tepi map, hanya musuh yang sedang kabur.
- Musuh kabur hilang dari turn order; combat menang bila semua musuh mati atau kabur.
- XP musuh kabur setengah (dipakai saat leveling). Pemain kabur belum dibuat.

## 1. PROJECT
- Game tactical RPG 2D, D&D-INSPIRED (bukan menyalin seluruh isi D&D WoTC), mencakup mekanisme inti:
  interaction, exploration, character development, combat.
- Mobile-first (Android), landscape, tetap bisa dimainkan di PC. Godot 4.8 stable, GDScript, Compatibility renderer.
- Developer: pemula coding, laptop low-spec (Windows), 3-4 jam/hari, biaya minimal. Bahasa kerja: Indonesia.
- Peran AI: asisten sekaligus developer. AI menulis kode + rencana; user menjalankan dan mengetes.
- Aturan konten: mekanik "5e-lite" dari SRD 5.1 (CC-BY-4.0, WAJIB atribusi; lihat SRD_ATTRIBUTION.txt).
  Jangan pakai nama/logo D&D di materi publik. Konten WoTC di luar SRD tidak boleh dipakai.

## 2. ATURAN KERJA (WAJIB)
- Semua GDScript pakai karakter TAB, bukan spasi (termasuk file data). Siap copy-paste.
- Sebut path file dan lokasi insert/replace yang persis. Perubahan besar = kirim file lengkap.
  Hindari refactor luas; jaga fitur yang sudah confirmed.
- Satu tugas = satu sesi (1-2 jam) = satu perubahan perilaku + checklist tes. Perubahan murni format/data dipisah
  dari perubahan perilaku dan dites lebih dulu.
- Siklus: "cast next step" -> AI kirim tugas -> user paste + tes -> "cast confirmed" atau "cast tolong error"
  (+ teks error) -> AI update handoff -> user git add/commit/push.
- AI WAJIB membaca file terbaru sebelum mengklaim apa pun tentang kodenya.
- Ide baru di luar sprint masuk PARKING LOT (bagian 12).
- JANGAN membuat Autoload GameManager ganda. JANGAN memanggil fungsi yang belum ada.
  Pakai ", ".join(array) bawaan Godot (hanya untuk array berisi String).
- ATURAN MULTI-ASISTEN: lihat bagian 0C (menggantikan aturan dua-asisten).
- TEKS BARU memakai tr("English text") (teks Inggris sebagai kunci). Teks lama diubah hanya saat file disentuh tugas lain.
  File terjemahan Indonesia (CSV) dibuat belakangan; teks yang belum diterjemahkan jatuh ke Inggris.
- ASSET LEDGER (docs/ASSET_LEDGER.md): setiap aset art/audio dicatat (id, alat, tanggal, prompt, lisensi/ToS, boleh komersial?,
  atribusi). Aset dirujuk lewat id/data, bukan ditanam di kode.
- LOG JAM KERJA: catat per tugas estimasi vs aktual (format di bagian 7) untuk kalibrasi jadwal.

## 3. PATHS, REPOSITORY & GIT
- Folder project: C:\Users\user\Documents\Proyek Game\mythweaver
- "Repo" (repository) = folder project + riwayat perubahannya yang dilacak Git; salinan online-nya di GitHub private:
  github.com/zer0latte/mythweaver (branch main). Rutin tiap tugas selesai (sudah dijalankan user):
    git add .   /   git commit -m "pesan"   /   git push
- SELESAI (user, 21 Des): tag milestone A3 sudah dibuat. Format untuk tag berikutnya (label permanen di satu commit):
    git tag -a a3-selesai -m "A3 selesai: HUD, mesin status, character creation"
    git push origin a3-selesai
- Cek .gitignore berisi ".godot/" (folder cache Godot jangan di-push). Nanti saat build Android: JANGAN commit keystore.
- Scene: res://scenes/ui/main_menu.tscn, character_select.tscn, prologue.tscn; res://scenes/main/main.tscn (Node2D "Main")
- Script: res://scripts/main/main.gd, combat_hud.gd, character_select.gd; main_menu.gd & prologue.gd: lokasi tak dikonfirmasi.
- GameManager (Autoload): res://scripts/systems/game_manager.gd
- Data: res://scripts/data/class_database.gd, ability_database.gd, race_database.gd
- Dokumen: res://docs/SRD_ATTRIBUTION.txt
- Folder data JSON (disiapkan, belum dipakai): res://data/campaigns, classes, items, monsters
- Bersih-bersih (aman, belum dilakukan): hapus node "CombatUI" di main.tscn (main.gd memakai get_node_or_null +
  cek null, jadi aman bila node tidak ada); hapus "scripts/main/main - Copy.gd" bila masih ada.
  Setelah hapus: simpan scene, jalankan game; bila ada masalah, "git restore" file scene.

## 4. KONDISI TERKINI (diverifikasi)
CATATAN v31: detail kode di bagian ini adalah potret 21 Des; status fitur terbaru ada di bagian 0A.
FASE A3 SELESAI. USER-CONFIRMED sampai 21 Des 2026:
- A0 Git/GitHub. A1 AI musuh + HP pemain turun. A2 VICTORY/DEFEAT + RESTART + MAIN MENU. A2.1 gerak berulang,
  konfirmasi serang, layar 1280x720. A2.2 pembenahan main.gd. A3a HUD Control (combat_hud.gd).
- A3b (versi ChatGPT: label turunan) lalu A3b.1 (versi Claude: cmd_state tunggal) - A3b.1 yang terpasang sekarang.
- A3c Character Creation bridge; A3c.1 perbaikan database. Alur penuh: menu -> pilih kelas/ras -> prolog -> dungeon ->
  menang/kalah -> restart/menu.
[main.gd] enum CmdState { IDLE, MOVE_SELECT, ACTION_MENU, BONUS_MENU, CONFIRM_ATTACK, CONFIRM_END_TURN, MOVING };
  change_state() satu pintu; token_is_selected(); is_movement_used(); go_back(); confirm_current(); request_end_turn();
  END_TURN_NEEDS_CONFIRM = true (END TURN 2x). current_turn_phase (PLAYER/ENEMY/VICTORY/DEFEAT) tetap.
  enemy_status_visible = flag info tampilan. 1673 baris; fungsi terpanjang: build_hud_state (116 baris),
  enemy_take_turn (96), find_path (91), attack_enemy (90), _unhandled_input (84), handle_tap (73).
  grid_to_pixel() ada. Zoom/pan sudah diimplementasikan (A4.4, scale + position Node2D, tanpa Camera2D).
  Per 23 Des main.gd > 2000 baris; jumlah baris dan nomor baris lama tidak berlaku, baca file terbaru.
[combat_hud.gd] 420 baris, extends CanvasLayer (layer 10), root Control full-rect, menerima dictionary dari build_hud_state(),
  memancarkan command_pressed. Tidak berisi logika. Aman untuk overlay (tidak ikut kamera).
[game_manager.gd] CLASS_COMBAT_PROFILES 13 profil (Warrior = alias Fighter), semua punya max_hp, attack, defense, ac,
  attack_range, movement. RACE_COMBAT_PROFILES hanya Human (+2 HP) dan Elf (+1 attack, +1 range); ras lain bonus 0.
  Movement tempur dari KELAS (6; Monk/Rogue 7). reset_game() -> Warrior/Human. get_ability_metadata() sudah benar
  (baca ABILITY_DATABASE berkunci nama kelas).
[character_select.gd] 12 kelas (Fighter default) + 9 ras; label "More ... coming soon..."; catatan prototipe untuk kelas
  di luar TUNED_CLASSES [Fighter, Warrior, Ranger]. Scroll berfungsi normal (konfirmasi user).
[Data] class_database (12 kelas), ability_database (record per kelas; Barbarian kini lengkap), race_database (9 ras;
  Dwarf/Halfling/Gnome movement 5). Kemampuan bonus_action yang ada: Barbarian Rage, Bard Bardic Inspiration,
  Fighter Second Wind. Trait ras dan fitur kelas = METADATA, belum mekanik.
Musuh hardcoded: Goblin Scout (hp 12, attack 4, defense 1, ac 13, range 1, movement 3) di (9,3). AI: mendekat lalu menyerang.
Serangan: d20 + attack vs AC; damage = max(1, attack - defense). Satu peta 18x12 (sudah dites 23 Des), 1 musuh, 1 dungeon.
Utang teknis: main.gd besar; HUD mepet saat semua panel terbuka (sisa ~5 px); area di bawah grid kosong;
build_hud_state() dipanggil tiap frame; tombol HUD tetap aktif tapi diabaikan saat token berjalan; belum ada
Credits; umpan balik visual baru sebagian (highlight, angka melayang, HP bar).
Tes: user menguji manual di Godot 4.8. AI menguji otomatis (headless 4.4.1, file asli user): A3b.1 71 tes, data 71
pemeriksaan, alur karakter 108 kombinasi. Tes AI tidak persisten (opsi: simpan ke folder tests/ di repo).

## 5. KEPUTUSAN DESAIN
- "5e-lite": ability score + modifier, proficiency, d20 vs AC, damage dice, saving throw, action economy.
- Grid logika: 1 tile = 5 ft; jatah gerak = speed / 5. Layar 1280x720 landscape, stretch canvas_items, aspect keep (ditinjau ulang
  setelah A4.1: "expand" agar tidak ada pita hitam di rasio 20:9).
- PROYEKSI: TOP-DOWN (diputuskan 21 Des). Kesan "animasi fantasi" dicapai lewat efek (tween, partikel CPU, shader canvas_item,
  angka damage melayang, goyang layar), bukan animasi frame-per-frame. Hindari panel semi-transparan besar bertumpuk (boros GPU di HP low-end).
- UI: "STRUKTUR SEKARANG, TAMPILAN NANTI". HUD node Control di CanvasLayer terpisah dari logika (sinyal + dictionary).
- ARAH UI/UX AKHIR: mirip referensi (game taktis isometrik di ponsel) tetapi top-down. HUD OVERLAY di atas peta (bukan kolom
  terpisah). Mockup user (21 Des) + penyesuaian yang disepakati ("HUD v2", dituning setelah uji Android):
    * Kiri atas: turn count, turn order, tombol Log. Tengah atas: ticker 1-2 baris kejadian terakhir (memudar otomatis).
    * LOG: ticker + LACI riwayat penuh yang dibuka dari kiri lewat tombol Log (bukan overlay tetap di kiri karena menutupi peta).
    * DOK POPUP di sisi KANAN (di atas klaster tombol), satu popup per waktu: ability, skill, list, deskripsi, ATK preview, detail
      unit. Ada tombol tutup (X) + tap area kosong menutup. Ukuran/posisi/transparansi dituning; item >= 48 dp.
    * ATK PANEL = popup (langkah konfirmasi serang diperkaya: d20 + modifier vs AC, peluang kena, damage perkiraan,
      advantage/disadvantage) di dok popup yang sama.
    * KARTU pemain/musuh di bawah (dengan ikon i); tap kartu -> popup detail stat; opsional long-press token / klik kanan (PC).
      Tap token musuh = kartu musuh + ATK preview (konfirmasi tetap wajib); Cancel menutup popup, kartu tetap tampil.
    * Klaster tombol kanan bawah (Action, Move, Bonus, End Turn, Back): tombol persegi bersudut bulat dalam formasi belah ketupat
      (area sentuh persegi), >= 48 dp, margin dari tepi layar (gestur back Android, notch). Posisi final setelah A4.1.
    * Baris petunjuk singkat di atas kartu bawah (menggantikan teks petunjuk di log). Tombol menu/pause di pojok.
    * Opsi "tukar sisi HUD" untuk kidal (belakangan).
- KAMERA (A4.4, SELESAI): zoom (scroll/pinch 0.7-1.6), pan, tombol CENTER; memakai scale + position Node2D, TANPA Camera2D.
- Menu perintah: MOVE | ACTION | BONUS ACTION | END TURN (+ BACK). Reaction BUKAN tombol; popup konfirmasi saat pemicu.
- Kosakata action_type: action, bonus_action, passive, passive_trigger, rest_feature; "reaction" dan "free" dicadangkan.
- Kelas/ras tanpa mekanik BOLEH dipilih dengan stat generik + "more coming soon" (keputusan user).
- UI VISUAL REFINEMENT (CONFIRMED 23 Des, 02:21 WITA): semi-realistic painterly dark medieval fantasy;
  dark emerald + antique gold; subtle atmosphere/fog; cracks wajib berada di background layer di belakang semua UI.
  Theme/background Godot sudah dipasang dan dites. Style Bible v1.0 menjadi pedoman visual.
  Tidak mengubah struktur layout UI v1. Loading screen dan carousel tetap usulan lama kecuali user mengonfirmasi terpisah.
- ART: semi-realistic painterly AI-generated. Token = POTRET BULAT avatar yang dipilih pemain (satu set gambar memenuhi
  target token berbeda + pilih avatar); kelas = warna cincin + lencana ikon yang digambar game (ikon gratis mis. game-icons.net,
  cek lisensi); ras tercermin di potret. ~18 potret (2 per ras) + 3-5 potret musuh. Peta = gambar BATTLE MAP AI per pertarungan
  dengan grid + data rintangan di atasnya (bukan tileset). UI = StyleBox/paket UI gratis (AI hanya untuk tekstur/latar).
  Kunci gaya (satu alat, satu awalan prompt, resolusi tetap ~512 px token), simpan prompt/seed di ledger. Hindari prompt
  yang menyebut karakter IP/seniman hidup; gambar referensi user hanya moodboard (satu mirip Ciri/The Witcher), JANGAN dipakai di game.
  Cek ToS tiap alat (paket gratis sering non-komersial/publik), hasil murni AI umumnya tanpa hak cipta, pengungkapan AI (mis. Steam) saat rilis.
- BAHASA: Inggris utama; terjemahan Indonesia belakangan lewat tr()+CSV. Tanyakan ke penguji Discord apakah teks Inggris nyaman.
  Risiko naik di Playtest 2 (teks cerita panjang). Susun glosarium istilah D&D Indonesia sebelum terjemahan.
- NARASI: alat dipilih AI saat Fase E (bandingkan Dialogue Manager vs Dialogic 2, cek kompatibilitas Godot 4.8); suara AI-gen belakangan.
- Arsitektur: engine membaca DATA; satu sumber kebenaran per jenis data.

## 6. SPESIFIKASI DATA (bentuk nyata)
CLASS_DATABASE[kelas] = {hit_die, primary_abilities[], saving_throws[], armor[], weapons[], level_1_features[], spellcasting}
ABILITY_DATABASE[kelas] = [ {id, name, action_type, resource, level, summary}, ... ]  (tautan ke fitur lewat NAMA)
RACE_DATABASE[ras] = {traits[], stat_adjustment_note, movement (tile = speed ft / 5), summary}
12 kelas: Barbarian, Bard, Cleric, Druid, Fighter, Monk, Paladin, Ranger, Rogue, Sorcerer, Warlock, Wizard.
9 ras: Human, Elf, Dwarf, Halfling, Dragonborn, Gnome, Half-Elf, Half-Orc, Tiefling.

## 7. TARGET PLAYTEST (user) + EVALUASI REALISME + JADWAL
TARGET USER (21 Des 2026):
 1. Game memuat konten yang cukup tentang ras, class, abilities dengan berbagai modifier generik.
 2. Tampilan visual memadai.
 3. Cerita prolog, interaksi dengan skill check, fase eksplorasi, peta dunia, peta village/town, 1 combat awal (mungkin 2 musuh),
    level up ke 2, combat boss setelah level 2, ending cerita - semua dengan dukungan visual.
 4. Setiap class, ras, dan enemy punya token berbeda.      5. Player dapat memilih avatarnya.
 6. Game mencakup mayoritas mekanisme dasar D&D.            7. UI/UX memadai untuk PC maupun mobile.
EVALUASI AI (kasar, margin +/-50%): target penuh = satu one-shot module utuh + sistem aturan + pipeline art. Realistis sebagai TARGET
AKHIR bila dipentaskan, tidak realistis sebagai playtest pertama. Estimasi total 9-13 bulan pada 20-25 jam/minggu; menambah jam kerja
mempercepat paling banyak ~1,5-1,8x (bukan 4-6x). Pembatas bukan hanya limit AI: waktu uji di perangkat, pembuatan/pemilahan art AI,
debug Android, penulisan konten.
JADWAL REVISI (diikuti dulu; user optimis lebih cepat; dikalibrasi ulang setelah Playtest 0):
 - PLAYTEST 0 (combat sandbox) ~3-4 minggu: pembuatan karakter, 1 peta, 2 musuh (melee + ranged), umpan balik visual, HUD v2, kamera,
   token AI, Credits SRD, build PC + APK. OA/Dash/Disengage TIDAK termasuk.
 - PLAYTEST 1 (mini-adventure) ~minggu 8-10: aturan inti (Fase B), 2 cantrip + 2 spell, adegan cerita linear dengan skill check,
   level 1->2, mini-boss, ending singkat, save/load dasar; TANPA peta dunia/desa/eksplorasi bebas. Termasuk OA + Dash/Disengage.
 - PLAYTEST 2 (target penuh) ~bulan 5-7: eksplorasi, peta dunia/desa, cerita penuh, visual penuh, token unik, avatar, UI PC+mobile.
 - Tanggal = GERBANG, bukan janji: tiap playtest punya "definisi selesai"; bila tanggal tiba dan belum tercapai, potong lingkup lewat
   daftar potong (draft: OA/Dash -> mekanik penuh kelas non-Tier-1 -> peta dunia jadi menu node -> musik -> animasi di luar efek dasar).
LOG JAM KERJA (isi per tugas): tanggal | tugas | estimasi jam | aktual jam | catatan.
KEKURANGAN DI TARGET (disarankan ditambah ke definisi): save/load; rest + pemulihan sumber daya; equipment/inventory/loot; kondisi dasar +
 dying/death saves sederhana; audio; tutorial/onboarding; pengumpulan umpan balik penguji; lisensi art/audio + atribusi; performa Android
 low-end & safe area; desain encounter/boss; daftar potong final.
MEKANISME D&D (disetujui user): 
   MUST (Playtest 1): ability score + modifier, proficiency, skills, d20 test (attack/check/save), advantage/disadvantage, AC, HP + hit die,
     initiative, action/bonus/reaction, OA, level 1->2, short/long rest, kondisi dasar.
   SHOULD: 2 cantrip + 2 spell pada tahap playtest (sisanya + fitur lain = coming soon/fase pengembangan), equipment dasar, death saves sederhana.
     USULAN 4 spell (SRD 5.1; BELUM dikonfirmasi user): Fire Bolt (Wizard; serangan spell jarak jauh), Sacred Flame (Cleric; saving throw Dex),
     Magic Missile (Wizard; kena otomatis, slot), Healing Word (Cleric; penyembuhan + bonus action). Butuh modifier & DC save (Fase B).
   LATER: concentration, grapple, cover, multiclass, feat, spell list penuh.
Mekanik bertingkat: Tier 1 penuh (2-4 kelas, mis. Fighter, Rogue, Wizard, Cleric), Tier 2 sederhana, Tier 3 metadata.

## 8. ROADMAP (DISUSUN ULANG)
Urutan disepakati: C > B > A > D > E > F (huruf = pemetaan lama). Jadwal revisi memindahkan F ke Playtest 1.
A3  Fondasi UI & perintah [SELESAI, tag git dibuat]: A3a, A3b, A3b.1, A3c, A3c.1
A4  Kelayakan mobile & keterbacaan (Playtest 0)
    A4.1 [C] UJI COBA ANDROID  SELESAI
    A4.2 [B] Umpan balik visual: highlight tile biru/merah/putih, angka damage melayang, HP bar melayang, efek kena, SFX placeholder.
         Mulai memakai tr() untuk teks baru. (+ asset ledger dimulai)
    A4.3 HUD v2 (overlay): kartu bawah, dok popup kanan + tombol tutup, ATK preview popup, ticker + laci log, ikon i/detail, klaster tombol;
         kerangka terjemahan (CSV) + glosarium. Perubahan terutama di combat_hud.gd + field baru di build_hud_state().
    A4.4 Zoom/pan/CENTER  SELESAI (tanpa Camera2D).
A5  Kedalaman combat (Playtest 0)
    A5.1 [A] Submenu ACTION/BONUS dari data: Second Wind (Fighter) dulu; Rage/Bardic Inspiration abu-abu "(not active yet)"; kartu info skill.
    A5.2 [D] Multi-musuh + musuh ke-2 (ranged) + TARGETING + urutan giliran sederhana; langkah pertama = "E-lite" (ekstrak loop giliran musuh/pathfinding).
    A5.3 [E] Rapikan main.gd lanjutan bila perlu.
    A5.4 Credits + atribusi SRD + token AI (potret bulat) -> build PLAYTEST 0 (PC + APK).
U   UI VISUAL REFINEMENT (jalur desain paralel; layout v1 tetap)
    U1 Theme + reusable background + cracks layering [CONFIRMED user 23 Des, 02:21 WITA].
    U2 Style Bible v1.0 [DELIVERED; simpan ke res://docs/Mythweaver_Visual_Style_Bible_v1.0.md].
    U3 Master reference artwork [NEXT setelah resume; buat kandidat, review, pilih master_style.png].
    U4 Asset batches: character / enemy / environment / items / UI decoration [BELUM DIMULAI].
    U5 Integrasi visual penuh ke layar UI v1 dan QC PC/Android [BELUM DIMULAI].
Playtest 1 backlog: [F] Dash + Disengage + Opportunity Attack (bagian 9b), Fase B, cantrip/spell, save/load dasar, level 1->2, adegan cerita.
B   Inti aturan 5e   C  Data-driven   D  Character creator + sheet + save/load   E  Eksplorasi & interaksi   F  Inventory/equipment/spell
U   UI-skin & re-layout penuh   G  Format scenario + editor   H  DM multiplayer
Aturan: selesaikan tahap berurutan; pengecualian dicatat.

## 9. CATATAN BUILD ANDROID (A4.1, SELESAI - arsip)
Tanpa fitur baru. Tujuan: mengetahui apakah game bisa dimainkan di ponsel (sentuhan, ukuran, layout, performa) sebelum HUD v2.
FAKTA DOKUMENTASI GODOT 4.8 (dicek 21 Des 2026, halaman "Exporting for Android" v4.8):
 - Sejak 4.8 editor bisa menyiapkan Android SDK + Java otomatis: menu Project > "Setup Android Build..." (juga bisa dari satu lokasi lain).
 - Setup manual (cadangan): OpenJDK 17 (versi lebih tinggi didukung tapi 17 disarankan) dan paket SDK via perintah
   "android sdk install platform-tools build-tools/36.1.0 platforms/android-36 cmdline-tools/latest ndk/29.0.14206865 cmake/3.22.1".
   (Halaman 4.5-4.6 masih menyebut build-tools 35.x / android-35 / NDK 28.x: ikuti halaman 4.8.)
 - Jika aplikasi dengan nama paket sama tapi kunci tanda tangan berbeda sudah terpasang di ponsel, hapus dulu sebelum ekspor ulang.
 - Ekspor Web: butuh WebAssembly + WebGL 2.0 (Compatibility renderer); sejak 4.3 default single-thread (tanpa header khusus); Safari punya
   masalah WebGL 2.0 -> pakai Chromium/Firefox; fitur tertentu butuh HTTPS (localhost dikecualikan); tab non-aktif dijeda; ekspor web di
   ponsel lebih lambat daripada native.
LANGKAH (OPSI UTAMA: APK):
 1. Pastikan git bersih (commit). Ruang disk cukup (SDK + NDK bisa beberapa GB).
 2. Godot > Project > Setup Android Build... (ikuti dialog unduh/instal). Jika gagal -> setup manual (OpenJDK 17 + paket SDK di atas) lalu
    Editor Settings > Export > Android: isi path Java dan Android SDK.
 3. Project > Export > Add... > Android. Isi nama paket unik (huruf kecil/angka), Export With Debug dicentang (APK debug). Orientasi landscape:
    Project Settings > Display > Window > Handheld > Orientation = Landscape. Bila diminta debug keystore, AI memandu.
 4. Ponsel: aktifkan Developer options + USB debugging; sambungkan kabel; deploy lewat tombol di toolbar editor, ATAU ekspor file APK lalu
    salin ke ponsel dan instal (izinkan sumber tidak dikenal). JANGAN commit keystore.
CADANGAN (30-60 menit): Ekspor Web, buka di browser ponsel (hosting mis. itch.io draft/password); tombol "buka di browser" di editor hanya
 untuk PC.
YANG DIAMATI: akurasi tap token (radius 30 px), ukuran tombol (target >= 48 dp), notch/safe area, pita hitam di rasio 20:9, FPS, keterbacaan teks,
 HUD meluap, tombol back/gestur sistem, orientasi landscape, apakah tap ganda terjadi (Emulate Mouse From Touch), kesan umum.
LAPORKAN: screenshot (layar + HUD), model HP + versi Android, hal janggal, jam yang terpakai (isi log jam kerja).
Time-box 2-3 jam: bila macet, berhenti dan catat di mana.

9b. KOREKSI RENCANA OPPORTUNITY ATTACK (backlog Playtest 1)
- AI musuh sekarang tidak pernah menjauh -> OA "musuh keluar jangkauan pemain" tak pernah terpicu. Kasus nyata: pemain menjauh dari musuh ->
  musuh mendapat OA (otomatis). Bangun kasus ini dulu.
- Reaction 5e pulih di AWAL GILIRAN makhluk itu sendiri: simpan reaction_used per petarung.
- Disengage harus ada. Cek per LANGKAH jalur (execute_movement per tile) -> state baru (REACTION_PROMPT/RESOLVE); popup di tengah giliran musuh
  membuat enemy_take_turn() menunggu input. Baca main.gd terbaru dulu.

## 10. KEPUTUSAN (DITERIMA) DAN SISA YANG TERBUKA
DITERIMA 21 Des: proyeksi top-down; art/audio AI-gen semi-realistic (token gratis, berbayar nanti); bahasa Inggris utama + terjemahan Indonesia
 belakangan; alat narasi dipilih AI; daftar D&D (MUST/LATER ok; SHOULD = 2 cantrip + 2 spell); jadwal revisi diikuti; arah UI/UX bagian 5.
TERBUKA:
 1. Aspect layar: keep vs expand (putuskan setelah A4.1).
 2. Alat/penyedia AI art + audio spesifik (dan paket gratisnya) - AI menyesuaikan saat A4.4/A5.4.
 3. Konfirmasi 4 spell usulan (Fire Bolt, Sacred Flame, Magic Missile, Healing Word) - sebelum Playtest 1.
 4. Jawaban penguji Discord soal bahasa Inggris (opsional, murah).
 5. Daftar potong final (draft di bagian 7).
 6. Movement per ras vs per kelas (Fase B); trait Human "Versatile" (istilah 2024) vs aturan 2014.

## 11. TEKNIS PENTING
- find_path(start, target): is_tile_walkable(target) wajib; tile musuh diblok, tile pemain tidak. BFS 8 arah + aturan sudut diagonal.
- Input ditolak saat phase bukan PLAYER dan saat cmd_state == MOVING.
- (catatan sebelum A4.4, verifikasi di main.gd) Tidak ada cabang InputEventScreenTouch: sentuhan -> klik mouse (Emulate Mouse From Touch = ON). Uji di Android: satu tap token = memilih.
- Tes cepat: ubah sementara enemy_data "hp"/"max_hp" jadi 1 (menang cepat) atau "attack" jadi 30 (kalah cepat);
  KEMBALIKAN (hp/max_hp 12, attack 4).
- Sandbox AI: Godot headless 4.4.1, skrip SceneTree, screenshot via xvfb. Ketidakcocokan 4.4 vs 4.8 tidak teramati tapi mungkin.

## 12. PARKING LOT
- Menu: Create Character; Play Adventure (generic; licensed pihak lain = jangka panjang); Creation (scenario editor; DM multiplayer).
- In-game: inventory, spell/skill list, char details, equipment, journal/quest log, ensiklopedia dunia.
- Fase U: potret, ikon kemampuan, animasi serang, efek hit, transisi, tema fantasi.
- World building user (Inkarnate / World Anvil): peta -> layar peta + pin lokasi; NPC/kota/monster/lore -> JSON ->
  ensiklopedia & quest. World Anvil punya export/API (JANGAN kirim token API ke chat). Aset Inkarnate tidak boleh dipakai
  ulang di luar peta utuh; pemakaian komersial perlu paket Studio. Impor setelah format data tetap (Fase C).
- Keseimbangan: kelas jarak jauh (range 4, movement 6) bisa terus menjauhi Goblin sampai ada Dash/OA/musuh jarak jauh.
- Auto/speed toggle, objective button, formation/daftar unit (terinspirasi referensi) - QoL di Fase U/E.
- Wording publik: "5e-inspired"/"compatible"; jangan nama/logo Dungeons & Dragons.
- Opsi HUD tukar sisi untuk pemain kidal; long-press token untuk inspeksi; zoom adaptif ke ukuran layar.
- Disclosure penggunaan AI pada materi playtest/rilis; kebijakan privasi bila dipublikasikan di toko.

## 13. COMMANDS ("cast ...")
cast confirmed    : konfirmasi milestone/checklist
lognote           : catat jam sekarang sebagai jam mulai; lognote berikutnya = jam selesai (bergantian). Bila AI tidak
                    tahu jam, user menuliskannya. Hasil masuk LOG JAM KERJA.
cast learn spell  : tambah perintah baru
cast recall       : ingat/integrasikan memori proyek
cast next step    : lanjut ke tugas berikutnya
cast handoff      : buat TXT handoff terbaru
cast memorize     : perbarui baseline
cast comment      : umpan balik/koreksi
cast criticize    : kritik
cast reorganize   : susun ulang progres
cast kamus        : daftar perintah
cast mindmap      : dua mindmap (Development Roadmap, Overall Project Concept)
cast tolong error : pemecahan masalah (sertakan teks error)
cast logout       : akhiri sesi; catat jam selesai, rangkum status, perbarui handoff, istirahat sampai sesi berikutnya.
cast ceklimit     : AI menjelaskan apa yang bisa/tidak bisa dilihat soal sisa limit; perkiraan panjang chat; saran mulai chat
                    baru + tempel handoff. Angka resmi: Settings > Usage di aplikasi Claude.
cast evaluate     : (dipakai user 23 Des) evaluasi kondisi saat ini lalu sesuaikan rencana/handoff.
cast pause        : berhenti sejenak (tanpa kode) untuk membahas langkah tepat berikutnya dan hal yang perlu ditingkatkan.
cast resume       : melanjutkan fase pembuatan game: AI membaca handoff terbaru, meringkas status singkat, memeriksa
                    keputusan terbuka (bagian 10), lalu mengerjakan next step (lihat STATUS TERBARU).

## 14. TITIK BERHENTI
Handoff v47. NEXT: jalankan Playtest 0; T-023 dan T-028 paralel. Serah terima: docs/PROMPT_PM2.md.
