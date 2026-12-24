# MYTHWEAVER - PROJECT HANDOFF v59 (MASTER, RINGKAS)
Updated: 25 Des 2026, 05:22 WITA (LOGOUT). Tagline: Weave Your Own Legend.
Riwayat dan detail lama: docs/ARSIP_HANDOFF_v52.md (baca hanya bila tiket membutuhkannya).
Hanya PM yang mengubah handoff. Akun lain mengirim LAPORAN.

## MULAI DI CHAT BARU
Tulis "cast resume, saya akun [KODE], tiket [ID]". Balas bahasa Indonesia santai (gw/lu). Baca file sebelum mengklaim
isinya, kerjakan hanya wilayah peranmu. Repo zer0latte/mythweaver (cek visibilitas: masih bisa di-clone tanpa login);
yang belum di-push dianggap belum ada.

## 0A. STATUS TERKINI
HEAD diperiksa: 648108b.
SELESAI (user-confirmed): sampai T-051, T-054, T-056, T-057, T-062, T-062b; T-059 s.d. batch 4 bagian 1.
BELUM: T-052, T-053, T-055, T-058, T-025c, T-060, T-061, T-063; sisa art.
PLAYTEST 0: berjalan (Android).
KEPUTUSAN DIRECTOR:
- SRD guideline utama. Masalah teknis diselesaikan tim. Alih tugas akun limit diputuskan director. Jam kerja fleksibel.
- Encounter E1/E2/E3, level 2 milestone sesudah E2, long rest antar encounter.
- Potret per race + gender; class memakai emblem. Repo PUBLIC sementara sampai Playtest 2.
- Narasi bahasa Inggris; rilis teks + musik dulu, suara menyusul.
- MUSIK: menu "Medieval Ambient", char select "Fantasy Medieval Melody", narasi "Medieval Quiet Shore".
  Combat HARUS punya musik (menggantikan "combat tanpa musik" di T-051).
- ART STYLE: docs/Mythweaver_Visual_Style_Bible_v2.1.md. Tinta tegas, cel shading, warna jenuh, kontras tinggi.
Latar gelap polos HANYA karakter/token; environment memenuhi seluruh bingkai, tanpa sisi kosong.
ART DIGANTI BERTAHAP: ranger, wizard, bard, token goblin + skeleton, master reference. Nama file tetap sama.
TERBUKA: MP3 asli ada di repo public (lisensi Pixabay melarang distribusi mandiri) - menunggu keputusan;
ledger T-054 dan potret bard perlu dilengkapi.
MUSIK COMBAT: biasa "Tense Medieval Score for Video Games" (NickPanek); boss "Fantasy Medieval Epic Music" (DeusLower).
CREDITS (user): cantumkan tim pengembang; Director: "Shir0latte".
BATAS GPT: maks 2 gambar per permintaan, maks 3 lampiran awal.
LOG: 39:58 + 04:42-05:22 (40m) = 40 jam 38 menit. LOGOUT 05:22.

ART ADA: potret gaya baru Human male (fighter v02_uji, wizard), Human female (ranger, bard), Elf female (wizard, cleric),
Elf male (rogue); token goblin + skeleton (sudah ditimpa); master_style; 2 latar menu; 1 latar char select.
ART BELUM: potret 14 kombinasi race+gender (mulai Dwarf); 12 emblem class; token Goblin Boss; battle map;
4 ilustrasi prolog; ikon item; pengganti cracks. Laporan + ledger T-059/T-062 belum ada. GPT-6 limit s.d. 26 Des 03:28.
BELUM TERPASANG DI GAME: potret baru dan latar baru.

## 0B. DEPARTEMEN, PERAN, DAN WILAYAH FILE (8 Claude + 6 ChatGPT)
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
| GPT-1 | ChatGPT | Art karakter, pemegang ledger | assets/art/, ASSET_LEDGER.md | aktif bila tidak limit | GPT-2 |
| GPT-2 | ChatGPT | Art karakter (pendamping) | assets/art/ | aktif bila tidak limit | GPT-4 |
| GPT-3 | ChatGPT | Audio utama | docs/audio/, assets/audio/ | aktif | GPT-5 |
| GPT-4 | ChatGPT | Item, UI art, lingkungan | assets/art/items/, ui/, environments/ | per tiket (hampir limit) | GPT-1 |
| GPT-5 | ChatGPT | Cadangan audio | docs/audio/ | cadangan | - |
| GPT-6 | ChatGPT | Art karakter gaya baru, cadangan art | assets/art/ | aktif | GPT-1 |

Kepemilikan file mengikuti PERAN. Bila satu akun kena limit: akun itu (atau user) isi laporan, push, lalu cadangan
mengambil alih tiket yang sama. Jangan ada dua akun memegang file yang sama.
GPT-3/4/5 mengirim entri ledger ke GPT-1. ChatGPT tidak dipakai di development (tidak ada cadangan dev GPT).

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

## 0E. ANTREAN TIKET (sesi berikutnya)
| Urutan | Tiket | Akun | Selesai bila |
|---|---|---|---|
| 1 | T-063 ledger + laporan art T-059/T-062, gabung entri T-057 | GPT-1 | ledger lengkap |
| 1 paralel | T-058 musik combat + boss | DEV-5 | loop dan transisi lolos |
| 2 | T-061 pasang potret baru + T-060 credits | DEV-2 | tampil di HP |
| 3 | T-052 main menu, latar baru, volume | DEV-2 | sesuai T-048 |
| 4 | T-055 review + APK baru untuk tester | DEV-4, DEV-5 | Gagal: 0, APK jalan |
| 5 | T-053 naskah prolog | DES-1 | director setuju |
| 6 | T-025c OA, Disengage, Dash | DEV-1 | tes lolos |
| art | Dwarf male + female, emblem, token boss | GPT | director pilih |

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
Handoff v59. LOGOUT 25 Des 05:22 WITA. NEXT: cast resume, lalu T-063 + T-058.
