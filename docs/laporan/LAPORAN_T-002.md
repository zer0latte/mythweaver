# LAPORAN T-002: Audit main.gd + HUD

**ID:** T-002 | **Akun:** DEV-4 (QA) | **Commit diaudit:** 0f4b81c
**File diubah:** tidak ada | **Commit:** tidak ada | **Hasil tes user:** belum

**Metode:** baca kode (main.gd, combat_hud.gd, game_manager.gd, sfx.gd, dan layar menu), ditambah cek headless Godot 4.8 untuk B1, B2, B4, dan ukuran HUD. Belum diuji di HP.

## Bug / perilaku bermasalah

| ID | Prioritas | Temuan | Bukti / cara tes | Pemilik, saran |
|---|---|---|---|---|
| B1 | Tinggi, sebelum T-005 | Serangan jarak jauh tembus batu: tidak ada cek line of sight (`can_attack_enemy`, `request_attack`, `attack_enemy` hanya cek jarak) | Headless: Ranger di satu sisi batu (5,2), Goblin di sisi lain, serangan diizinkan | DEV-1: putuskan aturannya, masukkan ke T-005 |
| B2 | Sedang | Fighter Elf punya jangkauan 2 untuk senjata melee, karena `range_bonus` berlaku ke semua kelas | Headless: attack_range = 2 | DEV-3: bonus hanya untuk kelas jarak jauh, atau hapus |
| B3 | Sedang | Tap di pojok tile musuh (>30 px dari pusat token) tidak memicu serangan dan tidak memberi pesan (`handle_tap`) | Baca kode. Di HP, tap pojok tile Goblin saat bersebelahan | DEV-1: cek musuh berdasarkan tile, bukan radius |
| B4 | Sedang (Android) | Tombol/gestur Back tidak ditangani; `quit_on_go_back` masih true, jadi game bisa langsung tertutup di tengah combat | Headless: nilai true. Perlu tes di HP | DEV-1: Back = `go_back()`; DEV-2 untuk layar menu |
| B5 | Rendah | Tap tile yang tak terjangkau (batu, air) diam saja, dan preview jalur lama tetap ada (`update_destination`) | Baca kode | DEV-1: beri pesan atau bersihkan preview |

## Perlu keputusan desain (bukan bug pasti)
- Damage tetap (`attack - defense`), tanpa damage dice, natural 1, atau natural 20. Stat `attack` dipakai untuk bonus hit sekaligus damage. Handoff bagian 5 menargetkan "5e-lite" dengan damage dice.

## Utang teknis
1. **Musuh tunggal tertanam di mana-mana** (`enemy_data`, `enemy_grid_position`, `is_tile_walkable`, `handle_tap`, `draw_*`, `build_hud_state`). Ini penghalang terbesar T-005: jadikan array unit lebih dulu, sebagai tiket refactor terpisah tanpa ubah perilaku.
2. **Serangan musuh hardcoded melee** (`sfx.play_attack("")`, tanpa line of sight). Musuh ranged di T-005 butuh data gaya serang.
3. **main.gd 2062 baris** memegang input, kamera, aturan, AI, gambar, dan layar hasil. Kandidat pisah: kamera, grid/pathfinding, AI musuh.
4. **Dua BFS duplikat** (`find_path`, `get_reachable_tiles`): perubahan aturan gerak harus dibuat dua kali.
5. **`build_hud_state()` tiap frame** dan `duplicate(true)` saat berubah. Cukup diperbarui saat state berubah.
6. **Kontrak HUD hanya satu aksi:** submenu berisi `attack_button` tetap dan label "No bonus actions". T-004 (Second Wind) butuh daftar aksi dari data. Sepakati nama field dulu (aturan 0C.4).
7. **Teks UI banyak belum pakai `tr()`** di main.gd dan combat_hud.gd. Sesuai aturan, ubah saat file disentuh.
8. **Belum ada folder tests/**, jadi tes otomatis tidak tersimpan.

## Catatan untuk PM
- Repo bisa di-clone tanpa login pada 23 Des, padahal handoff menyebut private. Perlu dicek user.
- APK dan idsig sudah tidak di-track (T-001b), tetapi masih ada di riwayat Git.
- HUD pada 1280x720 dengan kartu pemain, kartu musuh, dan submenu ACTION terbuka: tidak tumpang tindih. Catatan "sisa ~5 px" di handoff bagian 4 tampaknya usang. Rasio layar lain belum dicek.

## Saran urutan
B4 dan B3 (kecil) -> refactor multi-unit -> T-005 (termasuk B1) -> T-004.
