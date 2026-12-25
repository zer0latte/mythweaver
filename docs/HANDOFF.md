# MYTHWEAVER - PROJECT HANDOFF v63 (MASTER, RINGKAS)
Updated: 25 Des 2026, 19:02 WITA. Tagline: Weave Your Own Legend.
Riwayat dan detail lama: docs/ARSIP_HANDOFF_v52.md (baca hanya bila tiket membutuhkannya).
Hanya PM yang mengubah handoff. Akun lain mengirim LAPORAN.

## MULAI DI CHAT BARU
Tulis "cast resume, saya akun [KODE], tiket [ID]". Balas bahasa Indonesia santai (gw/lu). Baca file sebelum mengklaim
isinya, kerjakan hanya wilayah peranmu. Repo zer0latte/mythweaver (cek visibilitas: masih bisa di-clone tanpa login);
yang belum di-push dianggap belum ada.

## 0A. STATUS TERKINI
Basis: 4faaea0.
SELESAI (user-confirmed 19:02): T-072, T-073, T-087. T-086 sudah di-push.
ALUR: S2 sampai S6 tersambung. Layar Choose Adventure (T-052) belum ada.
NEXT: T-084 (DEV-2), T-071 (DEV-4), T-088 + T-089 (ALT-1).
SELESAI (user-confirmed): sampai T-051, T-054, T-056, T-057, T-058, T-060, T-061, T-062/b, T-064, T-065, T-067,
T-069, T-025c (logika), T-074, T-081; T-059 s.d. batch 4 bagian 1.
T-066: batch 1-4 (per v61); lanjutan s.d. batch 3 (laporan director). Half-Elf belum ada di repo.
T-082: s.d. batch 2 (ilustrasi 1-2 ada); direvisi GPT-5. Ilustrasi 3-4 belum ada.
T-068: boss + Maren sudah ada di repo, laporan belum. T-080: emblem belum ada di repo.
T-072: belum (DEV-1 limit s.d. 25 Des 18:30).
T-083: SELESAI (user-confirmed): rename aset + docs/ASET.md, sudah di-push; folder kosong lokal dibersihkan.
KEPUTUSAN: SRD 5.1 dasar utama, 5.2.1 bila perlu. Goblin Boss 5.2.1 tetap dipakai. Level 2 mengikuti SRD
(HP dan spell dulu, fitur class lain menyusul). Susunan credits disetujui. Paket B memakai prompt yang sudah dibagikan.
GPT fokus produksi asset; Laporan + Ledger asset dikerjakan PM-2 (cadangan: PM).
Emblem diserahkan sebagai PNG: kode mencari emblem_<class>.png (usulan PM, menggantikan SVG).
LIMIT: DEV-1 25 Des 18:30; GPT-0 26 Des 13:47; GPT-7 26 Des 13:51; GPT-4 26 Des 22:08.
CATATAN: ledger belum lengkap (LAPORAN_T-064); 6 potret terpakai masih 1024x1536; token boss 1254x1254;
ui_crack_corner_01 berasal dari Pngtree, lisensi belum tercatat; style lock di ASSET_LEDGER masih gaya lama.
LOG: 43j51m (s.d. 16:38) + 16:38-18:24 (1j46m) = 45 jam 37 menit.
KOREKSI 19:02: 43j51m + 16:38-19:02 (144m - break 50m = 94m) = 45 jam 25 menit (angka berlaku).
DIPUTUSKAN 18:24: urutan T-072 dulu, lalu T-073, T-084; tambah potret 1 Gnome + 1 Half-Elf; setelah T-082 kerjakan
ilustrasi 3-4, emblem menyusul; 6 potret dikecilkan (T-086); repo tetap public sampai Playtest 2 selesai.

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

## 0E. ANTREAN TIKET
| Paket | Tiket | Akun |
|---|---|---|
| E | T-087 fondasi alur + level 2 (dipisah dari T-072; lihat docs/TIKET_PAKET_E.md) | DEV-3 |
| E | T-088 potret wizard_gnome_female_01 + ranger_half_elf_male_01 | ALT-1 |
| selesai | T-086 potret 512x768 | PM |
| berikutnya | T-084 pasang 7 potret baru + latar baru di character_select / main_menu | DEV-2 |
| berikutnya | T-071 review + tes alur adventure | DEV-4 |
| berikutnya | T-089 gambar retakan pengganti Pngtree | ALT-1 |
| usulan | T-085 QC T-066/T-082/T-068 + lengkapi ledger | PM-2 |
| B kode | T-081 HUD submenu ACTION dari state["actions"] | DEV-2 |
| B kode | T-072 data encounter E1-E3, level 2, long rest | DEV-1 |
| B kode | T-074 logika skill check + data adventure (ID naskah T-065) | DEV-3 |
| B penutup | T-071 tes OA/Dash/Disengage/spell + review | DEV-4 |
| B art | T-082 4 ilustrasi prolog; T-068 boss + Maren; T-080 emblem | GPT-7, GPT-4, DES-1 |
| besok | T-066b laporan + ledger potret | GPT-0 |
| C | T-052 main menu + Choose Adventure, T-073 layar narasi + skill check | DEV-2 |
| D | T-075 spell di combat, T-076 HUD v2, T-077 save/load, T-078 SFX + suara, T-070 build Windows + APK (itch.io) | |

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
Handoff v63. NEXT: T-084, T-071, T-088, T-089. Paket B lanjut setelahnya. Serah terima: docs/PROMPT_PM2.md.
