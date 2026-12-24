# LAPORAN T-004a: Second Wind (logika + data aksi)

**ID:** T-004a | **Akun:** DEV-1 | **Tanggal:** 24 Des 2026 | **Commit basis:** 2961903
**File diubah:** `scripts/main/main.gd` | **Commit:** belum | **Hasil tes user:** belum

## Perubahan
- `build_hud_state()["bonus_actions"]` sesuai kontrak: `id`, `name`, `enabled`, `reason`.
- Fighter dan Warrior (dari `ability_database`) mendapat `second_wind`; kelas lain daftar kosong.
- Command `ability:second_wind`: pulih 1d10 + level (maks `max_hp`), 1x per combat, tidak memakai Action atau gerak, submenu tertutup.
- Alasan nonaktif: "Already used this combat" atau "HP is full".

## Untuk DEV-2 (T-004b)
- Buat tombol dari `bonus_actions`; `disabled = not enabled`; tampilkan `reason` bila tidak kosong.
- Saat ditekan, kirim `command_pressed` dengan `"ability:" + id`.
- Bila daftar kosong, tetap tampilkan "No bonus actions available."
- Di HP tidak ada hover, jadi `reason` perlu terlihat sebagai teks.

## Tes AI (Godot 4.8 headless, Linux)
- `tests/` tidak diubah: 29 tes, 117 pemeriksaan, Gagal: 0.
- Tes sementara Second Wind (15 pemeriksaan): lolos. Tidak disimpan di repo.
- Belum diuji: tampilan angka hijau, dan apa pun di HP.

## Checklist tes user
Tombolnya belum ada sampai T-004b, jadi sekarang cukup cek tidak ada yang rusak:
- [ ] Tes otomatis: `Gagal: 0`
- [ ] F5 dengan Fighter: serang, END TURN, menang, tanpa error merah
- [ ] Submenu BONUS ACTION masih menampilkan "No bonus actions available." (normal)

Setelah T-004b:
- [ ] HP penuh: Second Wind abu-abu ("HP is full")
- [ ] Setelah terluka: dipakai, HP naik 2 sampai 11, angka hijau muncul
- [ ] Sesudahnya masih bisa menyerang dan bergerak
- [ ] Tidak bisa dipakai dua kali; RESTART membuatnya tersedia lagi
- [ ] Wizard: tidak ada Second Wind

## Keputusan baru
Tidak ada dari user. **Pilihan DEV-1, perlu persetujuan:** Second Wind nonaktif saat HP penuh (kontrak tidak menyebutkannya), supaya jatah tidak terbuang.

## Sisa / risiko
- DEV-4 (T-020): tambah tes Second Wind dan review.
- DEV-5: belum ada suara penyembuhan di `sfx.gd`.
- Rage / Bardic Inspiration abu-abu (roadmap A5.1) tidak termasuk tiket ini.
