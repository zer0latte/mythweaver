# LAPORAN T-005: Skeleton Archer, line of sight, R1, R2

**ID:** T-005 | **Akun:** DEV-1 | **Tanggal:** 23 Des 2026 | **Commit basis:** 0528716
**File diubah:** `scripts/main/main.gd` | **Commit:** belum | **Hasil tes user:** belum

## Sebelumnya: T-014b
Jembatan `enemy_data` / `enemy_grid_position` dihapus; T-012/T-014 95/95 lolos; sudah di-commit (0528716).

## Perubahan
- Skeleton Archer diambil dari `enemy_database.gd` dengan `duplicate(true)`, posisi awal (15,4).
- Line of sight: batu menghalangi pemain dan musuh; air dan unit tidak. Menyentuh satu sudut batu tembus; lewat celah diagonal di antara dua batu terhalang.
- Archer pindah ke tile tembak terdekat (bila sama dekat, yang lebih jauh dari pemain), lalu menembak dengan suara panah. Bila sudah bisa menembak, diam (tidak mundur).
- B1: highlight merah dan serangan pemain memeriksa line of sight; pesan "No line of sight!".
- R1: musuh terpilih yang mati menutup kartu dan ring; pilihan pindah ke musuh hidup.
- R2: "Attack action already used!" diperiksa dulu; pilihan dipindah ke musuh hidup sebelum memberi pesan.
- Token placeholder Archer (tengkorak). Gaya ranged ditentukan dari `attack_range > 1`.

## Tes AI (Godot 4.8 headless, Linux)
- Tes `tests/` apa adanya: **23 tes, 95 pemeriksaan, 7 gagal** (tes 02, 17, 20, 22, 23).
- Penyebab: combat sekarang mulai dengan 2 musuh. Pada salinan tes yang membuang Archer di `setup` (`m.enemies.resize(1)`): 95/95 lolos.
- Tes sementara T-005 (LoS, gerak dan tembakan Archer, R1, R2, menang): lolos. Tidak disimpan di repo.
- Screenshot desktop (xvfb): kedua token dan kartu Archer tampil.
- Belum diuji: suara, sentuhan, performa di HP.

## Checklist tes user
**PC (F5)**
- [ ] Awal combat: Goblin dan Skeleton Archer (kanan) terlihat, tanpa error merah
- [ ] END TURN beberapa kali: Goblin jalan dulu, lalu Archer mendekat
- [ ] Archer menembak dari jauh dengan suara panah
- [ ] Berlindung di balik tiang 3 batu (kiri atas): Archer pindah dulu, tidak menembak tembus batu
- [ ] Pakai Ranger: musuh di balik batu tidak disorot merah, tap = "No line of sight!"
- [ ] Ranger bisa menembak menyeberangi air
- [ ] Bunuh satu musuh saat kartunya terbuka: kartu dan ring hilang, belum VICTORY
- [ ] Sesudah menyerang, tekan ATTACK lagi: "Attack action already used!"
- [ ] Bunuh keduanya: VICTORY; RESTART memunculkan 2 musuh lagi

**HP (APK baru)**
- [ ] Tap Archer dan Goblin akurat; Back normal
- [ ] Tidak ada jeda mengganggu saat giliran Archer
- [ ] Pesan gabungan dua musuh di ticker terbaca utuh

## Keputusan baru (dari user)
Aturan sudut longgar; posisi awal Archer (15,4).

## Sisa / risiko
- DEV-4 (T-016): perbarui tes 02, 17, 20, 22, 23 untuk 2 musuh; tambah tes B1; review.
- Celah diagonal antara dua batu tidak muncul di peta sekarang, jadi tidak bisa diuji manual.
- Pencarian tile tembak sekitar 60 ms di mesin tes; di HP low-end bisa terasa. Bisa dioptimalkan bila perlu.
- Panah hanya 1 damage melawan Fighter (ATK 4 - DEF 3). Keseimbangan: keputusan desain.
- Belum ada animasi anak panah.
- DEV-2: judul "ENEMY: Skeleton Archer" di kartu turun jadi dua baris.
