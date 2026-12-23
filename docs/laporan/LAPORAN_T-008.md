# LAPORAN T-008: musuh tunggal jadi daftar unit

**ID:** T-008 | **Akun:** DEV-1 | **Tanggal:** 23 Des 2026 | **Commit basis:** e4d72d1
**File diubah:** `scripts/main/main.gd` | **Commit:** belum | **Hasil tes user:** belum

## Tahap
Tiap file tahap adalah `main.gd` lengkap dan sudah memuat tahap sebelumnya.

| Tahap | File | Isi |
|---|---|---|
| 1 | `T008_tahap1_main.gd` | Data musuh pindah ke daftar `enemies`; `enemy_data` dan `enemy_grid_position` jadi jembatan ke musuh pertama. |
| 2 | `T008_tahap2_main.gd` | Rintangan, tap, highlight, token, ring, dan HP bar membaca daftar. |
| 3 | `T008_tahap3_main.gd` | Serangan, giliran musuh, HUD, CENTER, dan syarat menang membaca daftar. |

## Tes AI (Godot 4.8 headless, Linux)
- Sebelum diubah, dan sesudah tiap tahap: T-012 84/84 lolos, `tests/` tidak diubah.
- Enam pertarungan dengan seed tetap: isi HUD dan log combat tiap tahap identik dengan kode asli (semuanya berakhir VICTORY; DEFEAT dicakup T-012).
- Tes sementara dengan 2 musuh pada tahap 3: blokir tile, pilih target, musuh mati, giliran, dan menang setelah semua mati, lolos.
- Belum diuji: tampilan, suara, sentuhan di HP.

## Checklist tes user (ulangi untuk tahap 1, 2, 3)
Cara pasang: timpa isi `scripts/main/main.gd` dengan isi file tahap (nama file di project tetap `main.gd`).

- [ ] Tes otomatis (`tests/README.md`): `Gagal: 0`
- [ ] F5: combat jalan tanpa error merah
- [ ] Token Goblin, HP bar, dan highlight biru/merah tampil seperti biasa
- [ ] Tap Goblin: kartu dan ring muncul; tap lagi saat token tidak terpilih: tertutup
- [ ] Serang kena dan meleset
- [ ] END TURN: Goblin mendekat dan menyerang; CENTER saat gilirannya mengarah ke Goblin
- [ ] VICTORY dan DEFEAT, lalu RESTART dan MAIN MENU
- [ ] Sekali di HP (cukup tahap 3): tap, pinch, dan Back normal

## Keputusan baru
Tidak ada keputusan desain dari user. Pilihan teknis DEV-1 untuk kondisi 2+ musuh (tidak terlihat dengan 1 musuh):
- Musuh mati hilang dari peta selama masih ada musuh hidup.
- Menang hanya bila semua musuh mati.
- Tombol ATTACK pindah ke musuh lain yang bisa diserang bila target terpilih tidak bisa.
- Pesan giliran musuh digabung dengan " | ".

## Sisa / risiko
- DEV-4: sesuaikan bagian ADAPTER di `tests/run_tests.gd` ke `m.enemies[0]` (`grid_position`, `hp`, dan stat lain). Setelah itu DEV-1 menghapus jembatan `enemy_data` / `enemy_grid_position`.
- DEV-4: review disarankan (perubahan besar, aturan 0C.7).
- T-005: kartu masih menampilkan musuh yang baru mati, teks dan ring belum dirancang untuk memilih di antara banyak target, token masih gambar Goblin untuk semua musuh, suara serangan musuh masih melee.
