# Tes regresi combat (T-012)

"Regresi" = sesuatu yang dulu jalan lalu rusak setelah kode diubah. Tes ini mengecek perilaku combat secara otomatis, tanpa membuka jendela game (headless). Godot yang dipakai: 4.8.

## Persiapan (sekali saja)
1. Taruh folder `tests` di folder project, sejajar dengan `project.godot`.
2. Buka project di Godot editor sekali, tunggu import selesai, lalu tutup.
3. Cari folder tempat `Godot_v4.8-stable_win64.exe` disimpan. Di paket unduhan Windows biasanya ada juga `Godot_v4.8-stable_win64_console.exe`. Pakai yang **console** supaya hasilnya kelihatan.

## Menjalankan (Windows)
1. Buka folder project di File Explorer: `C:\Users\user\Documents\Proyek Game\mythweaver`
2. Klik address bar, ketik `powershell`, tekan Enter.
3. Ketik perintah ini. Ganti `C:\Godot` dengan folder Godot lu, tanda kutipnya tetap dipakai:

```
& "C:\Godot\Godot_v4.8-stable_win64_console.exe" --headless --path . -s res://tests/run_tests.gd
```

## Membaca hasil
- Log game (PLAYER TURN, dll.) akan banyak. Itu normal. Lihat bagian paling bawah.
- `Gagal: 0` = aman.
- `GAGAL -> nama_tes: keterangan` = perilaku itu berubah. Kalau perubahannya tidak disengaja, itu bug. Kalau disengaja (ada tiketnya), kirim ke DEV-4 supaya tesnya diperbarui.
- `tes macet` atau `SCRIPT ERROR` = kirim seluruh teks dari terminal ke akun yang mengubah kode.

## Kapan dijalankan
Sebelum mulai mengubah kode combat (harus `Gagal: 0`), lalu sesudahnya, sebelum commit.

## Kalau kode berubah
Akses ke data musuh ada di bagian `ADAPTER` di `run_tests.gd` (daftar `m.enemies`). Tes juga memanggil beberapa fungsi `main.gd` langsung (mis. `handle_tap`, `end_player_turn`, `find_path`, `build_hud_state`), jadi kalau ada yang diganti nama, beri tahu DEV-4. Kebanyakan tes dasar hanya memakai Goblin (`keep_only_goblin`); tes yang memakai `setup_full` dan tes 02 memakai musuh asli.

## Git
Godot mungkin membuat `run_tests.gd.uid`. Ikut di-commit saja, seperti `.uid` lain di project.
