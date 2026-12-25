# MYTHWEAVER - PROJECT HANDOFF v67 (MASTER, RINGKAS)
Updated: 25 Des 2026, 20:58 WITA (oleh ALT-PM). Tagline: Weave Your Own Legend.
Riwayat dan detail lama: docs/ARSIP_HANDOFF_v52.md (baca hanya bila tiket membutuhkannya).
Hanya PM yang mengubah handoff. Akun lain mengirim LAPORAN.

## MULAI DI CHAT BARU
Tulis "cast resume, saya akun [KODE], tiket [ID]". Balas bahasa Indonesia santai (gw/lu). Baca file sebelum mengklaim
isinya, kerjakan hanya wilayah peranmu. Repo zer0latte/mythweaver (cek visibilitas: masih bisa di-clone tanpa login);
yang belum di-push dianggap belum ada.

## 0A. STATUS TERKINI
PM: ALT-PM mengambil alih 25 Des (PM-1 dan PM-2 kena limit).
Basis terakhir yang tercatat: 31f0e4d (belum dicek ulang; cocokkan dengan git log).
SELESAI (user-confirmed): sampai T-051, T-054, T-056, T-057, T-058, T-060, T-061, T-062/b, T-064, T-065, T-067,
T-069, T-025c (logika), T-071, T-072, T-073, T-074, T-075, T-081, T-083, T-084, T-086, T-087, T-088, T-089,
T-090, T-091; T-059 s.d. batch 4 bag. 1.
PENDING: T-092 (NPC pembantu). DEV-1 limit s.d. 23:30, DEV-2 (alih tugas) limit s.d. 23:40. Sisa kerja di main.gd belum diketahui.
BELUM: T-052 (Choose Adventure).
ALUR: S2 sampai S6 tersambung. KEPUTUSAN BARU: tambah scene menyalakan lentera sebelum ending.
ART (ALT-1, 5 file, QC ALT-PM): 03_courtyard, 06_ending, token_human_keep_soldier_01 lolos; 05_lantern_lit lolos bersyarat (pastikan pria tua = Maren);
04_campfire REVISI (ada pria tua + penjaga; narasi "You rest"). Tambahan: token_goblin_archer_01. Status push belum diketahui.
illustration_ashford_03_courtyard, _04_campfire, _05_lantern_lit, _06_ending, token_human_keep_soldier_01.
T-066 batch 1-4 (v61), lanjutan s.d. batch 3. T-082 s.d. batch 2, direvisi GPT-5; ilustrasi tambahan dari ALT-1.
T-068: boss + Maren ada di repo, laporan belum. T-080: emblem 12 class dikerjakan DES-1 (bukan ALT-1), SVG + PNG, batch contoh 3 dulu.
KEPUTUSAN: SRD 5.1 dasar utama, 5.2.1 bila perlu. Goblin Boss 5.2.1. Level 2: HP + spell dulu. Credits disetujui.
Enc boss +1 goblin_archer (T-095). Tambahan goblin enc 2 ditunda sampai NPC dites di game. Simulasi kasar ALT-PM (Fighter, tanpa posisi/spell, dengan NPC):
enc 2 80% -> 51% bila +1 goblin; boss 92% -> 77% bila +1 archer. Class spell belum disimulasikan. Token pemain mengikuti karakter terpilih (T-096).
GPT fokus produksi asset; Laporan + Ledger asset dikerjakan PM-2 (cadangan: PM). ALT-1 untuk tiket ringan.
Repo tetap public sampai Playtest 2 selesai.
LIMIT: DEV-1 25 Des 23:30; DEV-2 25 Des 23:40; GPT-0 26 Des 13:47; GPT-7 26 Des 13:51; GPT-4 26 Des 22:08.
CATATAN: ledger belum lengkap; token boss 1254x1254; style lock di ASSET_LEDGER masih gaya lama.
LOG: 45j51m (s.d. 19:28) + 19:28-20:58 (1j30m, disetujui user) = 47 jam 21 menit. Sesi berjalan sejak 20:58.
PUSH: laporan T-075, T-090, T-091 menyebut patch belum di-push; T-071 belum di-commit. Cek git log sebelum T-092/T-093.

## 0B. DEPARTEMEN, PERAN, DAN WILAYAH FILE (8 Claude + 8 ChatGPT)
| Kode | AI | Peran | Wilayah | Aktif | Cadangan |
|---|---|---|---|---|---|
| PM | Claude | Manajer: handoff, tiket, prioritas, log jam | docs/HANDOFF.md | inti | PM-2 |
| PM-2 | Claude | Penerus + cadangan PM; sampingan: QC asset, Laporan + Ledger | docs/ASSET_LEDGER.md, docs/ASET.md, laporan asset; HANDOFF hanya saat PM limit | aktif | PM |
| DEV-1 | Claude | Lead gameplay | main.gd, main.tscn, project.godot | inti | DEV-2 |
| DEV-2 | Claude | UI | combat_hud.gd, character_select, main_menu, prologue | per tiket | DEV-3 |
| DEV-3 | Claude | Data & aturan | scripts/data/, game_manager.gd, data/ | per tiket | DEV-5 |
| DEV-4 | Claude | QA & review | tests/ | inti | DEV-5 |
| DEV-5 | Claude | Audio teknis & build | sfx.gd, export_presets.cfg | per tiket | DEV-3 |
| DES-1 | Claude | Game design & UI/UX | docs spesifikasi & Style Bible, addons/mythweaver_ui/ | inti | PM |
| GPT-0 | ChatGPT | Art potret race + gender | assets/art/characters/ | aktif | GPT-1 |
| GPT-7 | ChatGPT | Art environment, battle map, ilustrasi | assets/art/environments/ | aktif | GPT-4 |
| GPT-1 | ChatGPT | Art karakter | assets/art/ | aktif bila tidak limit | GPT-2 |
| GPT-2 | ChatGPT | Art karakter (pendamping) | assets/art/ | aktif bila tidak limit | GPT-4 |
| GPT-3 | ChatGPT | Audio utama | docs/audio/, assets/audio/ | aktif | GPT-5 |
| GPT-4 | ChatGPT | Item, UI art, lingkungan | assets/art/items/, ui/, environments/ | per tiket (hampir limit) | GPT-1 |
| GPT-5 | ChatGPT | Cadangan audio | docs/audio/ | cadangan | - |
| ALT-1 | ChatGPT (akun alternatif) | Tiket art ringan; serahkan file saja | hanya file di tiket | per tiket | - |
| GPT-6 | ChatGPT | Art karakter gaya baru, cadangan art | assets/art/ | aktif | GPT-1 |

Kepemilikan file mengikuti PERAN. Bila satu akun kena limit: akun itu (atau user) isi laporan, push, lalu cadangan
mengambil alih tiket yang sama. Jangan ada dua akun memegang file yang sama.
ChatGPT cukup menyerahkan file asset; ledger disusun PM-2. Nama dan folder mengikuti docs/ASET.md. ChatGPT tidak dipakai di development (tidak ada cadangan dev GPT).

## 0C. ATURAN KOORDINASI (inti aktif: PM, DEV-1, DEV-4, DES-1)
1. Sumber kebenaran: repo + handoff master terbaru. Yang belum di-push dianggap belum ada bagi akun lain.
2. Satu file satu pemilik. Butuh perubahan di file orang lain = buat tiket ke pemiliknya.
3. Maksimal 3 tiket kode aktif, di file berbeda (penguji hanya user). Kerja per paket 3-5 tiket.
   Alih tugas akun yang limit diputuskan director; akun pengganti cek repo dulu dan mencatatnya di LAPORAN.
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

## 0E. ANTREAN TIKET (paket G)
| Urutan | Tiket | Akun | File | Bergantung | Mulai |
|---|---|---|---|---|---|
| 0 | push patch T-075/T-090/T-091/T-071 | user | - | - | sekarang |
| 1 | T-093 scene menyalakan lentera (antara E3 dan S6) | DEV-3 | adventure_database.gd | push T-091 | sesudah push |
| 1 | T-092 NPC pembantu di combat | DEV-1 | main.gd | T-091 | 23:30 |
| 1 | T-094 pasang ilustrasi 03-06 | DEV-2 | prologue.gd | T-093 | 23:40 |
| 2 | T-095 tambah goblin archer di boss | DEV-3 | adventure_database.gd | T-092 | setelah T-092 |
| 2 | T-096 token pemain sesuai karakter | DEV-1 | main.gd | T-092 | setelah T-092 |
| 2 | T-052 main menu + Choose Adventure | DEV-2 | main_menu | T-094 | setelah T-094 |
| art | T-080 emblem class | DES-1 | assets/art/ui/emblems/ | - | sekarang |
| art | revisi 04_campfire + token goblin archer | ALT-1 | 2 PNG | - | sekarang |
| docs | T-085 QC + ledger + laporan | PM-2 | ASSET_LEDGER, laporan | file dari user | sekarang |
| nanti | T-076 HUD v2, T-077 save/load, T-078 SFX + suara, T-070 build Windows + APK (itch.io) | | | | |

## 0F. SPESIFIKASI AWAL COMBAT LANJUTAN (paket 5)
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
- Developer: pemula coding, laptop low-spec (Windows), jam fleksibel, biaya minimal. Bahasa kerja: Indonesia.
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
- LOG JAM KERJA: "lognote" dicatat PM; kurangi break yang disebut user.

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
Handoff v67. NEXT: paket G (bagian 0E). Paket B lanjut setelahnya. Serah terima: docs/PROMPT_PM2.md.
