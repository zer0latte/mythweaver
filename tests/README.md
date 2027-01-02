# Tes regresi combat (T-012)

"Regresi" = sesuatu yang dulu jalan lalu rusak setelah kode diubah. Tes ini mengecek perilaku combat secara otomatis, tanpa membuka jendela game (headless). Godot yang dipakai: 4.8.

## Persiapan (sekali saja)
1. Taruh folder `tests` di folder project, sejajar dengan `project.godot`.
2. Buka project di Godot editor sekali, tunggu import selesai, lalu tutup.
3. Godot ada di `C:\Users\user\Documents\Proyek Game\Godot v4.8\`. Perintah di bawah memakai `Godot_v4.8-stable_win64.exe`; `| Out-Host` membuat PowerShell menunggu dan menampilkan hasilnya.

## Menjalankan (Windows)
1. Buka folder project di File Explorer: `C:\Users\user\Documents\Proyek Game\mythweaver`
2. Klik address bar, ketik `powershell`, tekan Enter.
3. Ketik perintah ini, tanda kutipnya tetap dipakai:

```
& "C:\Users\user\Documents\Proyek Game\Godot v4.8\Godot_v4.8-stable_win64.exe" --headless --path . -s res://tests/run_tests.gd | Out-Host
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

## Tes stat builder dan data class (T-031)
File terpisah, jalankan dengan perintah yang sama tapi ganti nama skripnya:

```
& "C:\Users\user\Documents\Proyek Game\Godot v4.8\Godot_v4.8-stable_win64.exe" --headless --path . -s res://tests/run_stat_tests.gd | Out-Host
```

Angka harapannya diketik ulang dari spesifikasi T-021/T-027. Kalau tes gagal, cek dulu apakah spesifikasinya berubah; jangan menyalin angka dari database ke tes hanya supaya lolos.

## Simulasi keseimbangan E2 dan E3 (T-109, T-127)
Bot memainkan E2 dan E3 lalu mencetak peluang menang. Bukan tes lulus/gagal.
Argumen sesudah `--`: jumlah combat per kotak, nama class (kosong = semua), dan kata opsional:
`potion` (bawa 1 Potion of Healing), `target` (E2 Perception berhasil + E3), `gagal` (E2 Perception gagal).
`berry` (bawa 10 Healing Berries; potion dan berry sama-sama Bonus Action, T-146),
`duluan` (hanya E2 Perception berhasil), `e3` (hanya E3). Di E3 bot memakai fitur level 2 (T-140).
Kotak yang dinilai dan di bawah 55% diberi tanda `<< DI BAWAH 55%`.

```
& "C:\Users\user\Documents\Proyek Game\Godot v4.8\Godot_v4.8-stable_win64.exe" --headless --path . -s res://tests/run_balance.gd -- 100 Rogue Monk target potion | Select-String "^HASIL"
```
