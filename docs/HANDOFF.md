# MYTHWEAVER - PROJECT HANDOFF v54 (MASTER, RINGKAS)
Updated: 24 Des 2026, 20:46 WITA. Tagline: Weave Your Own Legend.
Riwayat dan detail lama: docs/ARSIP_HANDOFF_v52.md (baca hanya bila tiket membutuhkannya).
Hanya PM yang mengubah handoff. Akun lain mengirim LAPORAN.

## MULAI DI CHAT BARU
Tulis "cast resume, saya akun [KODE], tiket [ID]". Balas bahasa Indonesia santai (gw/lu). Baca file sebelum mengklaim
isinya, kerjakan hanya wilayah peranmu. Repo zer0latte/mythweaver (cek visibilitas: masih bisa di-clone tanpa login);
yang belum di-push dianggap belum ada.

## 0A. STATUS TERKINI
HEAD diperiksa: 85f7c17.
SELESAI (user-confirmed): sampai T-041, T-025b, T-033, T-044; T-037 s.d. T-040.
PAUSE: tiket paket 3 belum ada yang dikerjakan. T-042 dialihkan ke GPT-2; GPT-5 memakai chat baru.
PLAYTEST 0: berjalan (Android). Masukan: tambahkan musik in-game.
KEPUTUSAN DIRECTOR:
- SRD guideline utama; hanya hal di luar SRD yang ditanyakan.
- Encounter: E1 1 musuh, E2 2 musuh, E3 (level 2) boss. Naik level 2 secara milestone sesudah E2.
- Long rest antar encounter. Handoff diringkas.
- Layout, narasi (termasuk suara), dan musik untuk main menu, char select, narasi: petualangan fantasi medieval,
  lembut dan calming.
- Alih tugas akun yang limit diputuskan langsung oleh director (lebih cepat, hemat token).
- Masalah teknis diselesaikan tim; director hanya untuk hal di luar SRD.
- Jam kerja director fleksibel (mengikuti libur kerja dan istirahat).
MUSIK (saran PM): pakai trek jadi, bukan produksi sendiri: OpenGameArt filter CC0, lalu Pixabay Music (hindari yang
terdaftar Content ID), lalu incompetech.com (CC BY 4.0, wajib kredit). Cek halaman lisensi tiap trek; catat di ledger.
MENUNGGU KEPUTUSAN: bahasa dan sumber suara narasi.
BUG TERBUKA (T-044): initiative tidak memakai DEX pilihan pemain; expertise lama menggagalkan BEGIN ADVENTURE.
TERBUKA LAIN: chip turn order; T-025c/d/e; save ke disk; kunci attack/defense lama; master_style.png ikut APK;
PNG cracks; efek Breath Weapon; daftar potret sebaiknya di scripts/data/.
LOG: 34:30 + 18:37-20:46 (2j9m) = 36 jam 39 menit.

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

## 0E. ANTREAN TIKET (per paket)
| Paket | Tiket | Akun | Selesai bila |
|---|---|---|---|
| 3 | T-042 potret race + gender, gabung ledger | GPT-2 | user pilih |
| 3 | T-046a dex_mod di player_data | DEV-3 | run_known_bugs bagian itu lolos |
| 3 | T-046b bug expertise + T-047 chip turn order | DEV-2 | lolos di HP |
| 3 | T-048 spesifikasi layout menu, char select, layar narasi | DES-1 | disetujui |
| 3 | T-049 brief musik + sumber berlisensi | GPT-5 | user pilih trek |
| 3 penutup | T-050 review + tes | DEV-4 | Gagal: 0 |
| 4 | pasang musik (DEV-5), layout baru (DEV-2), naskah dan suara narasi | | sesuai T-048, T-049 |
| 5 | encounter E1-E3, leveling milestone, long rest, T-025c/d/e | DEV-1, DEV-3 | |
| 6 | prolog & interaction, lalu map & exploration | | |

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
Handoff v54. NEXT: paket 3. Serah terima: docs/PROMPT_PM2.md.
